# Apixo Code (CLI)

_Apixo Code: our own AI coding agent for the terminal. One-line install, browser login, 50+ models, no config files._

> **The easiest way to code with Apixo.** Apixo Code is our own coding agent for the terminal (based on the open-source OpenCode). No config file, no key to paste: install, log in with your browser, start coding. Having trouble setting up OpenCode, Cline or Claude Code? Use this instead.

![Apixo Code editing a file](https://apixoai.online/apixo-code/chat.png)

## 1. Install

**Windows** — open **PowerShell** and paste:

```powershell
irm undefined/cli/install.ps1 | iex
```

**macOS / Linux** — open **Terminal** and paste:

```bash
curl -fsSL undefined/cli/install.sh | sh
```

Then **open a new terminal window** so the `apixo-code` command is found.

## 2. Log in

Go to your project folder and start it:

```bash
cd my-project
apixo-code
```

The first time, your browser opens a Apixo page:

1. Log in (or create an account: new accounts get trial credit).
2. Check that the code on the page is the same as in your terminal.
3. Click **Allow**. The terminal continues by itself.

> **Security:** only click Allow for a terminal **you** started. If someone sends you an Apixo Code login link, click **Deny**: Allow would let them spend your balance. After every new login you get a 🔐 alert in the dashboard bell and on Telegram. Not you? Regenerate your key on the [dashboard](https://apixoai.online/dashboard), this logs every terminal out.

**Server without a browser (VPS, SSH)?** Log in with your key instead:

```bash
apixo-code login --key sk-apixo-YOUR_KEY
```

## 3. Code

Type what you want: *"add a login page"*, *"fix the failing test"*, *"explain this project"*. Apixo Code reads your files, shows every change as a diff and runs commands (it asks before risky ones).

| Key / command | What it does |
|---|---|
| `/models` | switch model (all your Apixo models are listed) |
| `Tab` | switch agent: **Build** (makes changes) / **Plan** (only plans) |
| `Ctrl+P` | all commands |
| `/new` | new session |
| `Esc` | stop the current answer |

Your **balance** is shown at the bottom (◆ $12.34). It turns yellow under $1: [top up here](https://apixoai.online/dashboard/billing).

## Built-in extras (what makes it different)

Every extra can be turned off. Defaults are chosen to save you money and time.

| Extra | What it does | Default | Turn off / change |
|---|---|---|---|
| 🟢 **Live model status** | a 🟢 online / 🟡 slow / 🔴 offline dot next to every model, updated instantly | on | `APIXO_STATUS=off` |
| **Never type "continue"** | answers cut off by the output limit or empty replies continue by themselves; failed requests retry for ~3 min ("Reconnecting…") | on | `APIXO_AUTOCONTINUE=off` |
| **No charge for broken requests** | if the provider breaks an answer mid-way, that attempt is free (it is retried automatically) | always | — |
| 🧾 **Receipt** | under every finished answer: requests, real cost, what the cache saved | on | — |
| 💰 **Budget per task** | a task stops when it reaches your limit; type *continue* to go on | off | `apixo-code budget 0.50` / `apixo-code budget off` |
| 📱 **Phone pings** | a Telegram message (or the 🔔 bell) when a task longer than 2 min ends, or when it waits 60 s for your permission | on | `apixo-code notify off` · test: `apixo-code notify test` |
| 🖥 **Survives a closed terminal** | closing the window or losing SSH doesn't kill a running task (macOS / Linux); next start says "finished while you were away" — open it with `/sessions` | on | `APIXO_DETACH=off` |
| 🗜 **Free smart compact** | long chats are summarized early (75% of the context, max 200k tokens) by a fast model, **free of charge**, so every next message is cheaper and answers stay sharp | on | — |
| 🧠 **Local project memory** | short notes about your project (stack, commands, your preferences) so you repeat yourself less — stored **only on your computer**, secrets removed | on | `apixo-code memory off` · see: `apixo-code memory show` · delete: `apixo-code memory clear` |
| 🔄 **Auto-update** | new versions download in the background and start next time; signed and checked; automatic rollback if one fails | on | `apixo-code autoupdate off` |

> **Privacy:** the CLI sends its version and OS with requests (to fix problems on your system faster). Your code and prompts are never stored by us; project memory never leaves your computer except inside the request that updates it.

## Commands

| Command | What it does |
|---|---|
| `apixo-code` | start in the current folder |
| `apixo-code run "task"` | one task without the UI (scripts, CI) |
| `apixo-code login` | log in with the browser |
| `apixo-code login --key sk-...` | log in with an API key |
| `apixo-code whoami` | account, balance, number of models |
| `apixo-code logout` | remove the saved key from this computer |
| `apixo-code doctor` | checks install, network, login, balance and your model — and tells you how to fix each problem |
| `apixo-code doctor --support "what happened"` | sends that report to our support (no code, no prompts, no key) |
| `apixo-code budget 0.50` | $ limit per task (`off` to remove) |
| `apixo-code notify on` / `off` / `test` | phone pings for long tasks |
| `apixo-code memory show` / `clear` / `off` | local project memory |
| `apixo-code upgrade` | update now (`--rollback` = back to the previous version) |
| `apixo-code autoupdate on` / `off` | automatic updates |
| `apixo-code --version` | installed version |

Advanced: set `APIXO_API_KEY` in your environment to skip the login (CI, Docker).

## Update / uninstall

- **Update:** automatic (in the background, used the next time you start). Update now: `apixo-code upgrade`. Versions older than 0.1.2 have no auto-update: run the install command again once. Your login and settings stay.
- **Uninstall:** delete the folder `~/.apixo-code` (Windows: `%USERPROFILE%\.apixo-code`). Settings live in `~/.config/apixo-code`, the saved login in `~/.local/share/apixo-code`.

## Troubleshooting

**First run `apixo-code doctor`** — it checks everything and prints the fix.

- **`apixo-code` is not recognized / command not found:** open a **new** terminal window after installing.
- **The browser didn't open:** copy the link shown in the terminal into your browser.
- **"This code expired":** run `apixo-code` again to get a new code (codes last 10 minutes).
- **"Your saved key no longer works":** you regenerated your key. Apixo Code asks you to log in again.
- **Answers stop with a balance error:** [top up](https://apixoai.online/dashboard/billing), then continue.
- **"Unknown command or folder":** check the spelling with `apixo-code --help` (on version 0.1.1 the `upgrade` command doesn't exist yet: run the install command again).
- **"Reconnecting to the model…":** the model is busy; Apixo Code retries by itself. If it gives up, pick a 🟢 model with `/models` and type *continue*.
- Still stuck? `apixo-code doctor --support "what happened"`, open a ticket in [Support](https://apixoai.online/dashboard/support) or message the [Telegram bot](https://t.me/Apixo_bot).

---
[← All docs](README.md) · Website version: https://apixoai.online/docs/apixo-code
