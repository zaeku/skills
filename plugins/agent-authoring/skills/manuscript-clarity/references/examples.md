# Synthetic Examples

Worked examples for the rules, suppression rules, and questions most prone to
ambiguity. Every scenario below is fictional.

## R1 — a firsthand claim with no record

**Draft:** "Section 3 cites the calibration logs for the flow meters and the
pressure valves. The backup pump always starts within two seconds of a line
drop."

**Why it fires:** Neighboring claims cite records, while the backup pump timing
is asserted firsthand with no record and no note marking it as unattested.

**Fix:** Cite the test log that measured startup time, or mark the figure as an
unverified estimate.

## R2 — a figure or setting the reader must jump to resolve

- *Internal or tool-specific unit:* "The greenhouse vent drifted by 4.2 ticks
  per hour." (Where one tick is defined three pages earlier as 0.5 degrees.)
  **Fix:** "about 2.1 degrees per hour (4.2 ticks per hour)."
- *Setting stated in place of its effect:* "The branch ran on quota tier 3
  during the holiday rush." (Where the sentence is about how many orders the
  branch could process, and tier 3 is defined in an appendix.)
  **Fix:** "capped at 400 orders per hour (quota tier 3)."
- *Interval or step:* "We ran a 15-minute moisture sweep."
  **Fix:** State whether 15 minutes is the total duration or the sampling
  interval ("a sweep sampled every 15 minutes").
- *Numbers that cannot be combined:* "In our rider survey, 62% used the mobile
  app, 48% checked station displays, and 19% read printed schedules."
  **Fix:** State that riders could select more than one option.

## R8 — plain fact without apologetic or defensive framing

**Draft:** "Unfortunately, because the warehouse scanner firmware kept freezing
on damaged labels, we had to resort to routing unreadable parcels to a manual
re-label lane."

**Why it fires:** Apologetic framing ("unfortunately", "had to resort to") turns
an engineering fact into a confession.

**Fix:** "The scanner firmware froze on damaged labels, so the line routed
unreadable parcels to a manual re-label lane."

## R9 — missing owner, baseline, or threshold

- *Missing baseline:* "Switching to the new sorting belt cut parcel delays by
  45%." (Compared to what — the prior belt, peak-season average, or a vendor
  target?)
  **Fix:** Name the baseline ("cut parcel delays by 45% relative to the prior
  belt over the same shift volume").
- *Missing owner or threshold:* "All four kiln zones held within tolerance
  throughout the firing cycle."
  **Fix:** State the tolerance value and whether every zone shares the same
  bound.

## R10 — orphan boundary sentence vs. transition sentence

- **Fires (orphan):** Ending a section on water-meter battery life with "The
  meter housing is painted blue to match city hydrants." That fact appears
  nowhere else in the section.
- **Does not fire (transition):** Ending the same section with "Next, Section 4
  traces how those battery replacements affect annual maintenance cost." That
  sentence bridges directly to the next section.

## R11 — exhibit caption repeating the exhibit or carrying extra detail

**Draft:** "Figure 2: Monthly transit ridership by line (blue = North, orange =
South; y-axis in thousands of rides). Data exported on Tuesday after the
steering call."

**Why it fires:** The legend and y-axis unit are already drawn on the chart, and
the export timing does not help read the figure.

**Fix:** "Figure 2: Monthly transit ridership by line, 2024–2025." (If an
in-chart callout helps a reader understand the figure on its own, S1 keeps it.)

## S2 — separating two sections that depend on each other

A reviewer proposes inserting a new "Hardware inventory" section between
"Sensor fault detection" and "Alert escalation". If alert escalation depends
directly on the fault classes just defined, S2 suppresses the insertion:
splitting two dependent sections costs more than the neatness it adds.

## S3 — competing orders without choosing

A report's discussion can run chronologically (install, calibrate, operate,
decommission) or lead with the strongest operational finding before tracing the
setup. S3 keeps the finding, names both orders and what each buys, and leaves
the choice to the writer.

## Q1, Q2, and Q3 — section-level questions

- **Q1 (missing loss in a comparison):** A section compares a new bus-routing
  schedule against the previous timetable across 14 routes, highlights 11
  improvements, and omits the 3 routes that slowed down. Flag the omitted cases.
- **Q2 (measured vs. claimed quantity):** Under "Commuter satisfaction", the
  section reports that app installs rose 3x. Installs are not satisfaction; flag
  the mismatch.
- **Q3 (unstated boundary):** A section concludes, "Pre-chilling storage bins
  cuts spoilage across regional depots," and states no condition where the
  practice stops holding. Flag the missing boundary for the writer — do not
  invent domain-specific temperature or humidity limits.
