# Demo guide: two sprints in ten minutes

For the instructor. The student-facing version, with copy buttons for the prompts, is the Demo page of the site.

## Purpose

Students watch a reasonable plan change after one look at working software. The class is the customer, Claude Code is the development team, and you are the product manager.

## The trap in the data

`docs/demo/start/data.js` holds 40 evaluation results for a Registration Advisor agent.

| Category | Passed | Rate | Failures |
|----------|--------|------|----------|
| Deadlines | 4 of 10 | 40% | 6, all high harm (confident wrong dates) |
| Prerequisites | 11 of 12 | 92% | 1, medium |
| Policies | 10 of 10 | 100% | none |
| Out of scope | 7 of 8 | 88% | 1, low |
| **Overall** | **32 of 40** | **80%** | 8 |

The overall figure looks acceptable. The breakdown shows the agent should not ship. The backlog (`BACKLOG.md`) ranks the breakdown sixth and seventh, behind PDF export, dark mode, a trend chart and a login screen.

## Setup (once, 5 minutes)

1. `git clone https://github.com/acatlin/pm_agile.git`
2. Copy `pm_agile/docs/demo/start` to a scratch folder named `shipcheck`.
3. Open `shipcheck/index.html` in a browser by double-clicking it. It shows "Nothing built yet."
4. In a terminal: `cd shipcheck`, then `claude`.
5. Put `BACKLOG.md` on screen.
6. Rehearse once. Reset by copying the folder again.

## Run of show

| Clock | Step | Do | Say |
|-------|------|----|-----|
| 0:00 | Frame | Show the empty page and the backlog. | "Seven features in priority order, written before anyone saw anything. You are my customer. We build only the top one, then talk." |
| 1:00 | Sprint 1 | Paste prompt 1. Collect predictions of the pass rate. Refresh. | "Sprint goal: tell the product manager how the agent did overall." |
| 4:00 | Review | Show 80%. | "Who would release this to every student tomorrow?" Wait for "which ones failed?" |
| 6:00 | Reprioritize | Move stories 6 and 7 to the top of `BACKLOG.md` on screen. | "Your question was story 6. PDF export and dark mode were above it." |
| 7:00 | Sprint 2 | Paste prompt 2. Ask for guesses of the weakest category. Refresh. | "Deadlines, 40%. Six confident wrong dates. The average hid it." |
| 9:00 | Retrospective | One question. | "On the original plan, what would we have built next? What do we change?" |

### Prompt 1

```
You are the development team. Read BACKLOG.md. Build only story 1, the smallest version that meets its acceptance criteria. Edit index.html only. The data is already loaded from data.js as EVAL_RUN. Do not build anything from the other stories. When done, tell me in one sentence what you built.
```

### Prompt 2

```
The customer reviewed sprint 1 and we reprioritized. Read BACKLOG.md again. Build the two stories now at the top: pass rate by category (weakest category first, as horizontal bars) and a table of failed cases with the most harmful first. Keep the overall pass rate. Edit index.html only. Nothing else from the backlog.
```

## Solution

Worked versions of each stage are in the repository and live on the site:

| Stage | File | What it shows |
|-------|------|---------------|
| Start | `docs/demo/start/index.html` | Empty shell |
| After sprint 1 | `docs/demo/sprint1/index.html` | "80%, 32 of 40 cases passed" |
| After sprint 2 | `docs/demo/sprint2/index.html` | Overall rate, bars by category (Deadlines 40% first, in red), and eight failed cases sorted by harm |

Claude Code's live result will look different from the snapshots. That is fine; the numbers will match because they come from the same data.

Reordered backlog after the sprint 1 review:

1. Results broken down by question category (was 6)
2. Each failed case, most harmful first (was 7)
3. Overall pass rate (done)
4. Trend chart across past runs
5. Export the report as a PDF
6. Log in
7. Dark mode

## Debrief answers

- **Which Manifesto line did you watch?** Responding to change over following a plan. Also working software over documentation: no written requirement surfaced the issue, the screen did.
- **The code took two minutes. What took the rest?** Deciding what mattered. Agents do not remove that work.
- **What was "done" for the agent?** Nobody said. A sound definition: every deadline case passes, zero invented dates, by category thresholds.
- **What tops the agent's backlog now?** Fixing deadline answers. Delivery produced a discovery finding.

## Fallbacks

- Claude Code builds extra features: point it out as a retrospective item ("our story left room for that") and continue.
- Build fails or is slow: open the snapshot for that sprint.
- No network: run the whole demo from the three snapshots.
- Nobody asks which cases failed: "Would you sign your name to this?" or "Is a wrong deadline as bad as a declined housing question?"
- The class asks for something else first: add it to the backlog, have them rank it against story 6, and build what they choose.
