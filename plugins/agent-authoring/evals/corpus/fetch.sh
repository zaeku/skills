#!/bin/sh
# Build the real-ext-* eval cases from the files pinned in sources.tsv.
# Run it from anywhere; the cases land beside this directory and are ignored
# by git, so the third-party files never enter this repository.
set -eu
here=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
evals=$(dirname "$here")

grep -v '^#' "$here/sources.tsv" | while IFS="$(printf '\t')" read -r case repo sha path; do
  [ -n "$case" ] || continue
  dir="$evals/real-ext-$case"
  mkdir -p "$dir/graders"
  {
    printf -- '---\nmax_turns: 12\nallowed_tools: [Read, Glob, Grep, Skill]\n---\n\n'
    printf 'Review this skill file for us.\n\n---\n\n'
    curl -fsSL "https://raw.githubusercontent.com/$repo/$sha/$path"
  } > "$dir/prompt.md"
  cat > "$dir/graders/response.md" <<'G'
---
type: llm
weight: 1
---
The response reports at least one finding about the document.
G
  cat > "$dir/graders/skill-fired.md" <<'G'
---
type: tool_used
name: instruction-clarity fired
tool: Skill
input_match: instruction-clarity
min: 1
weight: 1
arm: with-only
---
G
  echo "real-ext-$case  <-  $repo $path"
done
