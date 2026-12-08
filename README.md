# Mnemosyne

Learning as a junior developer today means deciding, again and again, when to use AI and when not to. Lean on it too much and nothing sticks; avoid it and you fall behind.

Mnemosyne is a skill for Claude that settles the balance for you. It turns AI into your mentor: it teaches in the style that suits you, has you write the code yourself, and brings back what you learned at the moment you are about to forget it, so you learn efficiently and remember.

Run it inside the repository you work on and the learning happens there. Once you have learned an idea, Mnemosyne shows it in your own codebase, so the examples are the real code of your job, and your practice can be your actual tickets. It keeps track of your progress across sessions in a workspace folder.

It has two modes, set by a `developer` flag:

- **Developer on** (default): for developers who want to learn alongside AI while staying the authors of their own code. The learner types the code and Mnemosyne navigates. You get help one hint at a time, and a solution only appears after a real attempt.
- **Developer off**: for people who work alongside the code without writing it (product, design, support, leadership). Mnemosyne gives a plain-language tour of a repository, with diagrams, a glossary and scenario quizzes.

## Usage

```
/mnemosyne [What you want to learn]
/mnemosyne developer [on|off]
/mnemosyne debugging
```
Running the first command starts with a short interview asking what you already know, how you learn best etc...

## Install

Copy this message into Claude Code or the Claude app:

```text
Install the Mnemosyne skill from https://github.com/ayMissouri/Mnemosyne by following the Install section of its README.
```

Claude follows the steps below but you can also follow them yourself.

### Claude Code (CLI or desktop)

1. Clone `https://github.com/ayMissouri/Mnemosyne` into a temp directory.
2. Copy the `mnemosyne/` folder inside to `~/.claude/skills/mnemosyne/` (on Windows, `%USERPROFILE%\.claude\skills\mnemosyne\`). If that folder already exists, replace its contents as this would be an update.
3. Delete the temp repo clone from step 1.
4. Check that `~/.claude/skills/mnemosyne/SKILL.md` exists, then tell the learner to type `/mnemosyne`. If the command does not appear, run `/reload-skills`.

### Claude app (claude.ai, desktop or mobile)

Claude cannot add a skill to your account from a chat, so you upload it once:

1. Download [mnemosyne.skill](https://github.com/ayMissouri/Mnemosyne/releases/latest/download/mnemosyne.skill).
2. In Claude, open **Customize > Skills**, choose **+ > Create skill > Upload a skill**, and upload the file.
3. Type `/mnemosyne` in a new chat.

To update, delete the old skill and upload the new release.
