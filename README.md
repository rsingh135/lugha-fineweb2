# Lugha-Llama

[[Paper]()] [[HF Page]()]

This is the homepage for **Lugha-Llama**.

Lugha-Llama is an Africa-centric language model obtained by adapting a pre-trained LLM (Llama 3.1-8B) using the WURA dataset, which consists of sixteen low-resource African languages and four high-resource languages commonly spoken on the African continent.

We combine WURA data with high-quality English documents from [FineWeb-Edu](https://huggingface.co/spaces/HuggingFaceFW/blogpost-fineweb-v1) and [OpenWebMath](https://huggingface.co/datasets/open-web-math/open-web-math) which results in improved Lugha-Llama-Edu and Lugha-Llama-Maths models respectively.

On the challenging [IrokoBench](https://huggingface.co/collections/masakhane/irokobench-665a21b6d4714ed3f81af3b1) dataset, our models consistently achieve the best performance amongst similary-sized baselines. 

In a separate ablation experiment, we translate English to Swahili to study whether the performance gains from FineWeb-Edu data is due to its content or English source language. We demonstrate the findings in our paper [Adapting Large Language Models for African Languages:
The Lugha-Llama Model]()

Authors: [Happy Buzaaba](https://buzaabah.github.io/)\*, [Alexander Wettig](https://www.cs.princeton.edu/~awettig/)\*, [David Ifeoluwa Adelani](https://dadelani.github.io/), [Christiane Fellbaum](https://www.cs.princeton.edu/people/profile/fellbaum) (* equal contribution)

## Release Progress

- [] Lugha-Llama models
- [X] Lugha-Llama data
- [X] SFT code

## Model card

Here are some quick facts about our main Lugha-Llama model: []().
* Base model: [meta-llama/Llama-3.1-8B](https://huggingface.co/meta-llama/Llama-3.1-8B)
* Continued training: 10B tokens


## Download the models

All our models are available on Hugging Face. The Lugha-Llama models are based on Llama-3.1-8B.

| Model                   | HF Link                            |
|-------------------------|------------------------------------|
| Lugha-Llama             | [princeton-nlp/Lugha-Llama]()      |                                                                                          |                                                                                          |
| Lugha-Llama-edu         | [princeton-nlp/Lugha-Llama-Edu]()  |
| Lugha-Llama-math        | [princeton-nlp/Lugha-Llama-Math]() |




