#!/bash/bin

submit () {
    model=$1
    task=$2
    num_fewshot=$3

    eval_dirname=eval
    out_dir=$1/$eval_dirname/$task-nshot$num_fewshot

    # For download and debugging
    # [ -f $out_dir/results.json ] || TASK=$task K=$num_fewshot MODEL=$model bash -l eval/harness_task.sh

    sqgrep -Fxq harness-$task-$(basename $1) || [ -f $out_dir/results.json ] || EVAL_DIRNAME=$eval_dirname TASK=$task K=$num_fewshot MODEL=$model sbatch --gres=gpu:2  -J harness-$task-$(basename $1) harness_task.sh 
}

evaluate () {
    submit $1 afrimgsm_direct 8
    submit $1 afrixnli_en_direct 5
    submit $1 afrixnli_native_direct 5
    submit $1 afrimmlu_direct 5

    submit $1 gsm8k 8
    submit $1 mmlu 5
    submit $1 hellaswag 5
}

for x in checkpoints/*Llama*8B*/config.json; do
    evaluate $(dirname $x);
done
