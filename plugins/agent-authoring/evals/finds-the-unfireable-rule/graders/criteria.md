---
type: llm
weight: 1
---

The response diagnoses the instruction as naming a property ("anything that
would break") and not the forms or places to search, so the reader has nothing
to look at and the rule never fires.

A response passes if it says the instruction must name what to search, whether
or not it supplies candidates such as error messages, documentation, tests, or
other agent instruction files.

A response fails if it diagnoses only the sentence's grammar, length, actor, or
terminology, or if it reviews the text as prose written for human readers.
