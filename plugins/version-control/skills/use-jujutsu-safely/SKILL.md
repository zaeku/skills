---
name: use-jujutsu-safely
description: Use Jujutsu safely for repository inspection, code changes, history edits, conflict handling, recovery, bookmarks, and Git remote operations. Use when a repository contains a .jj directory, when the user mentions jj or Jujutsu, or when Git commands could change a Jujutsu-managed repository.
---

# Use Jujutsu Safely

Treat Jujutsu as the source of truth in a Jujutsu-managed repository. Follow this file instead of translating Git commands mechanically.

This file holds what applies before you know which task you are in. Everything else is in a linked reference, and the table at the end says when to read each one. **Read the reference before you act, not after a command surprises you.**

## Establish the repository mode

1. Check for a `.jj` directory at the repository root.
2. Run `jj root` to confirm the repository root.
3. Run `jj version` when command compatibility can affect the task.

Apply these cases:

- `.jj` exists and `.git` does not: Use `jj` to inspect and change repository state. The backing Git repository is at `.jj/repo/store/git`, and Git commands fail in the working directory.
- `.jj` and `.git` exist: Treat the repository as colocated. Use `jj` for commits and history edits.
- `.jj` does not exist: Initialize Jujutsu when the user asks for it. Do not initialize it otherwise. Name the mode before you run the command.

**`jj git init` and `jj git clone` produce a colocated repository.** `git.colocate` defaults to `true` on jj 0.47.1, for `jj git init`, `jj git clone` and `jj workspace add` alike. Pass `--no-colocate` when the user asked for Jujutsu alone, and read `jj config list --include-defaults git.colocate` first when the outcome matters: a machine that sets it to `false` inverts the default, and `--colocate` overrides it.

An existing Git repository can only be adopted colocated. `jj git init` in one imports its history and keeps the `.git` in place.

**Settings change what a command does.** This skill states Jujutsu's built-in defaults. A user config, a repository config or a `--config` flag can replace any of them: which revisions a command takes when you name none, which commits are immutable, whether a bookmark advances. When a default this skill names decides the outcome, read the value this repository uses first:

```sh
jj config list --include-defaults <name>
```

## Five rules that hold whatever you are doing

The rest of this skill assumes them.

**1. There is no staging area, and every `jj` command snapshots first.** `@` is the working-copy commit and every file edit is already part of it. A generated file or a build output enters `@` as soon as it exists. A command you think of as read-only — `jj status`, `jj log` — snapshots the working copy before it runs. A snapshot writes a commit, so a repository with commit signing configured signs on every command. **Where the signing key needs a human — a password manager that asks to unlock, or to approve each signature — that dialog is in front of the user, not in your terminal, and `jj status` waits on it with no output and no timeout.** A command of yours that produces nothing for a long time is that, often enough to check it first: stop the command and tell the user what their key store is asking. `--ignore-working-copy` reads the repository without a snapshot in the meantime. A file above the snapshot size limit is the one thing that does not enter `@`. Jujutsu refuses that file alone: it exits 0, leaves the file untracked, and records every other file normally. Add its pattern to `.gitignore`.

**The exception to rule 1: a workspace that is not yours loses files instead of snapshotting them.** That starts when another workspace rewrites the change this one has checked out, as `jj rebase -r` does. This workspace's working copy is then stale, and `jj workspace update-stale` removes the files it cannot account for: at least every file Jujutsu never snapshotted there, and snapshotted ones too.

`snapshot.auto-update-stale` decides who runs that command. The default is `false`, so the workspace refuses every `jj` command with `Error: The working copy is stale` until someone clears it by hand. Set to `true`, the next `jj` command clears it and exits 0.

Run `jj util snapshot` in every other workspace **before** you rewrite anything. Afterwards is too late: a stale workspace refuses `jj util snapshot` as well, and what is left is `cp`, or a `jj workspace remove` that takes the directory with it. See [concurrent-agents.md](references/concurrent-agents.md).

**2. Name revisions by ID. Never by position.** Each of these names whatever sits there at that instant: `heads(...)`, `@-`, "the tip", and any shell substitution that resolves one of them. A rebase, another workspace or a snapshot changes what they resolve to. The next command then acts on a different commit, and it reports nothing. A revset that matches **nothing** is the same failure with a quieter face: `jj log` and `jj diff` print nothing and exit 0, and a command that should have changed something reports `No revisions to abandon.` and exits 0 too. String patterns are where this bites — `description(base)` is an exact match and finds nothing where `description(substring:base)` finds the commit. Resolve the revset to an ID and confirm the ID before you act on it.

This matters most for `jj describe`, which overwrites a description without asking. It also takes its revisions positionally, so one `jj describe -r <revset> -m "<message>"` overwrites the description of every commit the revset resolves to.

