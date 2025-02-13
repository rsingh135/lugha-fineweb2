## Blogpost

### Adapting Large Language Models for African Languages

How to adapt large language models (LLMs) to low-resource African languages that remain underrepresented in large 
training datasets is the question we answer in this blogpost. Although LLMs achieve impressive results in a wide range 
of natural language applications, they often struggle to recognize low-resource African languages. 
In our recent study, we adapt LLMs to African languages and obtain new African-centric **Lugha-Llama** language models 
that consistently achieve best performance on African languages compared to similarly sized baselines. In this blog, we
describe how to adapt language models to low-resource African languages some major findings.

### Lugha-Llama
The Lugha-Llama African centric language models were obtained by continuing to pre-train Llama-3.1-8B in the [WURA](https://aclanthology.org/2023.emnlp-main.11.pdf)
corpus for 2400 steps with a batch size of 512 sequences containing 8192 tokens each. The WURA dataset consists of 
16 low-resource African languages and four high-resource languages commonly spoken on the African continent. 
The languages include Swahili, Amharic, Tigrinya, Oromo, Somali, Kinyarwanda, Hausa, Yoruba, Igbo, Afrikaans, 
IsiZulu, IsiXhosa, Sotho, Nyanja, Shona, Malagasy, Egyptian Arabic, English, French, and Portuguese.

