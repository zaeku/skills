# Verification record

Not part of the skill. `SKILL.md` does not link this file, and no reference does. It is the
worklist for whoever maintains the skill next.

The skill is stamped at **jj 0.47.1**. Every claim in it was reproduced in a throwaway repository
under jj's default config, except the one item under "Still open" below. Each pass re-measured
only what its release could move; the rest carries its own 0.46.0, 0.45.1 or 0.44.0 stamp in the
line that states it. How each claim came to be worded the way it is lives in the commit log;
`git log v0.2.0..v0.3.0` is the audit trail for the 0.45.1 pass.

## Measured for 0.47.1

Six claims were re-run against 0.47.1, in throwaway repositories, after the 0.47.0 and 0.47.1
release notes named workspace attribution and stale-workspace removal. Two of them had to change:

- **`jj abandon -r` against another workspace's `@` no longer takes it stale.** The workspace
  keeps working, takes a new working-copy commit on the same parent, and the file that no `jj`
  command there had seen stays on disk and reaches the next snapshot. Reproduced three times, in
  three repositories, with no `jj` command ever run in the other workspace before the abandon. It
  was in the loss class on 0.45.1, so it left the table in `concurrent-agents.md`. `jj rebase -r`
  was re-run in the same shape and still takes the workspace stale, exit 1, files on disk.
- **`jj workspace remove` removes a stale workspace, and rescues its files.** It prints
  `Snapshot commit created for workspace 'ws1': <commit id>` before it deletes the directory. The
  commit is described ``SNAPSHOT OF REMOVED WORKSPACE `ws1` `` and held `loss.txt`, a file written
  into the stale workspace that no `jj` command there had ever seen; `jj file show -r <commit>
  loss.txt` read it back. That is a second route out of the stale state, and the stale-workspace
  procedure now carries both.
- **The cross-workspace `jj undo` refusal narrowed.** An operation `jj workspace add` creates is
  now attributed to the workspace that ran the command, so `jj undo` there exits 0 where 0.46.0
  refused — and the new workspace goes stale as a result. An operation genuinely performed in
  another workspace still refuses, with the same message and exit 1.
- **`git.colocate` still defaults to `true`**, and `jj git init` still writes `.git`.
- **A `git.push` list still reaches every remote in one command**, one block of output each.
- **`--allow-new` is still gone**: `error: unexpected argument '--allow-new' found`.
- **`jj abandon` of your own working-copy commit still takes its files.** Re-run because the
  sibling claim about another workspace's `@` had just been overturned, and this one did not
  move: `Added 0 files, modified 0 files, removed 2 files`, the files gone from disk, the content
  still readable through the commit ID. The wording in `making-changes.md` said it prints *only*
  that line, which was never true; it is one line among the command's ordinary output.
- **What the signing measurements cost the skill is a sentence in `SKILL.md`.** A key store that
  asks the person a question stops a `jj` command that an agent is running, with no output and no
  timeout, and the agent cannot see the dialog. That is rule 1's business, not only
  `recovering.md`'s, so rule 1 now says it and points at `--ignore-working-copy`.
- **`revsets.git-sign-on-push`, the 0.47.1 replacement for `git.sign-on-push`.** Measured with
  `~signed() & mine()`, the revset the deprecated boolean migrates to, and
  `signing.behavior = "keep"`. One `jj git push` signed the two commits under the bookmark,
  rebased the working-copy commit onto the rewritten parent, left `@` **unsigned**, and exited 0;
  the bare remote held both signatures. A second push signed only the new commit. So the
  sign-then-unsign-`@` dance has no reason to exist on 0.47.1, and this repository's `AGENTS.md`
  dropped it. `rewriting-history.md` carries the finding.
- **`signing.behavior = "keep"` re-signs an already-signed `@`.** Measured by signing `@` with a
  working signer, then running `jj status` under `keep` with a signer that fails: exit 255. With
  `@` unsigned, the same command exits 0. That is the whole reason not to leave `@` signed, and
  it had been asserted in this repository's `AGENTS.md` without a measurement behind it.

Two traps this pass hit while using jj rather than while testing it, now in the skill because an
agent will hit them the same way. They also bought the skill a fifth rule — see below:
- A bare `description(base)` is an exact match and finds nothing where `description(substring:base)`
  finds the commit. `jj log` and `jj diff` then print nothing and exit 0, and `jj abandon` reports
  `No revisions to abandon.` and exits 0. Rule 2 of `SKILL.md` covers a name that resolves to the
  wrong commit; it now covers a name that resolves to none.
- `jj bookmark set <name>` **creates** the bookmark when the name does not exist, exit 0,
  distinguished from a move only by `Created` instead of `Moved` in its output. This pass invented
  a `main` in a local-only repository that had never had a bookmark, and `jj bookmark delete`
  undid it. `bookmarks-and-remotes.md` has the case.

## Why the skill grew a fifth rule

