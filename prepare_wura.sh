#!/bin/bash

# Location of raw wura dataset as downloaded from huggingface hub
WURA_ROOT=./wura_raw

mkdir -p ./wura_processed/texts/train

for input_file in $WURA_ROOT/documents-v1.0/train/*; do
    echo "> Processing $input_file"

    file_name=$(basename $input_file)
    file_stem=${file_name%.jsonl}
    text_file=./wura_processed/texts/train/$file_name

    [ -f $text_file ] || jq -c '{text: (.headline + " " + .content)}' $input_file > $text_file

    # Use tokenize utility by installing https://github.com/CodeCreator/datatools
    tokenized_data=./wura_processed/llama3/train/$file_stem
    tokenize -T llama3 --num_proc=8 $text_file $tokenized_data

    # Use pack utiliy by installing https://github.com/CodeCreator/datatools
    packed_data=datasets/wura-train/$file_stem
    pack -T llama3 --pack_length=8192 --num_proc=8 $tokenized_data $packed_data
done