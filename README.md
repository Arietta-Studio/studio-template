<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/Arietta-Studio/.github/master/profile/assets/logo-dark.webp">
  <img width="400" alt="Arietta Studio" src="https://raw.githubusercontent.com/Arietta-Studio/.github/master/profile/assets/logo-light.webp">
</picture>

**Your own AI studio, run from Telegram.**

You talk to your assistant in your own Telegram bot. It works on your studio's computer<br>
and keeps everything it makes in your own private GitHub repository.

[![Check](https://github.com/Arietta-Studio/studio-template/actions/workflows/check.yml/badge.svg)](https://github.com/Arietta-Studio/studio-template/actions/workflows/check.yml)
[![GitHub template](https://img.shields.io/badge/GitHub-template-AF95C2?labelColor=141227&logo=github&logoColor=white)](https://github.com/Arietta-Studio/studio-template)
[![Telegram](https://img.shields.io/badge/runs%20from-Telegram-417CA7?labelColor=141227&logo=telegram&logoColor=white)](#start)
[![Docker](https://img.shields.io/badge/image-ghcr.io%2Farietta--studio%2Fstudio-417CA7?labelColor=141227&logo=docker&logoColor=white)](https://github.com/orgs/Arietta-Studio/packages)
[![Studio types](https://img.shields.io/badge/studios-content%20%7C%20general%20%7C%20co--worker-AF95C2?labelColor=141227)](#studio-types)
[![License](https://img.shields.io/badge/license-Arietta%20Studio-AF95C2?labelColor=141227)](LICENSE)

[Start](#start) · [How it works](#how-it-works) · [Studio types](#studio-types) · [What's inside](#whats-inside) · [Working with your studio](#working-with-your-studio) · [Coming back](#coming-back)

</div>

---

> [!NOTE]
> This repository is the starting point of every studio. You don't copy it yourself: when you sign up, your
> studio's computer makes your own private copy in your GitHub organization and fills it in for you.

## Start

| Step | What happens |
|:---:|---|
| **1** | **Open [@AriettaStudioBot](https://t.me/AriettaStudioBot) in Telegram** and press **Start**. This is bot father, our sign-up bot. It asks what kind of studio you want and what to call it. |
| **2** | **Choose your studio's computer.** Use your own for free (a Mac, Windows or Linux computer that stays on; one line to paste, and it runs in Docker), or rent one from us, paid monthly. |
| **3** | **Get your own bot.** Bot father helps you make it. From then on your studio talks to you there. |
| **4** | **Sign in, in your own bot.** GitHub first, with a code: your studio becomes a private repository of yours, made from this template. Then the AI your assistant thinks with: Claude, with a paid plan (Pro or higher) or an API key, or OpenAI or LITIT Inference, with an API key. Last, one password for your vault. |
| **5** | **Start talking.** Your assistant says hello with a button to call it. You get to know each other, and pick its name and voice together. |

### First things to try

- 📞 **Call it.** Two minutes, and it knows who you are and what you need.
- 📱 **Ask for a small app**: "Make me an app to track my expenses." It opens inside Telegram.
- 🔌 **Connect something you use**: tap **Apps** in your bot, then **Store**.

### Computers to rent

| Size | CPU | GPU |
|:---:|---|---|
| **S** | 2 cores, 8 GB | NVIDIA RTX A5000, 24 GB |
| **M** | 4 cores, 16 GB | NVIDIA A40, 48 GB |
| **L** | 8 cores, 32 GB | NVIDIA A100, 80 GB |

## How it works

```mermaid
flowchart LR
    you(["You"]) -- "text, voice notes, calls" --> bot["Your Telegram bot"]
    bot --> computer["Your studio's computer<br/>(the studio's container image)"]
    computer -- "saves your work" --> repo[("Your private repository<br/>made from this template")]
    computer -. "links, calls and apps<br/>through Arietta Studio's relay" .-> you
```

The studio's software is not in this repository. It comes as a container image and runs on your studio's
computer, so your repository holds only your settings and your work.

## Studio types

| Type | For | Its folders |
|---|---|---|
| 🎬&nbsp;**`content`** | Videos and posts for your channels: ideas, scripts, voices, renders | `accounts/` `batches/` `library/` |
| 🧭&nbsp;**`general`** | An assistant for everything else: projects, research, notes | `projects/` `notes/` |
| 🤝&nbsp;**`coworker`** | A colleague who takes on real work for you and your clients | `work/` `clients/` |

Every studio also has `apps/` (small apps your assistant builds for you) and `voices/`. A studio can have more
than one type, like `type: [content, general]` in `studio.yaml`, with the main one first. Adding a type later
adds its folders and deletes nothing.

## What's inside

```text
.
├── studio.yaml        Your studio's settings: type, name, assistant, time zone, languages
├── AGENTS.md          Rules for the AI agents: the engine's, your type's, then your own
├── CLAUDE.md          Points to AGENTS.md
├── Makefile           Every studio command (make help), from the studio's software
├── .devcontainer/     Opens your studio in its container, if you use VS Code
└── .gitignore         What never goes into git: keys, generated data, big media
```

<details>
<summary><b>studio.yaml at a glance</b></summary>

```yaml
type: general            # content | general | coworker, or a list (the main one first)
name: My Studio
assistant:
  name:                  # none yet: you and your assistant choose one when you first talk
  choose_own_name: false
owner:
  timezone: UTC          # like Europe/Vilnius
voice_chat:
  languages: [en]        # en, de, lt, es, fr, it, pt
```

Change it here, or just ask your assistant.

</details>

## Working with your studio

- 💬 **Talk to your assistant** in your Telegram bot, by text, voice notes or calls. It saves this repository
  to GitHub as it goes, so you never need to touch the files.
- 👀 **Want to look?** Ask your assistant for a VS Code link. It opens your studio in the browser on your
  phone or laptop.
- 🛠️ **On your studio's computer**, `make help` shows every command.
- 🐳 **In VS Code on your own computer**, open the folder and choose *Reopen in Container*. Docker must be
  running.

> [!IMPORTANT]
> Keys, logins and passwords live in `secrets/` on your studio's computer, and generated data lives in `data/`.
> Both are in `.gitignore`, so never add them to git. Big files (videos, audio, AI shots) stay on your studio's
> computers too, so save the ones you want to keep before you stop a rented computer.

## Coming back

Your studio is this repository and its vault. If your computer is gone (a new one, or a rental that ended),
open [@AriettaStudioBot](https://t.me/AriettaStudioBot) again, tap **I already have a studio**, then **Move it or bring it back**. The new computer
brings your studio back.

## License

The starting files are Arietta Studio's, and what you and your studio add is yours. See [`LICENSE`](LICENSE).

<div align="center">
<sub>Made by <a href="https://github.com/Arietta-Studio">Arietta Studio</a></sub>
</div>
