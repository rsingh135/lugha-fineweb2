from argparse import ArgumentParser

def unimax(counts, total_budget, epochs_per_lang):
    # Sort the languages by increasing number of character counts
    sorted_langs = sorted(counts.items(), key=lambda x: x[1])

    remaining_budget = total_budget
    allocated_budget = {}

    for i, (lang, count) in enumerate(sorted_langs):
        # Compute the remaining budget per-language
        per_lang_budget = remaining_budget / (len(counts) - i)

        if per_lang_budget > count * epochs_per_lang:
            # If per-language budget exceeds N epochs of l, use N epochs
            allocated_budget[lang] = count * epochs_per_lang
        else:
            # Otherwise use uniform per-language budget
            allocated_budget[lang] = per_lang_budget

        # Update the remaining budget
        remaining_budget -= allocated_budget[lang]

    # Normalize the allocated budget to get the sampling distribution
    total_allocated = sum(allocated_budget.values())
    sampling_distribution = {lang: budget / total_allocated for lang, budget in allocated_budget.items()}

    return sampling_distribution


if __name__ == '__main__':
    parser = ArgumentParser()
    parser.add_argument("--seq_len", type=int, default=8192)
    parser.add_argument("--batch_size", type=int, default=512)
    parser.add_argument("--max_steps", type=int, default=2500)

    parser.add_argument("--wura_proportion", type=float, default=1.0)

    parser.add_argument("--max_epochs", type=int, default=4)
    parser.add_argument("--wura_sampling", type=str, default="unimax")

    parser.add_argument("--complement", type=str, default="")

    args = parser.parse_args()

    token_budget = round(args.batch_size * args.seq_len * args.max_steps * args.wura_proportion)

    # Pre-compute dataset statistics for the wura data
    num_tokens_statistics = {
        "afr": 1431502848,
        "amh": 970473472,
        "arz": 134291456,
        "eng": 855146496,
        "fra": 896335872,
        "hau": 319528960,
        "ibo": 73678848,
        "kin": 74588160,
        "mlg": 200138752,
        "nya": 97189888,
        "orm": 19267584,
        "por": 598196224,
        "sna": 82214912,
        "som": 771809280,
        "sot": 73302016,
        "swa": 1223221248,
        "tir": 27222016,
        "xho": 44171264,
        "yor": 76234752,
        "zul": 105152512,
    }


    if args.wura_sampling == "unimax":
        sampling_distribution = unimax(num_tokens_statistics, token_budget, args.max_epochs)
    elif args.wura_sampling == "uniform":
        num_tokens_total = sum(num_tokens_statistics.values())
        epochs = token_budget / num_tokens_total
        if epochs > args.max_epochs:
            raise ValueError(f"Data will be repeated for more than {args.max_epochs} epochs")

        sampling_distribution = {k: v / num_tokens_total for k, v in num_tokens_statistics.items()}
    else:
        raise ValueError(f"Unknown sampling strategy: {args.wura_sampling}")

    for lang, proportion in sampling_distribution.items():
        print(f"wura-train/{lang}@{proportion * args.wura_proportion:.6f}")

    complements = {
        "wiki": {"dolmawiki": 1.0},
        "math": {"open-web-math": 1.0},
        "edu": {"fineweb-edu-100B": 1.0},
        "edu+math": {"fineweb-edu-100B": 0.5, "open-web-math": 0.5},
        "dclm+math": {"dclm-baseline-350B": 0.9, "open-web-math": 0.1},
        "dclm": {"dclm-baseline-350B": 1.0},
        "none": {},
    }

    for dataset, proportion in complements[args.complement].items():
        print(f"{dataset}@{proportion * (1-args.wura_proportion):.6f}")
