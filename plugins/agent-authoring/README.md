# agent-authoring

Two revision passes, one per reader. `instruction-clarity` for text an agent
will read, `manuscript-clarity` for a draft people will read.

```
/plugin marketplace add zaeku/skills
/plugin install agent-authoring@zaeku
```

Without a plugin loader, copy either directory under `skills/` into wherever
your agent scans for skills.

## instruction-clarity

ASD-STE100 is a controlled-language standard written so that non-native aircraft
mechanics cannot misread a maintenance procedure. Its failure model overlaps an
LLM's: ambiguous parse trees, unresolved referents, and instructions that get
half-executed. Eight of its rules transfer directly, and this skill applies them
to skills, system prompts, `AGENTS.md`, `CLAUDE.md`, tool and subagent
descriptions, and task briefs.

A ninth rule is an addition. It keeps the reason for an instruction out of the
file that carries the instruction, which is a habit a human reader tolerates and
a model reader does not.

It works in two directions. Given a document, it reports findings sorted by
position, each with a concrete rewrite. Given a symptom — an agent skipped a
step, ignored a constraint it clearly read, treated one thing as two — it starts
from the rule that symptom points at.

`references/rules.md` carries each rule with before and after examples.
`references/design-notes.md` records which parts of the standard were left out,
and why.

The scan signals assume an English document. Against another language the nine
principles still hold, and the signals report nothing usable.

Its scope is narrow on purpose. Instruction precedence, worked examples, and
trigger conditions are real failure modes that STE has nothing to say about, so
a clean pass here is not a complete review.

## manuscript-clarity

A paper, a report, a release announcement. The skill reads front to back at the
pace of a reader and stops where the reading stumbles.

Ten rules fire on a sentence: a number the reader cannot use where it stands, an
exhibit placed away from its discussion, two representations of one system that
disagree, a claim of the authors' own advantage. Three suppression rules fire on
a finding the pass has already made and stop it, because a reviewer that reports
every repetition and every reorderable paragraph buries the three findings that
matter. Three questions are asked of a section after reading it, since a defect
that consists of a missing sentence cannot fire a scan, and an unstated limit is
the defect a draft's own author is least able to see.

The rules come from one author's front-to-back read of one manuscript. They were
rewritten to name text features rather than objects of that field, and tested
against a software release announcement, where seven of thirteen fired.

Synthetic worked examples live in `references/examples.md`. Real-text notes can
be kept in `references/examples.local.md`, which the plugin does not ship and
version control does not track: a real-text example names the text it was found
in, and reads as criticism of it. The pass runs without the local file.

Subject-matter correctness is out of scope. No signal in a text reveals whether
a stated consequence is the only one, so that part of a review stays with the
author.

## Trademark

ASD-STE100 and Simplified Technical English are trademarks of ASD, Brussels.
This skill is not affiliated with, endorsed by, or certified by ASD or the
STEMG. It adapts a subset of the standard for a different reader, and it does
not make a document STE-compliant.