**Record finished work with `jj commit -m`, not `jj describe`.** `jj commit` has no `-r` option and always acts on `@`, so it cannot describe a change you did not mean. It also leaves `@` empty and undescribed, so your next edit starts a new change instead of amending the one you just described. Use `jj describe` for what `jj commit` does not cover: a change that is not `@`, or one you are still working on. [making-changes.md](references/making-changes.md) has the cases.

When you do name a revision:

1. Resolve the revision to a change ID.
2. Confirm the change ID with `jj diff -r <id> --name-only`.
3. Act on that change ID.
4. Resolve any commit ID again after anything rewrites history. A change ID survives the rewrite; a commit ID names one version and goes stale.

**3. Do not alter unrelated changes.** They can belong to the user or to another agent. This includes describing a change you did not create and rebasing a change someone else is working on.

**4. Never repair Jujutsu state with Git.** `git reset`, `git checkout --` and force pushes make the Git view and the Jujutsu view disagree. Recovery is in [recovering.md](references/recovering.md).

**5. Exit 0 says the command ran, not that it did what you asked.** Jujutsu almost never fails for the mistakes that cost you something. It succeeds, reports what it actually did in one line of ordinary output, and leaves you to notice. The same shape recurs across every area of this skill:

- **It did nothing.** A revset that matches nothing: `jj log` and `jj diff` print nothing, `jj abandon` says `No revisions to abandon.`
- **It did less.** `jj commit -m "<message>" <path>` commits that path alone and leaves the rest in the new `@`. A file over the snapshot size limit stays untracked while every other file is recorded.
- **It did more.** `jj bookmark set <name>` creates the bookmark when the name is new — `Created`, not `Moved`. `jj workspace update-stale` removes files as it clears the stale state.
- **It did it elsewhere.** `jj edit` on a revision another workspace has checked out succeeds with no warning and leaves two workspaces on one change ID.

So read the line the command printed, and check that it names what you meant: the count, the verb, the ID. An exit code is not evidence. Where a reference states one of these cases, it states the exact output for this reason.

## Inspect before you change state

```sh
jj status
jj log -n 5
jj bookmark list
```

Increase the log range only when the task requires it.

**Read a diff with `--git`.** `ui.diff-formatter` defaults to `:color-words`, which marks the changed words inside a line and prints that line once. Colour is the only thing that separates the removed text from the added text, so a diff read as text loses which side each word belongs to. `--git` prints separate `-` and `+` lines. `jj diff`, `jj show`, `jj log`, `jj interdiff` and `jj evolog` all take it.

A repository can set the format once:

```sh
jj config set --repo ui.diff-formatter ':git'
```

That writes `~/.config/jj/repos/<hash>/config.toml`, outside the working copy. It is per clone, so pass `--git` rather than assume it.

**The project check.** Several references end a procedure with "Run the project check". That means the test or build command this repository uses — the one named in its contributor documentation, its agent instructions, or by the user. Skip the step when the repository names no such command.

## What to read, and when

| Read | Before you |
| --- | --- |
| [making-changes.md](references/making-changes.md) | edit files, commit, describe, split, or abandon |
| [rewriting-history.md](references/rewriting-history.md) | run `jj squash`, `jj split`, `jj rebase`, `jj absorb`, or `jj sign`, or rewrite history with an external Git tool such as `git filter-repo` |
| [bookmarks-and-remotes.md](references/bookmarks-and-remotes.md) | create, move, delete, fetch, or push a bookmark |
| [concurrent-agents.md](references/concurrent-agents.md) | create or repair a workspace, run `jj undo`, `jj op restore` or `jj op abandon`, rewrite a change another workspace has checked out, act on a divergent change, or when more than one agent shares the repository |
| [ids-and-templates.md](references/ids-and-templates.md) | read repository state at scale, or resolve an ambiguous ID |
| [conflicts.md](references/conflicts.md) | act on a conflict Jujutsu reports |
| [recovering.md](references/recovering.md) | act after a command produced a result you did not expect, or reported one you did not read, or when content appears to be missing |

[conflicts.md](references/conflicts.md) and [recovering.md](references/recovering.md) are the ones agents reach for late. Read them at the first sign, not after a second command has made the state harder to diagnose. The first sign is usually a line of output that did not match what you expected to do, under an exit code of 0 — rule 5.

## Report the result

Report these facts:

- Each commit or bookmark that you created or moved.
- Each conflict or recovery action that you performed.
- Each repository state that still requires user action.

Do not claim success from command exit status alone. A Jujutsu command can exit successfully and still leave a conflict in a commit. Confirm the final state with `jj status` and a focused `jj log`.
