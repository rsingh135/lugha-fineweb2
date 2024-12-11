#!/bin/bash -l
#SBATCH -J lm-eval
#SBATCH -N 1
#SBATCH --ntasks-per-node=1
#SBATCH --cpus-per-task=4
#SBATCH --gres=gpu:1
#SBATCH --mem=32G
#SBATCH --output=slurm/%x-%j.out
#SBATCH -t 0-10

eval_dirname=${EVAL_DIRNAME:-eval}
model=${MODEL:-}
task=${TASK:-}
num_fewshot=${K:-0}

conda activate wura-eval

master_port=$(comm -23 <(seq 49152 65535 | sort) <(ss -Htan | awk '{print $4}' | cut -d':' -f2 | sort -u) | shuf | head -n 1)

HF_EVALUATE_EXPERIMENT_ID=${model}-${task}-${num_fewshot} \
accelerate launch --main_process_port $master_port  -m lm_eval \
    --model hf \
    --model_args pretrained=${model} \
    --tasks ${task} \
    --batch_size 2 \
    --output_path ${model}/$eval_dirname/${task}-nshot${num_fewshot} \
    --num_fewshot ${num_fewshot} \
    $@ \
&& cd ${model}/$eval_dirname/${task}-nshot${num_fewshot} \
&& ls -1 checkpoints__*/results*.json \
&& ln -f -s $(ls -1 checkpoints__*/results*.json | tail -n1) results.json
# ^ Fix for recent changes in lm_eval