Not a measurement. This pass was the first time the skill's own maintainer used jj heavily for a
whole session, and two of the traps that cost time were already documented — `--allow-backwards`
is one line of `bookmarks-and-remotes.md`, and it was walked past anyway. The reason is worth
recording, because it is a property of the skill and not of the reader.

Thirteen places across `SKILL.md` and six references describe the same failure: the command
exits 0 and reports, in ordinary output, that it did something other than what was asked. Each
was filed under its own topic — snapshotting, committing, bookmarks, workspaces — so an agent
meets the pattern once per topic, as a detail of that topic, and never as a pattern. Nothing
primed it for the twelve instances it had not read.

Rule 5 names the shape (did nothing / did less / did more / did it elsewhere) with one example
each, and says to read the printed line rather than the exit code. The per-topic statements stay
where they are: they carry the exact output, which is what a reader needs once the rule has told
them to look. The routing line for `recovering.md` changed with it — "a result you did not
expect" never fires when the result is a quiet success, so it now also fires on a result you did
not read.

Whether this works is not something this pass can measure. The test is whether the next session
walks past a documented trap.

The rest of the release is outside what the skill defends. The `Timestamp.format()` break, the
remote-tracking-ref break for non-colocated repositories and the colocated staging-area fixes all
land on surface this skill does not use or document.


## The long-open items, measured on 0.47.1

Four items had been open since the 0.44.0 audit, three of them from the first one. All four were
run on 0.47.1, and all four are closed.

- **Signing against a failing backend.** A signer that exits 1 with a locked-store message, and a
  `program` path that does not exist, both fail every command that snapshots:
  `Internal error: Unexpected error from backend`, exit 255, with the signer's own message at the
  end of the chain. `--ignore-working-copy` carried `jj status`, `jj log`, `jj op log`, `jj diff`
  and `jj file show` through it, exit 0 each. `jj git init` with such a signer configured fails
  outright — `Internal error: Failed to check out the initial commit`, exit 255 — and leaves no
  repository behind. Of the four `signing.behavior` values, `keep` and `drop` clear the failure
  and `own` and `force` do not. This settles the 0.44.0/0.45.1 disagreement in favour of the
  emulated signer for every failure mode that *exits*. A real locked 1Password store is still
  unreproduced, and `recovering.md` still says so: it may block rather than exit, which is a
  different thing.
- **The `git filter-repo` recovery.** Re-run end to end with `git filter-repo` 2.47.0, whose
  version string is the same a40bce5 as the 0.44.0 run, so only jj moved. The five steps produced
  a working repository with the file gone from every blob in the store, read back one by one. The
  premise was measured too, which it had never been: running the tool *without* removing `.jj`
  leaves `jj status` failing with `Internal error: Failed to check out a commit` and
  `Object <id> of type commit not found`, and `--ignore-working-copy` and
  `jj workspace update-stale` fail on the same object. `filter-branch` and BFG are still named by
  inference from the shared repack, not by measurement.
- **Git hooks other than `pre-push`.** Ten client-side hooks were installed in a colocated
  repository — `pre-commit`, `prepare-commit-msg`, `commit-msg`, `post-commit`, `post-checkout`,
  `post-merge`, `pre-push`, `post-rewrite`, `reference-transaction`, `post-index-change` — and
  `jj commit`, `jj new`, `jj describe`, `jj edit`, a snapshot and `jj git push` were run against
  them. Not one fired. The same `git push` fired `reference-transaction` and `pre-push`. The
  finding that replaces the narrow `pre-push` claim is the server side: `pre-receive`, `update`
  and `post-receive` all fire on the remote for `jj git push`, and an `update` hook that exits 1
  stops it, with the hook's stderr relayed as `remote:` lines and `(reason: hook declined)`.
  So Jujutsu bypasses the client's hooks and nothing else.
- **A key store that blocks instead of failing — measured, and the cause is the dialog.** The
  maintainer locked a real 1Password 8.12.44 store on 2026-11-15 and the matrix was run against it
  on jj 0.47.1 with `op-ssh-sign` as the backend. Two runs, and the second corrected the first.
  In the first, dialogs were answered by hand; the denials came back as `1Password: agent returned
  an error`, exit 255, which is what the 0.44.0 note recorded. In the second, 1Password raised its
  dialog and the maintainer deliberately left it unanswered: three `jj status` runs and a
  hand-run `op-ssh-sign` each sat for the full 30-second timeout with no output. So the blocking
  is not a locked store waiting in silence, it is a `jj` command waiting on a question somebody
  has to answer, and the skill says that rather than guessing at the store's state. What the two
  runs do not separate is a locked store from an unlocked one that asks to approve each signature:
  both put up a dialog, and the terminal looks the same. The skill does not need them separated,
  because the instruction is the same — go and look at the window.
  `--ignore-working-copy` returned in under a second, exit 0, in every state, which overturns the
  0.44.0 observation that the flag got nowhere against a locked store. `signing.behavior`
  `"keep"` and `"drop"` returned at once while the dialog was up; the `"keep"` hang in the first
  run was behind a dialog nobody had answered yet. `ssh-add -l` lists the keys either way, so it
  is not a lock probe.

