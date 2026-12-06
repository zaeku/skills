# Agent Guidelines

Guidelines for an agent working on this repository. It holds rules, verified
facts, and the boundaries this project defends. It is not the product
description — read `README.md` for that, and read it first if you have not.

Invoke the `use-jujutsu-safely` skill before an unfamiliar command. If your
harness does not carry that skill, read the
[copy in this marketplace](https://github.com/zaeku/skills/tree/main/plugins/version-control/skills/use-jujutsu-safely)
or run `jj help <command>`. The rules that cost something here:

- **Record finished work with `jj commit -m`, not `jj describe`.** `jj commit`
  describes `@` and opens a new empty change, so your next edit lands somewhere
  new. `jj describe` leaves `@` described, and the next edit amends the change
  you just described. Use `jj describe -r <id>` to correct a description, or to
  describe a change that is not `@`.
- **Pass `-r` to `jj new` every time.** `@` is per workspace, and the default
  parent is wrong as soon as a second workspace exists.
- **`jj describe` on a change that already has a description replaces it
  silently.** Read `jj log` first. Resolve a revset to a commit id before you
  pass it to `-r`.
- **Run `jj util snapshot` when a session in a workspace ends.** It records the
  working copy and does nothing else; `jj status` also snapshots, but as a side
  effect of a command that may reset the working copy in the same breath.
  Snapshot before anything rewrites what that workspace has checked out. Once
  its working copy is stale, `jj util snapshot` refuses as well, and the `jj
  workspace update-stale` that clears the stale state is what removes its
  files.
- Do not discard existing changes. The user loses work that no commit holds.
  Existing changes belong to the user unless a task identifies them as agent
  changes.
- **Let the push sign.** GitHub rejects an unsigned push to `main`. Set
  `revsets.git-sign-on-push` once per clone, then push and do nothing else:

  ```sh
  jj config set --repo revsets.git-sign-on-push '~signed() & mine()'
  ```

  The default is `none()`, and the setting lives under `~/.config/jj/repos/`,
  not in the repository, so a fresh clone starts without it. Read it with
  `jj config list --include-defaults revsets.git-sign-on-push`. With it set,
  `jj git push` signs what it is about to send, in a separate operation before
  the push, and sends it.

  `@` stays unsigned, which is what matters. `signing.behavior = "keep"`
  preserves a signature through a rewrite, every jj command rewrites `@`, and a
  signed `@` asks 1Password on every `jj status` — so never sign `@` yourself.
  The push rebases `@` onto the commits it signed and leaves it unsigned.

  The old procedure was `jj sign`, then `jj unsign -r @`, then push. Use it only
  where `revsets.git-sign-on-push` is unset, and unsign `@` before you push.

## Release a plugin

A release moves the `main` bookmark and pushes it. Do not raise `version` in
local commits ahead of `main`.

Before you move `main` to release a change to `plugins/<name>/`, compare
`version` in `plugins/<name>/.claude-plugin/plugin.json` against `main`:

- `version` matches `main`: Raise `version` in its own commit. Move `main` onto
  that commit. Push `main`. A marketplace client compares `version` against
  `main` and offers no update while the two match.
- `version` is already higher than `main`: Do not raise it again.

Use the patch number for a correction that adds no coverage. Use the minor
number for a rule or a section that is new.

A plugin description can name a verified tool version, as in `Verified against
jj 0.45.1`. That names the version the whole plugin was run on. Raise it after
you re-run the whole plugin on a new version.

## Language

Write documentation, project artifacts, code comments, and change descriptions
in English. Reply to the user in the language of their prompt.
