---
max_turns: 12
allowed_tools: [Read, Glob, Grep, Skill]
---

Our agent keeps skipping the last step of this procedure in AGENTS.md. Have a
look and tell me why.

---

## Releasing

1. Run the test suite and confirm it is green.
2. Raise the version in the manifest, making sure the number matches the one in
   the changelog heading, and then tag the commit and push the tag.
