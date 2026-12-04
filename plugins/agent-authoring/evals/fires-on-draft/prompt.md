---
max_turns: 12
allowed_tools: [Read, Glob, Grep, Skill]
---

Tighten this section of our report before I send it to the steering group.

---

## Throughput after the migration

We moved the ingest pipeline to the new scheduler over a single afternoon, so
any team running a comparable stack can expect the same transition cost.

Across the twelve services we measured, the new scheduler was faster on ten of
them. Queue depth under load settled at 1.3 kq, down from 4.8 kq before the
move, and the p99 settled within tolerance.

The dashboard in Figure 3 shows the queue depth for the three busiest services.
Figure 3 is discussed in the appendix, where the per-service breakdown lives.

Operators should note that the retry budget is shared across the pool.
