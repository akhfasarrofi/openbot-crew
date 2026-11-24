# Content bank

Planner picks the top row with status `idea` (highest priority first, then oldest, then table order). Analyst and Planner append rows. Owner may add or reorder rows anytime.

- `type`: `evergreen` = can be produced anytime. `news` = slot with a `[placeholder]`; picked only when a matching event from the last 72 h is found, and published within 24–72 h.
- `script`: ready script in the data repo (`scripts/<file>.md#<heading>`), or `-` when Writer writes from the brief.
- Status values: `idea`, `in-progress`, `done`, `dropped`.

| id | idea | series | type | priority | source | script | status | added |
|---|---|---|---|---|---|---|---|---|
| <slug> | <idea you already scripted> | <series> | evergreen | 1 | owner | scripts/<file>.md#<heading> | idea | <YYYY-MM-DD> |
| <slug> | <one-line idea> | <series> | evergreen | 2 | owner | - | idea | <YYYY-MM-DD> |
| <slug> | <[event] happened: what it means for your audience> | <series> | news | 2 | owner | - | idea | <YYYY-MM-DD> |
