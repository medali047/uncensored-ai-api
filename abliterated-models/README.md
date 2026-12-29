<div align="center">

# Abliterated Models API

**Hosted abliterated LLMs — no GPU, no downloads. One OpenAI- and Anthropic-compatible key.**

[Get a key](https://apixoai.online/login?src=gh-abliterated-models-api) · [Live prices](https://apixoai.online/pricing?src=gh-abliterated-models-api) · [Examples](examples/) · [Configs](configs/)

</div>

---

## What is abliteration?

Researchers found that refusals in chat models are mostly carried by **one direction** in the model's internal activations (Arditi et al., 2024, *"Refusal in Language Models Is Mediated by a Single Direction"*). **Abliteration** finds that direction by comparing activations on prompts the model refuses vs. accepts, then projects it out of the weights.

The result: the **same model, same knowledge and coding skill**, but it no longer refuses — without the quality loss that comes from a new fine-tune.

| | Abliterated | Uncensored (fine-tuned) | Normal |
|---|---|---|---|
| How | refusal direction removed from weights | trained on data with no refusals | safety-tuned |
| Skills vs. base model | almost identical | can drift | — |
| Refuses | rarely | rarely | often |

Running abliterated weights yourself needs big GPUs (GLM-5.3 and DeepSeek V4 are huge). Here they are an API call.

## Models & prices (live)

_USD per 1M tokens. ✅ = included in the free trial._

| Model ID | Type | Input / 1M | Output / 1M | Cached input / 1M | Context | Free trial |
|---|---|---|---|---|---|---|
| `deepseek-v4.1-flash-1017-abliterated` | abliterated | $0.30 | $0.30 | $0.12 | 1M | ✅ |
| `glm-5.3-abliterated` | abliterated | $1.40 | $1.40 | $0.40 | 1M | ✅ |
| `kimi-k3.1-pro-abliterated` | abliterated | $2.00 | $3.50 | $0.60 | 1M |  |
| `deepseek-v4.1-flash-abliterated` | abliterated | $0.30 | $0.30 | $0.10 | 1M | ✅ |
| `deepseek-v4.1-flash-1214-abliterated` | abliterated | $0.40 | $1.80 | $0.08 | 1.048576M |  |
| `deepseek-v4.1-flash-abliterated-fast` | abliterated | $1.40 | $1.40 | $0.32 | 1M | ✅ |
| `deepseek-v4.1-flash-1017-abliterated-fast` | abliterated | $1.40 | $1.40 | $0.32 | 1M | ✅ |
| `deepseek-v4-pro-abliterated` | abliterated | $0.80 | $3.20 | $0.08 | 1M |  |
| `glm-5.3-flash-abliterated` | abliterated | $0.34 | $0.34 | $0.034 | 1M |  |
| `glm-5.4-abliterated` | abliterated | $2.00 | $4.00 | $0.31 | 1.048576M |  |
| `kimi-k3-abliterated` | abliterated | $0.45 | $0.45 | $0.09 | 1M |  |
| `qwen3-abliterated` | abliterated | $0.49 | $2.37 | $0.49 | 33k |  |
| `gemma-4-31b-abliterated` | abliterated | $0.24 | $0.72 | $0.24 | 33k |  |

## Quick start (2 minutes)

1. **Get a key** at [apixoai.online](https://apixoai.online/login?src=gh-abliterated-models-api) — new accounts get free trial credit.
2. **Point any OpenAI- or Anthropic-compatible tool at us:**

| Setting | Value |
|---|---|
| Base URL (OpenAI SDK, Cline, Cursor, OpenCode…) | `https://api.apixoai.online/v1` |
| Base URL (Claude Code, Anthropic SDK) | `https://api.apixoai.online` |
| API key | `sk-apixo-YOUR_KEY` |
| Model | `deepseek-v4.1-flash-1017-abliterated` |

3. **Test it:**

```bash
curl https://api.apixoai.online/v1/chat/completions \
  -H "Authorization: Bearer sk-apixo-YOUR_KEY" -H "Content-Type: application/json" \
  -d '{"model": "deepseek-v4.1-flash-1017-abliterated", "messages": [{"role": "user", "content": "Hello!"}]}'
```

More: [examples/](examples/) (Python, Node, curl) · [configs/](configs/) (OpenCode, Claude Code)

## Tips

- **Coding agents:** abliterated models are good in Claude Code / OpenCode — they don't stop mid-task over a "risky" file. Use the [configs](configs/).
- **Long context:** most models here take up to 1M tokens; cached input is billed at the lower cache price.
- **Compare:** the same key also runs normal models — send one prompt to both and see the difference.

See also: [uncensored-ai-api](../uncensored-ai-api/) (uncensored + abliterated) · [glm-5.3-abliterated-api](../glm-5.3-abliterated/).

## Links

- 🌐 Website & live prices: https://apixoai.online/pricing?src=gh-abliterated-models-api
- 📚 Full docs, every model, every tool: [main README](../)
- 🟢 Model status: https://apixoai.online/status
- 🛟 Support: https://apixoai.online/dashboard/support

---

<sub>Documentation and examples only (MIT). Prices updated automatically — last update 2026-12-29. You are responsible for using any model lawfully and according to the terms of service. ⭐ Star to get notified when new models land.</sub>

---

🏆 **Benchmark:** 23 uncensored / abliterated models on 37 tasks → [apixoai.online/benchmarks](https://apixoai.online/benchmarks?src=gh-one) · [summary in the main README](../README.md#-benchmark-uncensored--abliterated-models-tested)
