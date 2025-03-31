## Blogpost

### Lugha-Llama: Adapting Large Language Models for African Languages

[Happy Buzaaba](https://buzaabah.github.io/)<sup>1</sup>, [Alexander Wettig](https://www.cs.princeton.edu/~awettig/)<sup>1</sup>, [David Ifeoluwa Adelan](https://dadelani.github.io/)<sup>2</sup>, [Christiane Fellbaum](https://www.cs.princeton.edu/people/profile/fellbaum)<sup>1</sup>

<sup>1</sup>Princeton University
<sup>2</sup>Mila, McGill University & Canada CIFAR AI Chair

-----------------------------------------------------------------------------------------------

Low-resource african languages remain underrepresented in the large training datasets of large language models (LLMs) and, as a result, LLMs struggle to understand these languages.
We are releasing three African-centric **Lugha-Llama** models based on [Llama-3.1-8B](https://huggingface.co/meta-llama/Llama-3.1-8B), which achieve the *best performance* among open-source models on
[IrokoBench](https://arxiv.org/abs/2406.03368), a challenging African languages benchmark (Lugha is the Kiswahili word for "language").

All Lugha-Llama models are available on 🤗 [**huggingface hub**](https://huggingface.co/Lugha-Llama).

In this blog post, we describe the training setting and data for producing Lugha-Llama.

#### The WURA corpus of African languages

We rely on an openly available multilingual <a href="https://aclanthology.org/2023.emnlp-main.11.pdf">WURA</a> corpus of African languages to train our models. The corpus which comprises of sixteen African languages and four high-resource languages commonly spoken on the African continent, it was collected by carefuly inspecting and cleaning mC4 and crawling African websites. It also includes 3 languages with non-latin scripts, namely Amharic, Arabic and Tigirinya. 

### Sampling from WURA corpus

One of the challenges of multilingual model pre-training is data imbalance. Given an imbalanced multilingual corpus like WURA, it is important to carefully control how many times a dataset can be repeated during training to avoid overfitting and memorization.

We sample from 19 languages in WURA corpus using [UniMax sampling](https://arxiv.org/abs/2304.09151) which attempts to sample as uniformaly as possible across languages while controling the extent of data repeats for any language. Rare languages were up-sampled by at most four epochs which was found to incur no discernible degradation during model training [Muennighoff et al.,](https://openreview.net/pdf?id=j5BuTrEj35). 

The figure below shows tokens per language in our training corpus and the sampling proportations using unimax sampling.
<p align="center">
  <img width="80%" alt="Data Proportation" src="./images/wura_proportions.png">
</p>


### Lugha-Llama Models
Lugha-Llama models were obtained by adapting Llama-3.1-8B model to 16 low-resource African languages and 3 high-resource languages commonly spoken on the African continent namely: English, French and Portuguese. 

Some existing studies have attempted to adapt multilingual models to low-resource African languages through instruction tuning [AFRINSTRUCT](https://aclanthology.org/2024.findings-emnlp.793.pdf) and continued pre-training [AfroLlama_V1](https://huggingface.co/Jacaranda/AfroLlama_V1). Unlike previous attempts, we release three state-of-art Lugha-Llama models trained on WURA corpus with three different data mixtures: 

1. [Lugha-Llama-8B-wura](https://huggingface.co/Lugha-Llama/Lugha-Llama-8B-wura): We sample 10B tokens from WURA corpus and train on Llama-3.1-8B using a batch size of 512 sequences containing 8192 tokens each. 
2. [Lugha-Llama-8B-wura_edu](https://huggingface.co/Lugha-Llama/Lugha-Llama-8B-wura_edu): Given that the base model Llama-3.1-8B is predominently English, we add some English data to prevent catastrophic forgetting. We combine 6B tokens from WURA corpus with 4B tokens from [FineWeb-Edu](https://huggingface.co/datasets/HuggingFaceFW/fineweb-edu) high-quality English Educational documents. 
3. [Lugha-Llama-8B-wura_math](https://huggingface.co/Lugha-Llama/Lugha-Llama-8B-wura_math): To boost the mathematical reasoning abilities of African language models, We combine 6B tokens from WURA corpus with 4B tokens from [OpenWebMath](https://huggingface.co/datasets/open-web-math/open-web-math) dataset which contains documents with mathematical content. 

<!-- We rely on the WURA corpus. What's special about it? 

How do we sample from it? UniMax

Apart from Unimax, how does our work differs from the WURA paper? 
(a) we can train a much larger model, recent state-of-the-art
(b) we explore the effect of adding high-quality English languages

<a href="https://aclanthology.org/2023.emnlp-main.11.pdf">WURA</a> corpus
-->

<!--
 ### Combining WURA with English data
 
Llama is predominently English, to prevent catastrophic forgetting, we add some English data.
We use FineWeb-Edu as a highly curated source of English data as a proxy for the Llama pre-training data.
-->

### Benchmarking our models
We make use of the [LM Evaluation Harness](https://github.com/EleutherAI/lm-evaluation-harness) to evaluate on knowledge-based question answering (AfriMMLU),  mathematical reasoning (AfriMGSM), and natural language inference (AfriXNLI) three tasks in IrokoBench derived from subsets of [MMLU](https://arxiv.org/pdf/2009.03300), [MGSM](https://arxiv.org/pdf/2210.03057) and [XNLI](https://aclanthology.org/D18-1269/) respectively. 

 - The most exciting result is that on averaging over low-resource African languages, all three Lugha-Llama models consistently achieve the best performance across AfriMMLU, AfriMGSM, and AfriXNLI amongst similarly sized baselines.

 <!-- Llama-3.1-8B is predominently English, to avoid catastrophic forgetting we add English data to the WURA corpus. 
 -->
- Including data from FineWeb-Edu consistently boosts the performance across languages in AfriMMLU and including English data from OpenWebMath improves performance in AfriMGSM.
 
<p align="center">
  <img width="80%" alt="Average Score" src="./images/Avg_score.png">
</p>


The table below shows a detailed comparision of Lugha-Llama models to the baselines per language for all three tasks in IrokoBench. The languages in italic are not present in the continual pre-training data. † indicates average values without English (eng) and French (fra).
- Adapting the pre-trained model to African languages increases AfriMMLU scores by up to 8 percentage points compared to Llama-3.1-8B, with the largest improvements in Igbo (ibo) language.

</p>
<p align="center">
  <img width="80%" alt="Main Result" src="./images/Main_table.png">
</p>

<!--
#### Combining WURA with English data
Llama-3.1-8B is predominently English, to avoid catastrophic forgetting we add English data to the WURA corpus. 
- Including data from FineWeb-Edu consistently boosts the performance across languages in AfriMMLU and including English data from OpenWebMath improves performance in AfriMGSM.
-->

<!-- Our results 


### Main Result

<p>
By evaluating on the complex IrokoBench, we show that Lugha-Llama models outperfom baselines on all the tasks. In the table below we compare the three Lugha-llama models to
the baselines on three tasks in IrokoBench. The languages in italic are not present in the continual pre-training data. † high-resource languages English (eng) and 
French (fra) are excluded from average.
</p>
<p align="center">
  <img width="60%" alt="Main Result" src="./images/Main_table.png">
</p>

-->

### Conclusion and Future directions
<!--  mention FW2 and better understanding of the linguistic transfer? maybe cite something from the overleaf? -->

We introduce three Lugha-Llama models based on continued pre-training, which achieve best state-of-the-art performance on the challenging IrokoBench tasks. We demonstrate that combining African language pre-training data with high-quality English documents from FineWeb-Edu and OpenWeb-Math improves downstream task performance. Such cross-lingual generalization has been studied previously [Ye et al.,](https://arxiv.org/abs/2306.06688). Interesting future directions include gaining a better understanding of linguistic transfer and exploring whether combining high-quality non-English data from [FineWeb2](https://github.com/huggingface/fineweb-2) achieves similar improvements.

<!--
Apart from Unimax, how does our work differs from the WURA paper? 
(a) we can train a much larger model, recent state-of-the-art
(b) we explore the effect of adding high-quality English languages

### Key Observation
<p>
We observe that including data from FineWeb-Edu consistently boosts the performance across languages in AfriMMLU and including English data from OpenWebMath improves performance in AfriMGSM.
</p>

### Conclusion
<p>
We introduce three Lugha-Llama models based on continued pre-training, which achieve best-in-class performance on the challenging IrokoBench tasks. We demonstrate that combining African language pre-training data with educational English documents can improve downstream performance.
</p>
-->
### Citation
If you are using the Lugha Llama models, please cite our blog post!
```bibtex
@online{buzaaba2025lugha,
  author    = {Happy Buzaaba and Alexander Wettig and David Ifeoluwa Adelan and Christiane Fellbaum},
  title     = {Lugha-Llama: Adapting Large Language Models for African Languages},
  year      = {2025},
  url       = {TBD}
}
```

