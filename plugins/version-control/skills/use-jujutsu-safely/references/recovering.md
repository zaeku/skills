# Recover from an incorrect operation

Read when a command produced a result you did not expect, or when content appears to be missing. Read it at the first sign — each additional command makes diagnosis harder.

Stop history edits first.

## Collect evidence

```sh
jj status
jj op log -n 20
jj log -n 10
jj evolog -p -r <change-id>
```

If you are not certain which operation or revision is the correct recovery target, stop and ask the user. Do not run `jj undo` or `jj op restore` to find out.

## Apply these cases

- Only one change needs inspection: Use `jj evolog`.
- One file needs content from an earlier version: Use `jj restore --from <revision>` with an explicit path.
- The latest operation must be reversed: Inspect the latest operation before you use `jj undo`. If any other workspace exists, run `jj util snapshot` in each one first. `jj undo` is an operation-log rewrite. When it refuses with `Refusing to undo operation <id> because it was performed in workspace <name>`, the operation belongs to another agent: stop and ask. `--allow-cross-workspace` makes that workspace stale and costs it files. From jj 0.47.0 the refusal is narrower: an operation `jj workspace add` created belongs to the workspace that ran the command, so `jj undo` there goes through and takes the new workspace stale instead.
- The repository must return to an earlier operation: Identify the exact operation before you use `jj op restore`. If any other workspace exists, run `jj util snapshot` in each one first. This is the one case where you snapshot a workspace you do not own — see [concurrent-agents.md](concurrent-agents.md).
- A commit is no longer visible in `jj log`: Reference it by ID. `jj file show -r <commit-id> <path>` and `jj diff -r <commit-id>` read an abandoned commit, and `jj workspace add <destination> -r <commit-id>` checks one out whole.
- Every command hangs, including commands that only read: look at the key store's own window and answer what it is asking. Signing is not limited to the commits you make: every command snapshots the working copy, a snapshot writes a commit, and a configured backend signs it. The signing backend puts a dialog in front of the person at the keyboard — unlock the store, approve this signature — and until somebody answers it, the signer does not return and the `jj` command waits with it, printing nothing. There is no timeout and no hint on the terminal. Measured on jj 0.47.1 with 1Password: with its dialog left unanswered, three `jj status` runs and a hand-run `op-ssh-sign` each sat until a 30-second kill, with no output at all. An agent with no human in front of it — a hook, a cron job, a remote session — hangs there for good.
- **A refused dialog looks different from an unanswered one.** Deny it and the command exits at once: `Internal error: Unexpected error from backend`, exit 255, ending in `SSH sign failed with exit status: 1: 1Password: agent returned an error`. A hang means nobody has answered yet; that error means somebody said no.
- **`--ignore-working-copy` is the escape in both cases.** It skips the snapshot, so nothing calls the signer: `jj status`, `jj log`, `jj op log`, `jj diff` and `jj file show` each returned in under a second, exit 0, while a `jj status` beside them was still waiting on the dialog. Anything that writes a commit keeps waiting. `signing.behavior = "keep"` and `"drop"` also returned at once, where `"own"` and `"force"` wait. Neither route is a repair, because nothing was damaged.
- A workspace fails with `Internal error: The repo was loaded at operation <a>, which seems to be a sibling of the working copy's operation <b>`: Run `jj op integrate <b>` in that workspace. Its files are untouched, and the command reconciles the two operations. Measured on jj 0.45.1 after `jj op abandon` elsewhere.
- The content was in the working copy at a known moment: Read the repository as of that operation. `jj --at-op <op-id> log -r @` gives the commit that held it, and `jj --at-op <op-id> file show -r <commit> <path>` reads the file.

## Content is rarely lost

Jujutsu snapshots the working copy at the start of most commands, so snapshotted content survives a rewrite, an `abandon`, and a stale workspace. `jj log` hiding a commit does not remove it from the store; the ID still reads.

**Search `jj op log` before you report anything as lost.** Treat a report that a file was never snapshotted as a claim to verify, not a fact to act on. The usual next step after such a report is an `abandon`, and that is how content becomes genuinely hard to find.

The one real exposure is an unsnapshotted file: a file another process wrote into a workspace where no `jj` command has run since.

**Rewriting another workspace's change removes those files from its disk.** `jj rebase -r` makes that workspace stale, and the `jj workspace update-stale` that clears the stale state removes its files, snapshotted ones included. The content survives; the disk state does not. Read the content back by commit ID, or through `jj --at-op` when the plain ID no longer resolves. A prior snapshot guarantees the content, never the disk state.

So run `jj util snapshot` in each other workspace before you rewrite anything it has checked out. A stale workspace refuses `jj util snapshot`, so afterwards its files come out by `cp`, or by the `jj workspace remove` that snapshots them into a commit and deletes the directory. [concurrent-agents.md](concurrent-agents.md) has the operation list, the measurements, and why `jj status` is not a substitute.

## Recovering is not always the cheapest answer

Ask what the missing content is before you reconstruct it. Generated output — a build artifact, a container dump, a sweep's log — is usually cheaper to regenerate by re-running the command that made it than to recover from the operation log. Recovery is for work that cannot be reproduced.

## Never repair with Git

Do not use `git reset`, `git checkout --`, or force push to recover Jujutsu state. These commands can make the Git view and the Jujutsu view disagree.

Reading a colocated repository with Git is safe, and an external `git add` no longer corrupts the tree: jj 0.45.0 fixed the stale cache-tree that produced `git fsck: duplicateEntries`, verified on 0.45.1. The fix does not repair a repository that the bug already corrupted, so run `git fsck` before you trust a colocated repository that predates 0.45.0.
