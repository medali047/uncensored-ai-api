# Claude Desktop

_Step-by-step: connect the Claude Desktop app to Apixo with the third-party gateway settings._

The Claude Desktop app (Windows and Mac) can use Apixo instead of an Anthropic account. This guide takes about **3 minutes**. You need your Apixo API key (from the [dashboard](https://apixoai.online/dashboard) or `/apikey` in the [Telegram bot](https://t.me/Apixo_bot)) and some balance.

## Step 1: install the app

Download Claude Desktop from [claude.ai/download](https://claude.ai/download), install it and open it.

## Step 2: turn on developer mode

In the app menu click **Help → Troubleshooting → Enable Developer Mode**. A new **Developer** menu appears.

## Step 3: open the gateway settings

Click **Developer → Configure Third-Party Inference…**

## Step 4: fill in the connection

In **Connection**, choose **Gateway**, then fill in the **Gateway credentials** card:

| Field | What to put |
|---|---|
| Credential kind | **Static API key** |
| Gateway base URL | `https://api.apixoai.online` |
| Gateway API key | your `sk-apixo-YOUR_KEY` key |
| Gateway auth scheme | **x-api-key** (Bearer also works) |

> ⚠️ Type the base URL **exactly** as shown, **without** `/v1` at the end. The app adds `/v1` by itself.

## Step 5: add models

Scroll down to **Models** and add the model IDs you want, one by one, copied exactly from [the model list](https://apixoai.online/models). For example:

- `claude-sonnet-5`
- `gpt-6-astra`
- `gemini-4-neon`

> Claude Desktop only finds **Claude-named** models by itself. Every other model (GPT, DeepSeek, GLM, Qwen…) must be added here by hand, or it won't show up.

## Step 6: save and restart

Click **Apply Changes**. Then **quit Claude Desktop completely** and open it again. The app only reads these settings when it starts.

- **Windows:** close the window, then right-click the Claude icon near the clock → **Quit**.
- **Mac:** press **Cmd+Q**.

## Step 7: test

Pick one of your models in the model menu under the chat box and type **hi**. If it answers, you're done ✅

You can also click **Test connection** in the settings window.

## Something wrong?

| What you see | What to do |
|---|---|
| *Gateway /v1/models returned HTTP 404* | Remove `/v1` from the end of the base URL (step 4). |
| *The connection test needs at least one model* | Add at least one model ID under **Models** (step 5). |
| **401** / *Invalid API key* | Paste your key again from the [dashboard](https://apixoai.online/dashboard). If you regenerated it, the old one stops working. |
| **402** / *Insufficient balance* | [Top up](https://apixoai.online/dashboard/billing) from $1. |
| No **Developer** menu | Do step 2 again, then restart the app. |
| Settings changed but nothing happens | Fully quit the app (step 6) and open it again. |

Still stuck? Open a [support ticket](https://apixoai.online/dashboard/support) with a screenshot, and we'll help you.

> Want Claude in a terminal instead? See the [Claude Code guide](https://apixoai.online/docs/claude-code).

---
[← All docs](README.md) · Website version: https://apixoai.online/docs/claude-desktop
