# WF1 Produce (daily)

Idea → brief → script → gate G1 → voice-over. Ends with the owner producing the video.

| # | node | config |
|---|---|---|
| 1 | Trigger: schedule | every day 06:00 (`timezone` from PROFILE.md) |
| 2 | Agent: Planner | message: `Run your steps.` |
| 3 | Agent: Writer | message: `Run your steps for STATUS briefed.` Pass Planner's reply as context. |
| 4 | Approval: G1 | show Writer's reply. Approve → node 5. Deny → node 6. |
| 5 | Agent: Voice | message: `Write approved to STATUS for <ids>, then run your steps.` |
| 6 | Agent: Writer | message: `Owner denied <ids> at G1 with reason: <deny note>. Write rejected to STATUS and REJECTION.md (first line gate: G1, then the reason), then commit.` |

Notes:
- If the approval step can approve per item, use it per <id>; otherwise one card covers the whole run, so keep `pieces_per_day: 1` at first.
- Re-running a rejected idea: the owner sets its bank row back to `idea` (Planner picks it again and carries the old REJECTION.md reason into the new brief).
- Node names follow the OpenBot Workflows canvas as seen on openbot.run; match them to the labels in your installed version.
