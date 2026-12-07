---
name: manuscript-clarity
description: A revision pass for a long text that people will read — a paper, a report, a release announcement, a README. Use it whenever the user asks whether a draft reads cleanly or reads well, asks what a reader will stumble over, or asks you to review, tighten or revise such a draft, including a section they have just rewritten. It finds numbers a reader cannot use where they stand, exhibits placed away from their discussion, claims of the authors' own advantage, and limits the draft never states. For instructions a model will read, use instruction-clarity instead.
---

# Manuscript Clarity

This skill reads a draft the way its author reads it: front to back, at the pace
of a reader, stopping where the reading stumbles.

It holds three kinds of check.

- **Rules** fire on a sentence.
- **Suppression rules** fire on a finding you have already made, and drop it or
  stop you from choosing one order.
- **Questions** you ask of a section after you read it. A defect that consists
  of a missing sentence fires no scan, so nothing else catches one.

Two words carry fixed roles below. The **writer** is the person you report to.
The **author** is whoever wrote the text, who may be someone else.

## Procedure

Report findings only. Do not rewrite the draft until the writer asks; a rewrite
hides which defects you found and takes the verdict away from the writer.

The pass goes over the text twice. The reading finds what a reader meets. The
scanning finds what a reader does not notice and pays for anyway. Neither one
replaces the other.

### Reading

1. Read front to back, once, slowly. Reading finds what no scan reaches, such as
   an explanation that gives a detail before the reader has what it depends on.
2. Stop where the reading stumbles. Name that point, not the section holding it.
   Note any wording defect from `Sentences and wording` that you meet here.
3. Ask the questions at the end of each section.

### Scanning

4. Take the rules in order, R1 through R11. Apply each one to the whole text,
   one rule at a time. A rule you skipped has not reported that it found
   nothing.

### Filtering

5. Check every candidate finding against the suppression rules, S1 through S3.
   Drop any finding that S1 or S2 suppresses. Where S3 fires, keep the finding
   as a pair of competing orders without choosing one.

### Reporting

6. Order the findings by what they cost the reader. Report them in that order.
   A section with no defect gets none.
7. Where two findings cost the same, put the one a rule found first.
8. Mark where the ones worth acting on now end. A flat list of twenty leaves
   the writer no way to tell which three matter.
9. Hold an opinion, except where S3 applies. Give the arguments on both sides.
   The verdict is the writer's.
10. Stop there and wait for the writer.

## Rules

| # | Rule | Scan for |
|---|---|---|
| R1 | A factual claim enters the text only after a source or record attests it | A factual claim presented from firsthand knowledge that cites no source or evidence and does not mark itself as unverified, especially where neighboring claims cite sources |
| R2 | A figure or reference is usable where it stands | A figure, term or setting the reader cannot interpret without jumping elsewhere in the text or outside it. The signals follow this table |
| R3 | An exhibit sits where it is discussed, and a passage naming what an exhibit shows points at the part that shows it | An exhibit referenced in one section and placed in another; a description of something an exhibit carries, with no pointer to the part |
| R4 | Two views of the same subject agree on what they include | An item present in one view (list, table, diagram or summary) and absent from another of the same scope; a comparison set that changes between sections with no statement that it changed |
| R5 | Space is proportional to the work a thing does in the argument | A thing holding a large share of an exhibit or a paragraph and carrying little in the surrounding text; a thing the text asserts matters and then shows once or not at all |
| R6 | A sequence of references runs in one direction | Two adjacent references whose order reverses the sequence the list is built on, chronology included |
| R7 | A claim of the authors' own ease, speed or advantage is tested for what it implies about a reader who tries to apply or repeat it | A sentence asserting that the work was quick, cheap or simple |
| R8 | A failure, a limit or a workaround is stated as a plain fact without apologetic or defensive framing | A sentence describing something that did not work, or a route taken around something that blocked it |
| R9 | A rule, target or relative figure names what it applies to and what it is measured against | A rule, target or figure the reader can only read against something the sentence withholds: a limit, threshold, target, adjustment or relative figure (multiple, percentage or unquantified comparison) with no stated subject, baseline or bound, or with one subject named where the sentence covers several. A figure the reader can resolve inside the exhibit that holds it is not withheld, and a condition the text states once for a run of exhibits covers that run. Another form that withholds the same is the same defect |
| R10 | A sentence belongs to the unit holding it, and a boundary sentence to the unit it opens or closes | A sentence whose topic appears nowhere else in its paragraph, section or exhibit, most often the first or last of one, excluding transition sentences that bridge directly to an adjacent unit |
| R11 | An exhibit caption carries what reading the exhibit needs, and no more | A caption that repeats what is already drawn in the exhibit, or carries detail the reader does not need to read the exhibit |

R2 fires on any of these signals, and on another of its own kind.

- A figure that needs a definition, baseline or conversion from elsewhere.
- A figure in an internal or tool-specific unit or scale with no plain
  equivalent.
- An input or setting stated where the sentence is about its effect, or a
  setting in a caption that only makes sense after reading the body text.
- One number where the reader cannot tell whether it bounds an interval or
  divides it.
- A rate with no denominator.
- Numbers the reader cannot combine where they stand, such as percentages
  summing past 100 with no statement that categories overlap.

`references/examples.md` carries synthetic worked examples for the rules most
prone to ambiguity. Where `references/examples.local.md` also exists, it carries
local real-text examples. Read either file once a scan has fired and the fix is
not obvious.

## Suppression rules

These fire on a finding you have already made. S1 and S2 stop the finding from
reaching the writer. S3 keeps the finding and stops you from choosing one order.

| # | Rule | Fires when |
|---|---|---|
| S1 | Repetition is not itself a defect. The test is whether the repeat helps understanding where it stands | You are about to remove something because it already appears elsewhere |
| S2 | A restructure that separates two sections that depend on each other costs more than the disorder it removes | You are about to propose moving or inserting a section |
| S3 | Several orders compete and none is superior. Name the competing orders and their strengths, and do not choose | You would reorder content on grounds of flow, strength of claim, or sequence |

An order that competes with another is usually chronology against flow of
thought, or flow of thought against position of the strongest claim.

## Questions

Ask these of a section after you read it.

| # | Question |
|---|---|
| Q1 | Where this section reports a comparison, does it name a case the authors lost? |
| Q2 | Where a claim rests on a number, is the quantity the sentence is about the quantity that was measured? |
| Q3 | Where this section makes a general claim or recommends a practice, does it name any boundary where the claim stops holding? |
| Q4 | Does each paragraph of this section build on what the one before it established, rather than returning to a topic an earlier paragraph left open? |
| Q5 | Does every paragraph of this section stay inside the scope the text states for the section? |

When Q3 answers no, report the missing boundary to the writer. Do not guess
domain-specific limits.

A defect Q4 or Q5 finds costs the reader more than any single sentence does.
Weigh it that way in step 6.

## Sentences and wording

Four defects of wording belong to `instruction-clarity`. Cite the rule there.

| Defect | Rule there |
|---|---|
| A sentence that cannot be read in one breath, including one broken by a long appositive | 8, long sentences are a smell |
| Two terms for one concept (where a second term or alias is needed later, introduce it at first mention) | 1, one term per concept |
| Compression that hides who acts or what a phrase refers to | 5, name the actor |
| Compression that removes the cues that fix structure | 7, no telegraphic compression |

## Outside the pass

Subject-matter correctness is outside this pass. Whether a stated consequence is
the only consequence of a described setup needs the subject knowledge the author
holds, and no signal in the text reveals it. Say so rather than guessing.
