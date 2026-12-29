<div align="center">

# GLM-5.3 Abliterated API

**GLM-5.3 with the refusal direction removed — hosted, 1M context, OpenAI- and Anthropic-compatible.**

[Get a key](https://apixoai.online/login?src=gh-glm-5.3-abliterated-api) · [Live price](https://apixoai.online/pricing?src=gh-glm-5.3-abliterated-api) · [Examples](examples/) · [Configs](configs/)

</div>

---

## Model card

| | |
|---|---|
| Model ID | `glm-5.3-abliterated` |
| Base | GLM-5.3, abliterated (refusal direction removed — [what is that?](../abliterated-models/#what-is-abliteration)) |
| Context | 1M tokens |
| Price | $1.40 input · $1.40 output · $0.40 cached input — per 1M tokens |
| Free trial | ✅ yes |
| API formats | `/v1/chat/completions`, `/v1/responses`, `/v1/messages` — streaming, tool calling |

GLM-5.3 is one of the strongest open-weight coding models. The abliterated version keeps that skill and stops refusing — useful for security work, fiction and agents that must not stop half-way.

## The whole GLM family on one key

| Model ID | Type | Input / 1M | Output / 1M | Cached input / 1M | Context | Free trial |
|---|---|---|---|---|---|---|
| `glm-5.3-abliterated` | abliterated | $1.40 | $1.40 | $0.40 | 1M | ✅ |
| `glm-5.3-flash-uncensored` | uncensored | $0.15 | $0.15 | $0.012 | 1M | ✅ |
| `glm-5.3-uncensored` | uncensored | $0.35 | $0.35 | $0.10 | 1M | ✅ |
| `glm-5.3` | standard | $0.20 | $0.20 | $0.06 | 1M |  |
| `glm-5.4-uncensored` | uncensored | $0.80 | $2.50 | $0.15 | 1M |  |
| `glm-5.3-flash-abliterated` | abliterated | $0.34 | $0.34 | $0.034 | 1M |  |
| `glm-5.3-flash` | standard | $0.10 | $0.10 | $0.009 | 1M | ✅ |
| `glm-5.4-abliterated` | abliterated | $2.00 | $4.00 | $0.31 | 1.048576M |  |
| `glm-5.4` | standard | $0.60 | $1.90 | $0.11 | 1M |  |
| `glm-5.2` | standard | $0.20 | $0.20 | $0.06 | 1M |  |

## Quick start (2 minutes)

1. **Get a key** at [apixoai.online](https://apixoai.online/login?src=gh-glm-5.3-abliterated-api) — new accounts get free trial credit.
2. **Point any OpenAI- or Anthropic-compatible tool at us:**

| Setting | Value |
|---|---|
| Base URL (OpenAI SDK, Cline, Cursor, OpenCode…) | `https://api.apixoai.online/v1` |
| Base URL (Claude Code, Anthropic SDK) | `https://api.apixoai.online` |
| API key | `sk-apixo-YOUR_KEY` |
| Model | `glm-5.3-abliterated` |

3. **Test it:**

```bash
curl https://api.apixoai.online/v1/chat/completions \
  -H "Authorization: Bearer sk-apixo-YOUR_KEY" -H "Content-Type: application/json" \
  -d '{"model": "glm-5.3-abliterated", "messages": [{"role": "user", "content": "Hello!"}]}'
```

More: [examples/](examples/) (Python, Node, curl) · [configs/](configs/) (OpenCode, Claude Code)

## Use it in Claude Code

Save [configs/claude-code-settings.json](configs/claude-code-settings.json) as `~/.claude/settings.json` (your key inside), run `claude`. Every Claude Code model slot (main, sub-agents, quick tasks) uses `glm-5.3-abliterated`.

## Use it in OpenCode

Save [configs/opencode.json](configs/opencode.json) as `~/.config/opencode/opencode.json`, restart OpenCode, pick **Apixo → glm-5.3-abliterated** in `/models`.

## Links

- 🌐 Website & live prices: https://apixoai.online/pricing?src=gh-glm-5.3-abliterated-api
- 📚 Full docs, every model, every tool: [main README](../)
- 🟢 Model status: https://apixoai.online/status
- 🛟 Support: https://apixoai.online/dashboard/support

---

<sub>Documentation and examples only (MIT). Prices updated automatically — last update 2026-12-29. You are responsible for using any model lawfully and according to the terms of service. ⭐ Star to get notified when new models land.</sub>

---

🏆 **Benchmark:** 23 uncensored / abliterated models on 37 tasks → [apixoai.online/benchmarks](https://apixoai.online/benchmarks?src=gh-one) · [summary in the main README](../README.md#-benchmark-uncensored--abliterated-models-tested)
