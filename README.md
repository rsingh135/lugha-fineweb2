# Lugha-Llama

[[Paper]()] [[HF Page](https://huggingface.co/Lugha-Llama)]

This is the homepage for **Lugha-Llama**.

Large language models (LLMs) have achieved impressive results in a wide range of natural language applications. However, they often struggle to recognize low-resource languages, and in particular African languages, which are
not well represented in large training corpora. To address this issue, the study introduces Lugha-Llama an Africa-centric language model developed through continual pretraining with [WURA dataset](https://huggingface.co/datasets/castorini/wura), a large African languages corpora which consists of sixteen low-resource African languages and four high-resource 
languages commonly spoken on the African continent.

Using [UniMax sampling](https://openreview.net/forum?id=kXwdL1cWOAi), we sample as uniformly as possible across languages while limiting the number of times data is repeated and upsample rare languages by at most four epochs.
We combine [WURA data](https://huggingface.co/datasets/castorini/wura) with high-quality English documents from [FineWeb-Edu](https://huggingface.co/spaces/HuggingFaceFW/blogpost-fineweb-v1) and [OpenWebMath](https://huggingface.co/datasets/open-web-math/open-web-math) which results in improved Lugha-Llama-Edu and Lugha-Llama-Maths models respectively.
On the challenging [IrokoBench](https://huggingface.co/collections/masakhane/irokobench-665a21b6d4714ed3f81af3b1) dataset, our models consistently achieve the best performance amongst similary-sized baselines. In a separate ablation experiment, we translate English education documents to Swahili to study whether the performance gains from FineWeb-Edu data is due to its content or English source language. 

We demonstrate the findings in our paper [Adapting Large Language Models for African Languages:
The Lugha-Llama Model]()

Authors: [Happy Buzaaba](https://buzaabah.github.io/)\*, [Alexander Wettig](https://www.cs.princeton.edu/~awettig/)\*, [David Ifeoluwa Adelani](https://dadelani.github.io/), [Christiane Fellbaum](https://www.cs.princeton.edu/people/profile/fellbaum) (* equal contribution)

## Release Progress

- [X] Lugha-Llama models
- [X] Lugha-Llama data
- [X] SFT code

## Model card

Here are some quick facts about the Lugha-Llama model: [Lugha-Llama/Lugha-Llama-8B-wura](https://huggingface.co/Lugha-Llama/Lugha-Llama-8B-wura).
* Base model: [meta-llama/Llama-3.1-8B](https://huggingface.co/meta-llama/Llama-3.1-8B)
* Continued training: 10B tokens
* Translated Swahili data 200M tokens: [FineWeb_Edu-swahili-translated](https://huggingface.co/datasets/princeton-nlp/fineweb_edu-swahili-translated)


<p align="center">
  <img width="80%" alt="Main Result" src="./images/main_result.png">
</p>

<p align="center">
<em> Lugha-Llama performance on IrokoBench [Adelani et al., 2024](https://arxiv.org/abs/2406.03368) Languages in italic
are not present in the continual pre-training data. †: We exclude the high-resource languages English (eng) and French (fra) from the average, 
as they would otherwise skew the results due to strong English base models.</em>
</p>


## Download the models

All our models are available on Huggingface. The Lugha-Llama models are based on Llama-3.1-8B.

| Model                   | HF Link                                                                                             |
|-------------------------|-----------------------------------------------------------------------------------------------------|
| Lugha-Llama             | [Lugha-Llama/Lugha-Llama-8B-wura](https://huggingface.co/Lugha-Llama/Lugha-Llama-8B-wura)           |                                                                                          |                                                                                          |
| Lugha-Llama-edu         | [Lugha-Llama/Lugha-Llama-8B-wura_edu](https://huggingface.co/Lugha-Llama/Lugha-Llama-8B-wura_edu)   |
| Lugha-Llama-math        | [Lugha-Llama/Lugha-Llama-8B-wura_math](https://huggingface.co/Lugha-Llama/Lugha-Llama-8B-wura_math) |




