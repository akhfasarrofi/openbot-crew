# WF2 Publish (daily)

Final video → captions → gate G2 → schedule with the posting tool. Video intake happens outside the workflow: the owner sends `final.mp4` or a link to Publisher in Telegram chat (INTAKE moves it to Drive), or drops it straight into the Drive folder `produksi/<id>/` (FIND picks it up).

| # | node | config |
|---|---|---|
| 1 | Trigger: schedule | every day 15:00 |
| 2 | Agent: Publisher | message: `Run CONFIRM, then FIND.` |
| 2b | Agent: Analyst | message: `Run STUCK.` (notifies the owner only when a piece is stuck) |
| 3 | Condition | node 2's Publisher reply lists no `captioned` <id> → end run. |
| 4 | Approval: G2 | show Publisher's captions and planned times. Approve → node 5. Deny → node 6. |
| 5 | Agent: Publisher | message: `G2 approved for <ids>. Run SCHEDULE.` |
| 6 | Agent: Publisher | message: `Owner denied <ids> at G2 with reason: <deny note>. Write rejected to STATUS and REJECTION.md (first line gate: G2, then the reason), then commit.` |

Notes:
- 15:00 leaves time to approve before a 19:00 slot. Approvals after a slot passed get the next slot (FIND computes it).
- If the canvas has no condition node, let node 4 run with an empty card and Deny it.
