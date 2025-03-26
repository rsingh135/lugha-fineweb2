## Blogpost

### Lugha-Llama: Adapting Large Language Models for African Languages

How to adapt large language models (LLMs) to low-resource African languages that remain underrepresented in large  training datasets is the question we answer in this blogpost. Although LLMs achieve impressive results in a wide range of natural language applications, they often struggle to recognize low-resource African languages. 
In our recent study, we adapt LLMs to African languages and obtain new African-centric **Lugha-Llama** language models that consistently achieve best performance compared to similarly sized baselines when evaluated on three tasks in
[IrokoBench](https://arxiv.org/abs/2406.03368) a complex African languages benchmark. This blog describes how we adapt language models to low-resource African languages and some major findings.

### Lugha-Llama

<div style="display: flex; align-items: flex-start;">
  <!-- Text container -->
  <div style="flex: 1; padding-right: 20px;">
    <p>
      We create new African centric language models "Lugha-Llama" by continuing to pre-train Llama-3.1-8B in the 
      <a href="https://aclanthology.org/2023.emnlp-main.11.pdf">WURA</a> corpus for 2400 steps with a batch size of 512 sequences containing 8192 tokens each. The WURA dataset consists of 16 low-resource African languages and four high-resource languages commonly spoken on the African continent. The languages include Swahili, Amharic, Tigrinya, Oromo, Somali, Kinyarwanda, Hausa, Yoruba, Igbo, Afrikaans, IsiZulu, IsiXhosa, Sotho, Nyanja, Shona, Malagasy, Egyptian Arabic, English, French, and Portuguese.
    </p>
  </div>
  <!-- Image container -->
  <div>
    <img src="./images/wura_proportion.png" alt="Wura Proportation" style="width: 40%;">
      <figcaption style="text-align: center; font-style: italic;">
        Figure 1: Tokens per language in the WURA corpus
      </figcaption>
  </div>
</div>


<div style="display: flex; align-items: flex-start;">
  <!-- Text container -->
  <div style="flex: 1; padding-right: 20px;">
    <p>
      We create new African centric language models "Lugha-Llama" by continuing to pre-train Llama-3.1-8B in the 
      <a href="https://aclanthology.org/2023.emnlp-main.11.pdf">WURA</a> corpus for 2400 steps with a batch size of 512 sequences containing 8192 tokens each. The WURA dataset consists of 16 low-resource African languages and four high-resource languages commonly spoken on the African continent. The languages include Swahili, Amharic, Tigrinya, Oromo, Somali, Kinyarwanda, Hausa, Yoruba, Igbo, Afrikaans, IsiZulu, IsiXhosa, Sotho, Nyanja, Shona, Malagasy, Egyptian Arabic, English, French, and Portuguese.
    </p>
  </div>

  <!-- Image container -->
  <div style="width: 40%;">
    <figure style="margin: 0;">
      <img 
        src="./images/wura_proportion.png" 
        alt="WURA Proportion" 
        style="width: 40%;"
      >
      <figcaption style="text-align: center; font-style: italic;">
        Figure 1: Tokens per language in the WURA corpus, The languages include Swahili, Amharic, Tigrinya, Oromo, Somali, Kinyarwanda, Hausa, Yoruba, Igbo, Afrikaans, IsiZulu, IsiXhosa, Sotho, Nyanja, Shona, Malagasy, Egyptian Arabic, English, French, and Portuguese.
      </figcaption>
    </figure>
  </div>
</div>



We sample from a multilingual unbalanced WURA corpus using [UniMax sampling](https://arxiv.org/abs/2304.09151), which attempts to sample as uniformly as possible across languages while limiting the number of times data is repeated. Rare languages were up-sampled by at most four epochs which incurs negligible changes during model training [Muennighoff et al.,](https://openreview.net/pdf?id=j5BuTrEj35). 
We train on WURA data (10 billion tokens) to obtain Lugha-Llama-8B-wura, and combine WURA data (6 billion tokens) with high-quality English educational documents from [FineWeb-Edu](https://arxiv.org/abs/2306.01116) (4 billion tokens), in a similar setting we replace FineWeb-Edu with [OpenWeb-Math](https://arxiv.org/abs/2310.06786) to obtain Lugha-Llama-8B-wura\_edu and Lugha-Llama-8B-wura\_math respectively.

All our [**Lugha-Llama**](https://huggingface.co/Lugha-Llama) models are available on huggingface.

### Main Result

<p align="center">
By evaluating on the complex IrokoBench, we show that Lugha-Llama models outperfom baselines on all the tasks. 
Languages in italic are not present in the continual pre-training data. † high-resource languages English (eng) and 
French (fra) are excluded from average.
</p>
<p align="center">
  <img width="60%" alt="Main Result" src="./images/Main_table.png">
</p>