## Measured for 0.46.0

Four changes in the release notes touch what this skill defends. Each was run in a throwaway
repository, not read from the notes:

- **Cross-workspace `jj undo`.** The refusal is in `--help`; what is not is the cost of the
  override. `jj undo --allow-cross-workspace` of an operation performed in another workspace puts
  that workspace in the stale state, and clearing it removes its unsnapshotted files. Reproduced
  twice. So `jj undo` joins `jj rebase -r` and `jj abandon -r` in the loss class, for that case
  alone: undoing an operation performed in your own workspace left the other workspace untouched.
- **`jj workspace add` in a colocated repository makes the Git worktree itself.** A `.git` in a
  directory no longer tells a workspace from a hand-made worktree; a `.jj` does. The 0.45.1 claim
  about a `jj` command inside a hand-made worktree holds on 0.46.0, and gained one detail: a file
  written there is in neither tree. Beside the repository rather than inside it, the same command
  answers `There is no jj repo in "."`.
- **`git.push` with a list of remotes.** One `jj git push -b <name>` pushed the bookmark to both
  remotes, one output block each. Unset, it pushed to `origin`.
- **`jj workspace remove`.** It snapshotted a file no `jj` command had seen into a commit, then
  deleted the directory. The `--help` claim holds.

Not re-measured, and not changed: `jj split` now opens one editor session for every split commit's
description, which costs nothing this skill protects.

## Still open

- **Whether `protected branch hook declined` is specific to the signature rule.** The cause of the
  0.44.0 rejection is settled: it was an unsigned push. `zaeku/skills` main carries
  `required_signatures` and `enforce_admins`, no rulesets, and no other rule that can decline a
  push over its content — read from the API on 2026-09-08 — and four signed commits went through
  that same rule the same day. What is untested is whether another rule, such as a required check
  or a required review, declines with the same string. This repository cannot answer that, because
  no other rule is enabled on it.

Untried rather than open, and lower value: `jj --at-op <old> new` (files survived, no divergence
appeared, and the behavior is documented nowhere), a genuinely concurrent second `jj` process,
sparse checkouts, and network filesystems.

## Do not reintroduce these

- That an operation-log rewrite removes another workspace's files by itself. `jj op restore` to a
  later operation, and `jj undo` of an operation performed in your own workspace, left them on disk
  under both values of `snapshot.auto-update-stale`. It is rewriting a workspace's own `@` that
  costs it files, by way of the stale state — which `jj undo --allow-cross-workspace` does do, on
  0.46.0.
- That the removal happens without `jj workspace update-stale`. That command is the removal,
  whether a person runs it or `snapshot.auto-update-stale = true` runs it for them.
- That the operation log never holds a copy of a removed unsnapshotted file. Jujutsu snapshots
  before it resets, and after `jj rebase -r` the content was readable by commit ID, sometimes only
  through `jj --at-op`. The converse is not safe either: after a cross-workspace `jj undo` on
  0.46.0, one removed file was in no commit the log held.
- That a large-file refusal blocks the whole snapshot. It is per file.
- That a per-command table of workspace outcomes stands on its own. Two audits built one and both
  got it wrong, because the deciding variable was a config value neither recorded.

## Judgment calls, deliberately settled

- The workspace section names one mechanism first — the stale working copy, cleared by
  `jj workspace update-stale` — and only then lists what each command does. The list is
  defensible now because the mechanism explains every row. It was not before.
- The snapshot-first precaution still covers `jj undo` and `jj op restore`, which measured as
  harmless. Cost is one `jj util snapshot` per workspace, against a class of operation whose
  behavior has been misread twice.
- `jj op integrate` is in the skill now, as the recovery for the sibling-operation error that
  `jj op abandon` leaves in another workspace. Both earlier passes left it out for want of a
  measured trigger.
- The skill states jj's built-in defaults and tells the reader to check the value in force. It
  carries no second set of numbers for what any particular machine configures.
- Not covered, judged low frequency for this audience: sparse checkouts, `jj fix`,
  `jj simplify-parents`, and colocated-repo Git index interactions beyond the `git fsck` note in
  `recovering.md`.

## Where the measurements live

- `git log v0.2.0..v0.3.0` — everything the 0.44.0 to 0.45.1 pass changed, and why.
- Commit `Attribute the workspace file loss to the setting that decides it` — the
  `snapshot.auto-update-stale` finding, the two puzzles it closed, and the corrections that
  followed.
- Commit `Re-run the remaining 0.44.0 claims and stamp the skill at 0.45.1` — the claims
  re-measured unchanged on 0.45.1, listed one by one.
