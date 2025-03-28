## Blogpost

### Lugha-Llama: Adapting Large Language Models for African Languages

[Happy Buzaaba](https://buzaabah.github.io/)<sup>1*</sup>, [Alexander Wettig](https://www.cs.princeton.edu/~awettig/)<sup>1*</sup>, [David Ifeoluwa Adelan](https://dadelani.github.io/)<sup>2</sup>, [Christiane Fellbaum](https://www.cs.princeton.edu/people/profile/fellbaum)<sup>1</sup>

<sup>*</sup>Equal Contribution
<sup>1</sup>Princeton University
<sup>2</sup>Mila, McGill University & Canada CIFAR AI Chair

-----------------------------------------------------------------------------------------------

How to adapt large language models (LLMs) to low-resource African languages that remain underrepresented in large  training datasets is the question we answer in this blogpost. Although LLMs achieve impressive results in a wide range of natural language applications, they often struggle to recognize low-resource African languages. 
In our recent study, we adapt LLMs to African languages and obtain new African-centric **Lugha-Llama** language models that consistently achieve best performance compared to similarly sized baselines when evaluated on three tasks in
[IrokoBench](https://arxiv.org/abs/2406.03368) a complex African languages benchmark. This blog describes how we adapt language models to low-resource African languages and some major findings.

### Lugha-Llama

<div style="display: flex; align-items: center;">
  <!-- Text container -->
  <div style="flex: 1; padding: 0 20px;">
    <p>
      We create new African centric language models "Lugha-Llama" by continuing to pre-train Llama-3.1-8B in the 
      <a href="https://aclanthology.org/2023.emnlp-main.11.pdf">WURA</a> corpus for 2400 steps with a batch size of 512 sequences containing 8192 tokens each. The WURA dataset consists of 16 low-resource African languages and four high-resource languages commonly spoken on the African continent. The languages include Swahili, Amharic, Tigrinya, Oromo, Somali, Kinyarwanda, Hausa, Yoruba, Igbo, Afrikaans, IsiZulu, IsiXhosa, Sotho, Nyanja, Shona, Malagasy, Egyptian Arabic, English, French, and Portuguese. The figure below on the left shows tokens per language in the WURA corpus.
    </p>
  </div>
  
  <p align="center">
  <img width="80%" alt="Data Proportation" src="./images/sample_proportion.png">
</p>
</div>

We sample from a multilingual unbalanced WURA corpus using [UniMax sampling](https://arxiv.org/abs/2304.09151), which attempts to sample as uniformly as possible across languages while limiting the number of times data is repeated. The figure above on the right shows tokens per language in the WURA corpus and the sampling proportations using unimax sampling.

During training rare languages were up-sampled by at most four epochs which incurs negligible changes during model training [Muennighoff et al.,](https://openreview.net/pdf?id=j5BuTrEj35). 
We train on WURA data (10 billion tokens) to obtain Lugha-Llama-wura, and combine WURA data (6 billion tokens) with high-quality English educational documents from [FineWeb-Edu](https://arxiv.org/abs/2306.01116) (4 billion tokens), in a similar setting we replace FineWeb-Edu with [OpenWeb-Math](https://arxiv.org/abs/2310.06786) to obtain Lugha-Llama-wura\_edu and Lugha-Llama-wura\_math respectively.

All our [**Lugha-Llama**](https://huggingface.co/Lugha-Llama) models are available on huggingface.

### Main Result

<p>
By evaluating on the complex IrokoBench, we show that Lugha-Llama models outperfom baselines on all the tasks. In the table below we compare the three Lugha-llama models to
the baselines on three tasks in IrokoBench. The languages in italic are not present in the continual pre-training data. † high-resource languages English (eng) and 
French (fra) are excluded from average.
</p>
<p align="center">
  <img width="60%" alt="Main Result" src="./images/Main_table.png">
</p>

<p>
NB: When considering the average scores over low-resource African languages, all three models perform better than all baselines across AfriMMLU, AfriMGSM, and AfriXNLI. The adaptation to African languages increases AfriMMLU scores by up to 8 percentage points compared to Llama-3.1-8B, with the largest improvements in Igbo (ibo) language.
</p>

### Key Observation
<p>
We observe that including data from FineWeb-Edu consistently boosts the performance across languages in AfriMMLU and including English data from OpenWebMath improves performance in AfriMGSM.
</p>

### Conclusion
<p>
We introduce three Lugha-Llama models based on continued pre-training, which achieve best-in-class performance on the challenging IrokoBench tasks. We demonstrate that combining African language pre-training data with educational English documents can improve downstream performance.
</p>

### Acknowledgement

