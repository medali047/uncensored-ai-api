# Claude Code

_Step-by-step: use Claude Code with Apixo on Windows, Mac or Linux. Install, add one settings file, start coding._

> **Hit your Claude Code limit?** Run Claude Code on your own Apixo key: pay per token, no 5-hour windows, no weekly cap. **[Get your API key →](https://apixoai.online/login)** · [See prices vs official](https://apixoai.online/pricing)

This guide takes about **3 minutes**. You need: your Apixo API key (from the [dashboard](https://apixoai.online/dashboard) or `/apikey` in the [Telegram bot](https://t.me/Apixo_bot)) and some balance.

> **Easiest way:** open [Dashboard → Setup → Claude Code](https://apixoai.online/dashboard/setup) and click **Download**. You get a `settings.json` with your key and model already inside, so you can skip step 3 below.

## Step 1: install Claude Code

Skip this step if typing `claude` in a terminal already works.

**Windows:** click Start, type **PowerShell**, press Enter. Paste this line and press Enter:

```powershell
irm https://claude.ai/install.ps1 | iex
```

**Mac:** press Cmd+Space, type **Terminal**, press Enter. **Linux:** open your terminal. Paste this line and press Enter:

```bash
curl -fsSL https://claude.ai/install.sh | bash
```

When it finishes, **close the window** (a new window is needed so the `claude` command is found).

## Step 2: open the settings folder

Claude Code reads its settings from a folder called `.claude` in your home folder. These commands create it if needed and open it.

**Windows** (PowerShell):

```powershell
mkdir $HOME\.claude -Force; explorer $HOME\.claude
```

**Mac** (Terminal):

```bash
mkdir -p ~/.claude && open ~/.claude
```

**Linux:** `mkdir -p ~/.claude`, then use the folder `~/.claude`.

## Step 3: create settings.json

In that folder, create a file named exactly **`settings.json`** with this content. Replace `sk-apixo-YOUR_KEY` with **your** key (keep the quotes):

```json
{
  "env": {
    "ANTHROPIC_BASE_URL": "https://api.apixoai.online",
    "ANTHROPIC_AUTH_TOKEN": "sk-apixo-YOUR_KEY",
    "ANTHROPIC_MODEL": "claude-sonnet-5",
    "ANTHROPIC_DEFAULT_OPUS_MODEL": "claude-sonnet-5",
    "ANTHROPIC_DEFAULT_SONNET_MODEL": "claude-sonnet-5",
    "ANTHROPIC_DEFAULT_HAIKU_MODEL": "claude-sonnet-5",
    "CLAUDE_CODE_SUBAGENT_MODEL": "claude-sonnet-5"
  }
}
```

The full path is:

| System | Path |
|---|---|
| Windows | `C:\Users\<your name>\.claude\settings.json` |
| Mac / Linux | `~/.claude/settings.json` |

> **Windows tip:** Notepad likes to save `settings.json.txt`. In the Save window pick **Save as type: All files**, or turn on File Explorer → View → Show → **File name extensions** and check the name.

> **Already have a settings.json?** Don't replace it. Copy only the `"env": { … }` block into your file.

## Step 4: start Claude Code

Open a **new** terminal window, go to your project folder and start Claude Code:

```bash
cd path/to/your/project
claude
```

Type **hi**. If it answers, you're done ✅

## Choosing a model

All five model lines use the **same** model on purpose: Claude Code runs helper tasks (sub-agents, summaries, background steps) on its own Opus / Sonnet / Haiku settings. If you set only `ANTHROPIC_MODEL`, those tasks still ask for the default Claude models.

To use another model (for example a cheaper DeepSeek or GLM model), copy its ID from [the model list](https://apixoai.online/models) into **all five lines**. You can also switch inside Claude Code with `/model <model id>`. Every model works, not only Claude models.

## Something wrong?

| What you see | What to do |
|---|---|
| Claude Code asks you to **log in** to Anthropic | The file is in the wrong folder or has the wrong name. Check step 3 (`settings.json`, not `settings.json.txt` or `settings (1).json`). |
| **401** / *Invalid API key* | Copy your key again from the [dashboard](https://apixoai.online/dashboard). If you regenerated it, the old one stops working. |
| **402** / *Insufficient balance* | [Top up](https://apixoai.online/dashboard/billing) from $1. |
| **400** / *model not found* | The model ID has a typo. Copy it exactly from [the model list](https://apixoai.online/models). |
| `claude` is *not recognized* / *command not found* | Close the terminal and open a new one after installing (step 1). |
| A model is slow or failing | Check [status](https://apixoai.online/status) and pick another model for now. |

Still stuck? Open a [support ticket](https://apixoai.online/dashboard/support) with a screenshot, and we'll help you.

## For advanced users: environment variables

Instead of the file you can set environment variables for the current terminal.

**Mac / Linux:**

```bash
export ANTHROPIC_BASE_URL=https://api.apixoai.online
export ANTHROPIC_AUTH_TOKEN=sk-apixo-YOUR_KEY
export ANTHROPIC_MODEL=claude-sonnet-5
export ANTHROPIC_DEFAULT_OPUS_MODEL=claude-sonnet-5
export ANTHROPIC_DEFAULT_SONNET_MODEL=claude-sonnet-5
export ANTHROPIC_DEFAULT_HAIKU_MODEL=claude-sonnet-5
export CLAUDE_CODE_SUBAGENT_MODEL=claude-sonnet-5
claude
```

**Windows (PowerShell):**

```powershell
$env:ANTHROPIC_BASE_URL="https://api.apixoai.online"
$env:ANTHROPIC_AUTH_TOKEN="sk-apixo-YOUR_KEY"
$env:ANTHROPIC_MODEL="claude-sonnet-5"
$env:ANTHROPIC_DEFAULT_OPUS_MODEL="claude-sonnet-5"
$env:ANTHROPIC_DEFAULT_SONNET_MODEL="claude-sonnet-5"
$env:ANTHROPIC_DEFAULT_HAIKU_MODEL="claude-sonnet-5"
$env:CLAUDE_CODE_SUBAGENT_MODEL="claude-sonnet-5"
claude
```

These only last until you close the terminal. The settings file is permanent.

> Prompt caching is used heavily by Claude Code. Cached tokens are billed at the cache price, which keeps long sessions cheap.

---
[← All docs](README.md) · Website version: https://apixoai.online/docs/claude-code
