<p align="center">
  <img src="images/icon.png" alt="" width="96" />
</p>

<h1 align="center">Clustr</h1>

<p align="center">
  Run a cluster of coding agents on your Mac.<br />
  Every task gets its own branch, and one window shows which agent needs you.
</p>

<p align="center">
  <a href="https://github.com/gil10101/clustr/releases/latest/download/Clustr.dmg"><b>Download for Mac</b></a> &nbsp;·&nbsp; <a href="https://www.sokin.app/">Website</a>
</p>

Or paste this in Terminal:

```sh
curl -fsSL https://raw.githubusercontent.com/gil10101/clustr/main/install.sh | sh
```

<img src="images/workspace.webp" alt="Clustr with five projects in the sidebar, a chat with Claude Code that asks to run a command, and the diff of the branch beside it" />

## Hand a job to a team

One agent can start others, read what they did and send them back for more. Each helper is an ordinary tab, and none gets more permission than the agent that started it.

<img src="images/delegation.webp" alt="A Claude Code chat that leads three helpers, with the work of two of them in panes beside it" />

## From an idea to a merged pull request

Start from a prompt, a GitHub or Linear issue, a Notion page or a Slack thread.

<img src="images/composer.webp" alt="The start of a new workspace: an issue and a prompt for Claude Code and two helpers, over a dimmed star map" />

Read the diff, commit, open the pull request, follow its checks and merge, without leaving the window.

<img src="images/pull-requests.webp" alt="The pull requests of a project, with the checks and the timeline of one beside the list" />

## See what they build

Open your dev server next to the agent that is changing it. Click an element to send it to the agent.

<img src="images/browser.webp" alt="A web page in a browser tab beside the chat with the agent that works on it" />

## And the small things

- **Chat or terminal.** Sixteen agents have a chat, and every agent runs in a real terminal.
- **Quit whenever you like.** Agents in a terminal keep working in the background.
- **Undo a turn.** Put the files back as they were before it.
- **Other machines.** Run agents on anything you reach with ssh.
- **Dictation.** Speak a prompt. It is turned into text on your Mac.
- **Plan usage.** See how much of your limit is used, in Claude Code, Codex and four other agents.
- **Eleven themes**, light and dark, or one of your own.

<img src="images/light.webp" alt="The same window in the light theme, with the search box open over it" />

## Works with the agents you have

Claude Code, Codex, Gemini CLI, Antigravity, Cursor Agent, Grok Build, OpenCode, Copilot CLI, Amp, Droid, Devin CLI, Goose, Pi, Oh My Pi, Kimi Code, Kiro CLI, Mistral Vibe, Muse Code, Hermes Agent, Continue CLI and OpenClaude. Clustr uses the sign-in and the plan you already have. It has no account and no server of its own.

Clustr is young. Claude Code is the agent it has been tested with most.

## Install

You need a Mac with Apple silicon, macOS 13 or later, git, and at least one of the agents above.

**With the download:** open Clustr.dmg and drag Clustr to Applications. macOS blocks it the first time, because it is not signed with an Apple certificate. Go to System Settings, Privacy & Security, and click Open Anyway.

**With the command:** it puts Clustr in Applications, and it opens without that step.

Clustr downloads a new version by itself and tells you in its sidebar. One click restarts into it. Agents in a terminal keep running, and Clustr keeps your projects and settings.
