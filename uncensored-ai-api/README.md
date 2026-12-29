<div align="center">

# Uncensored AI API

**23 uncensored & abliterated language models. One API key. OpenAI- and Anthropic-compatible.**

[Get a key](https://apixoai.online/login?src=gh-uncensored-ai-api) · [Live prices](https://apixoai.online/pricing?src=gh-uncensored-ai-api) · [Examples](examples/) · [Configs](configs/) · [All models](../)

</div>

---

Normal chat models refuse a lot: dark fiction, villains, role-play, blunt medical or legal questions, security research, red-teaming your own prompts. **Uncensored** and **abliterated** models answer instead — and they plug into the tools you already use (Claude Code, OpenCode, Cline, Cursor, LangChain, the OpenAI and Anthropic SDKs) by changing one model string.

## Models & prices (live)

_Sorted by popularity. USD per 1M tokens. ✅ = included in the free trial._

| Model ID | Type | Input / 1M | Output / 1M | Cached input / 1M | Context | Free trial |
|---|---|---|---|---|---|---|
| `deepseek-v4.1-flash-1017-abliterated` | abliterated | $0.30 | $0.30 | $0.12 | 1M | ✅ |
| `glm-5.3-abliterated` | abliterated | $1.40 | $1.40 | $0.40 | 1M | ✅ |
| `kimi-k3.1-pro-abliterated` | abliterated | $2.00 | $3.50 | $0.60 | 1M |  |
| `deepseek-v4.1-flash-abliterated` | abliterated | $0.30 | $0.30 | $0.10 | 1M | ✅ |
| `deepseek-v4.1-flash-1214-abliterated` | abliterated | $0.40 | $1.80 | $0.08 | 1.048576M |  |
| `deepseek-v4.1-flash-abliterated-fast` | abliterated | $1.40 | $1.40 | $0.32 | 1M | ✅ |
| `glm-5.3-flash-uncensored` | uncensored | $0.15 | $0.15 | $0.012 | 1M | ✅ |
| `kimi-k3.1-pro-uncensored` | uncensored | $1.00 | $5.00 | $0.10 | — |  |
| `glm-5.3-uncensored` | uncensored | $0.35 | $0.35 | $0.10 | 1M | ✅ |
| `deepseek-v4-pro-uncensored` | uncensored | $0.50 | $0.50 | $0.008 | 1M | ✅ |
| `deepseek-v4.1-flash-1017-abliterated-fast` | abliterated | $1.40 | $1.40 | $0.32 | 1M | ✅ |
| `glm-5.4-uncensored` | uncensored | $0.80 | $2.50 | $0.15 | 1M |  |
| `deepseek-v4-pro-abliterated` | abliterated | $0.80 | $3.20 | $0.08 | 1M |  |
| `kimi-k3-uncensored` | uncensored | $0.45 | $0.45 | $0.09 | 1M |  |
| `deepseek-v4.1-flash-1017-uncensored` | uncensored | $0.30 | $1.20 | $0.006 | 1.048576M |  |
| `glm-5.3-flash-abliterated` | abliterated | $0.34 | $0.34 | $0.034 | 1M |  |
| `glm-5.4-abliterated` | abliterated | $2.00 | $4.00 | $0.31 | 1.048576M |  |
| `deepseek-v4.1-flash-1214-uncensored` | uncensored | $0.30 | $1.20 | $0.006 | 1M |  |
| `kimi-k3-abliterated` | abliterated | $0.45 | $0.45 | $0.09 | 1M |  |
| `deepseek-v4.1-flash-uncensored` | uncensored | $0.30 | $1.20 | $0.006 | 1M |  |
| `qwen3-uncensored` | uncensored | $0.49 | $2.37 | $0.49 | 33k |  |
| `qwen3-abliterated` | abliterated | $0.49 | $2.37 | $0.49 | 33k |  |
| `gemma-4-31b-abliterated` | abliterated | $0.24 | $0.72 | $0.24 | 33k |  |

**Uncensored** = fine-tuned without refusal data. **Abliterated** = the "refusal direction" removed from the weights, so the model keeps its normal skills but stops saying "I can't help with that". More: [abliterated-models-api](../abliterated-models/).

## Quick start (2 minutes)

1. **Get a key** at [apixoai.online](https://apixoai.online/login?src=gh-uncensored-ai-api) — new accounts get free trial credit.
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

## Good uses

- ✍️ **Fiction & role-play** — villains, horror, mature themes, no lectures.
- 🔐 **Security work** — explain exploits in your own lab, write detection rules, CTF help, test your app's guardrails.
- 🧪 **Red-teaming & evals** — see how a model behaves without its safety layer.
- 💬 **Straight answers** — medical, legal and financial questions without "consult a professional" on every line.
- 🤖 **Agents** — no random refusals in the middle of a long Claude Code / OpenCode task.

## FAQ

**Is it really one key for all models?** Yes — and the same key also works for Claude, GPT, Kimi, Gemini and others ([full list](../MODELS.md)).

**Do you store prompts?** API requests are not stored — only token counts for billing.

**How do I pay?** Prepaid balance, crypto top-up (USDT, USDC, BTC, ETH, LTC…), pay per token, no subscription.

**Anything you won't do?** Illegal content stays illegal. You are responsible for lawful use.

## Links

- 🌐 Website & live prices: https://apixoai.online/pricing?src=gh-uncensored-ai-api
- 📚 Full docs, every model, every tool: [main README](../)
- 🟢 Model status: https://apixoai.online/status
- 🛟 Support: https://apixoai.online/dashboard/support

---

<sub>Documentation and examples only (MIT). Prices updated automatically — last update 2026-12-29. You are responsible for using any model lawfully and according to the terms of service. ⭐ Star to get notified when new models land.</sub>

---

🏆 **Benchmark:** 23 uncensored / abliterated models on 37 tasks → [apixoai.online/benchmarks](https://apixoai.online/benchmarks?src=gh-one) · [summary in the main README](../README.md#-benchmark-uncensored--abliterated-models-tested)
