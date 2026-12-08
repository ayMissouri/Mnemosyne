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
/mnemosyne [What you want to learn] level [beginner|intermediate|advanced]
/mnemosyne developer [on|off]
/mnemosyne debugging
/mnemosyne build [change you want in this repo]
/mnemosyne delete
```
Running the first command starts with a short interview asking what you already know, how you learn best etc... 

Passing `level` skips the calibration quiz and starts you at that level. 

`build` starts from a change you want in the current repo. You write it yourself, learning whatever it needs along the way, and finish with the change committed.

`build` runs three helper skills, which also work on their own:

```
/mnemosyne:grill [change]   interviews you until the change is precise and worth building, then writes a spec
/mnemosyne:tdd [spec]       coaches you through it test-first, one red-green-refactor cycle at a time
/mnemosyne:review [base]    reviews your diff against the spec and for code quality, as questions you fix
```

`delete` removes your workspace (after asking you to confirm) so you can start over.

## Install

Copy this message into Claude Code or the Claude app:

```text
Install the Mnemosyne plugin from https://github.com/ayMissouri/Mnemosyne by following the "Steps for Claude" in the Install section of its README.
```

Or install it yourself with the steps under "Do it yourself".

### Steps for Claude

**In Claude Code (CLI or desktop)**, run these in a shell:

```
claude plugin marketplace add ayMissouri/Mnemosyne
claude plugin install mnemosyne@mnemosyne
```

If the marketplace is already added, run `claude plugin marketplace update mnemosyne` first so the user gets the latest version. Then tell the user to run `/reload-plugins` and type `/mnemosyne`.

**In the Claude app (claude.ai, desktop or mobile)**, you cannot add a plugin to the account yourself, but you can hand the user a plugin card with a Save button:

1. Download https://github.com/ayMissouri/Mnemosyne/releases/latest/download/mnemosyne.plugin into your outputs folder, keeping the name `mnemosyne.plugin`.
2. Present that file to the user. The app shows it as a plugin card. Tell them to press **Save**, then type `/mnemosyne` in a new chat.
3. If you cannot download or present files, give the user the link from step 1 and the steps under "Do it yourself".

### Do it yourself

**Claude app:** download [mnemosyne.plugin](https://github.com/ayMissouri/Mnemosyne/releases/latest/download/mnemosyne.plugin), open **Customize > Plugins**, choose **Add > Upload plugin**, and upload the file. Then type `/mnemosyne` in a new chat. A plugin saved to your account also syncs to Claude Code.

**Claude Code:**

```
/plugin install mnemosyne --marketplace ayMissouri/Mnemosyne
```

On versions before 2.1.275, add the marketplace first:

```
/plugin marketplace add ayMissouri/Mnemosyne
/plugin install mnemosyne@mnemosyne
```

To update, run `/plugin marketplace update mnemosyne`, or turn on auto-update for it under `/plugin` > Marketplaces.
