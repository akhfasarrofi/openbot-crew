# WF3 Analyze (weekly)

Metrics → one insight + new ideas. Closes the loop: Planner reads `insights.md` and the new bank rows on its next run.

| # | node | config |
|---|---|---|
| 1 | Trigger: schedule | every Monday 07:00 |
| 2 | Agent: Analyst | message: `Run your steps for the last 14 days.` |

No gate: the Analyst writes only `insights.md` and new `idea` rows, and both pass through G1/G2 before anything goes public.
