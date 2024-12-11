#!/bin/bash -l
#SBATCH -J finetune_swahili
#SBATCH -N 2
#SBATCH --output=slurm/%x-%j.out
#SBATCH --gres=gpu:8
#SBATCH --mem=400G
#SBATCH -c 32

conda activate wura

model=${MODEL:-~/pli/models/meta-llama/Llama-3.1-8B}
data_root=${DATA_ROOT:-./datasets}

bsz=${BSZ:-512} # Total batch size across all GPUs and accumulation (512 x 8K seq length = 4M tokens)
steps=${STEPS:-240}    # Total number of steps (1B tokens)
seq=${SEQ:-8}   # Number of sequences per device
lr=${LR:-1e-5}  # Peak learning rate
save_steps=${SAVE:-400} # Save checkpoint every N steps
warmup=${WARMUP:-0.1}   # Warmup ratio (as a fraction of total steps)

suffix=${SUFFIX:-""}    # Additional suffix for run name

domains_name=${DOMAINS_NAME:-wura_swa}  # Which ablation to run (see below)

if [ $domains_name == "wura_swa" ]; then
    domains=(
        wura-train/swa@1.0
    )
elif [ $domains_name == "wura_swa+edu_translated" ]; then
    domains=(
        wura-train/swa@0.6
        fineweb-edu-140k-translated-filtered@0.4
    )
elif [ $domains_name == "wura_swa+edu_translated-equal" ]; then
    domains=(
        wura-train/swa@0.5
        fineweb-edu-140k-translated-filtered@0.5
    )
elif [ $domains_name == "wura_swa+edu" ]; then
    domains=(
        wura-train/swa@0.6
        fineweb-edu-140k-filtered@0.4
    )
elif [ $domains_name == "wura_swa+edu_translated+edu" ]; then
    domains=(
        wura-train/swa@0.3
        fineweb-edu-140k-translated-filtered@0.3
        fineweb-edu-140k-filtered@0.4
    )
elif [ $domains_name == "edu_translated"]; then
    domains=(
        fineweb-edu-140k-translated-filtered@1.0
    )
else
    echo "Unknown domains_name: $domains_name"
    exit 1
fi


run_name="$(basename $model)_${domains_name}_bsz${bsz}_steps${steps}_lr${lr}_warmup${warmup}${suffix}"
out_dir="checkpoints/$run_name"

if [ -z "$CUDA_VISIBLE_DEVICES" ]; then
    num_gpus=$(nvidia-smi -L | wc -l)
else
    num_gpus=$(jq -n "[$CUDA_VISIBLE_DEVICES] | length")
fi
num_gpus=${NUM_GPUS:-$num_gpus}

num_nodes=$(scontrol show hostnames "$SLURM_JOB_NODELIST" | wc -l)
if [ $num_nodes == 0 ]; then
    num_nodes=1
fi
num_nodes=${NUM_NODES:-$num_nodes}

accu=$(($bsz / $seq / $num_gpus / $num_nodes)) # Gradient accumulation
fsdp=${FSDP:-"1"} # FSDP full shard (shards optimizer states, gradients and parameters)
gc=${GC:-"1"} # Enable gradient checkpointing

mkdir -p $out_dir
nvidia-smi

if [ $num_nodes -gt 1 ]; then
    master_addr=$(scontrol show hostnames "$SLURM_JOB_NODELIST" | head -n 1)
    master_addr=${MASTER_ADDR:-$master_addr}

    # Launch via srun
    header="srun torchrun \
    --rdzv-backend=c10d \
    --rdzv-endpoint=$master_addr:56321 \
    --nnodes=$num_nodes \
    --nproc-per-node=$num_gpus \
    -m training.train_language_model"
else
    master_port=$(comm -23 <(seq 49152 65535 | sort) <(ss -Htan | awk '{print $4}' | cut -d':' -f2 | sort -u) | shuf | head -n 1)

    # Launch without srun
    header="torchrun \
    --rdzv-backend=c10d \
    --rdzv-endpoint=localhost:$master_port \
    --nnodes=1 \
    --nproc-per-node=$num_gpus \
    -m training.train_language_model"
fi
echo "slurm_nodelist=${SLURM_NODELIST} num_nodes=${num_nodes} master_addr=${master_addr} master_port=${master_port} num_gpus=${num_gpus}"


export OMP_NUM_THREADS=$num_gpus
export WANDB_PROJECT="wura"
export WANDB_DIR=$out_dir
export WANDB_MODE="offline" # We turn off wandb online sync by default
export TOKENIZERS_PARALLELISM=true

export LOGIT_BLOCK_SIZE=2048

base_arguments=(
    --report_to wandb
    --do_train

    --model_name $model
    --tokenizer_name $model

    --run_name $run_name
    --output_dir $out_dir
    --config_overrides_json "$overrides"
    --gradient_accumulation_steps $accu
    --per_device_train_batch_size $seq
    --per_device_eval_batch_size $seq

    --bf16
    --learning_rate $lr
    --min_lr_ratio 0.1
    --lr_scheduler_type cosine
    --max_grad_norm 1.0
    --adam_beta1 0.9
    --adam_beta2 0.95
    --weight_decay 0.1
    --warmup_ratio $warmup
    --optim adamw_torch

    --cache_dir .cache
    --logging_steps 1
    --log_level info

    --max_steps $steps
    --save_steps $save_steps
    --dataloader_num_workers 1

    --disable_tqdm true
    --use_fast_tokenizer false
    --remove_unused_columns false
    --ddp_find_unused_parameters false
)



if [ $fsdp -ne 0 ]; then
    export FSDP_SHARDING_STRATEGY=$fsdp
    base_arguments+=( --fsdp "auto_wrap" )
    export FSDP_STATE_DICT_TYPE="FULL_STATE_DICT"
fi

if [ $gc -ne 0 ]; then
    base_arguments+=( --gradient_checkpointing )
fi

base_arguments+=( --tokenized_mds_train )
for domain in "${domains[@]}"; do
    base_arguments+=( $data_root/$domain )
done

base_arguments+=( $@ )

echo command: "${header} ${base_arguments[@]}"
${header} "${base_arguments[@]}" 2>&1 | tee -a $out_dir/log.out
