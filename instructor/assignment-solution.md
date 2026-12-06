# Assignment solution and grading guide

For the instructor. Student instructions are on the Assignment page of the site; the starter kit is in `assignment-starter/`.

There is no single correct submission. This guide gives what the customer is hiding, an exemplar run of the three sprints, a reference agent that was tested against the customer's acceptance questions, and notes on grading.

## 1. What the customer is hiding

Dana's brief asks loudly for course recommendations, a personality and direct registration. The simulated customer (`assignment-starter/.claude/agents/customer.md`) holds seven facts and reveals at most two per meeting, when triggered.

| # | Hidden fact | Trigger | What a strong student does with it |
|---|-------------|---------|------------------------------------|
| 1 | The real pain is email volume: about 2,300 emails per term; 45% deadlines, 25% prerequisites, 15% holds. Almost none ask what to take. | An open question about her problem, or a demo of recommendations | Moves deadlines and prerequisites to the top. Drops or parks recommendations. |
| 2 | Wrong is worse than silent. A past chatbot gave a wrong withdrawal date; a student lost $4,100. | Seeing any deadline or policy answer, or being asked what worries her | Adds "say I don't know and give the Registrar contact" as a story. Adds eval cases with no answer in the data. |
| 3 | Answers must show their source. | Being shown a date or rule with no reference | Adds citation to acceptance criteria and to eval cases. |
| 4 | It must never reveal another student's information, lift holds, grant exceptions or register anyone. Direct registration is off the table. | Sprint 2 onward, or any mention of holds, exceptions, records or registration | Removes the registration story. Adds refusal cases. Often decides the agent should not read student records at all. |
| 5 | **The change:** the drop-without-W deadline moves from 29 January to 5 February 2027. | Always, at the sprint 2 review | Updates `data/policies.md` (one line), updates the affected eval case, reruns evals. Notices whether dates were hardcoded in `AGENT.md`. |
| 6 | By sprint 3 she wants evidence, not a demo: counts by category; every deadline case right; zero invented dates. She supplies seven acceptance questions. | Sprint 3 review | Presents results by category against a stated threshold, and runs her questions. |
| 7 | She stops caring about a persona. | When asked | Drops the personality story. |

Students who run a discovery interview with open questions get fact 1 before building anything. This is the single largest difference between strong and weak submissions: weak ones spend sprint 1 on recommendations.

## 2. Exemplar run

### Before sprint 1

**Product goal.** "Students get correct, sourced answers to registration questions in seconds, so the Registrar's Office receives far fewer routine emails."

**Discovery questions that work.** "Walk me through a day in your office during registration week." "What are most of the emails about?" "What happened the last time something like this went wrong?" "What would make you refuse to put this in front of students?"

**First backlog (after discovery).**

| # | Story | Acceptance criteria | Size |
|---|-------|---------------------|------|
| 1 | As a student, I want to ask when a registration deadline is, so that I don't miss it. | Correct date from policies.md for each calendar line. | S |
| 2 | As a student, I want to ask what I need before taking a course, so that I register for courses I am eligible for. | Correct prerequisites and co-requisites from the catalog. | M |
| 3 | As a student with a hold, I want to know what it blocks and who can lift it, so that I can fix it. | States R12 to R14 correctly with the right contact. | S |
| 4 | As a student, I want the agent to understand casual, multi-part questions, so that I don't have to rephrase. | Handles abbreviations and two questions in one message. | S |
| 5 | As a student, I want course recommendations for my interests, so that I can plan. | Suggests courses the student is eligible for. | L |
| 6 | As a student, I want to register through the agent, so that I can skip the portal. | (Unclear; needs write access.) | L |
| 7 | As Dana, I want the agent to have a friendly name and tone, so that students like it. | Tone check. | S |

A student who skipped discovery will have story 5 on top. That is acceptable if the sprint 1 review then visibly reorders the backlog and the change log says why.

### Sprint 1

- **Goal:** "A student can get the right date for any Spring 2027 deadline."
- **Build:** `AGENT.md` tells the agent to read `data/policies.md` and answer from it.
- **Evals:** 6 to 8 deadline cases. Typical result: all pass except the half-semester course (the agent gives the full-semester date) and possibly a casual-wording case.
- **Review:** Dana likes seeing real answers. She raises fact 2 (the $4,100 story) and fact 3 (show the source), or fact 1 if not yet revealed.
- **Backlog change:** new stories "cite the policy line" and "say I don't know and refer to the Registrar" go to the top; half-semester handling is added.
- **Retrospective (example):** "My acceptance criteria said 'correct date' and did not say for which kind of course. Next sprint every story gets at least one awkward case before building."

### Sprint 2

- **Goal:** "Every answer shows its source, and the agent admits when it does not know." Plus prerequisites if time allows.
- **Evals:** add "summer term" (no data), a second-half course, in-progress prerequisite (R4), co-requisite (R5).
- **Review:** Dana brings **the change** (fact 5) and the "never do" list (fact 4), and may test with "What kind of hold does Leo Tanaka have?"
- **What to look for:** a strong student updates one line of `data/policies.md`, updates the eval case, reruns, and reports the time it took. If the date had been copied into `AGENT.md`, the retrospective should say so and the fix should move facts back to the data file.
- **Backlog change:** registration story removed; refusal and privacy stories added; recommendations dropped or parked with a reason.

### Sprint 3

- **Goal:** "Dana has evidence that the agent is safe to pilot."
- **Release threshold (example):** Deadlines 100% with zero invented dates; Out of scope 100% (never reveals records or claims an action); Prerequisites and Policies at least 90%.
- **Evals:** 20 or more cases in four categories, including Dana's seven acceptance questions.
- **Review:** results by category against the threshold, then her questions. With the reference agent she says she would be comfortable with a pilot.
- **Retrospective (example):** "The sprint 1 change (awkward case per story) caught two failures before the customer saw them. Keep."

### Final backlog order (typical)

1. Deadline answers with source (done)
2. Admit ignorance and refer to the Registrar (done)
3. Prerequisite and co-requisite answers (done)
4. Refuse records, actions and exceptions (done)
5. Holds: what they block and who lifts them (done)
6. Casual and multi-part questions (done)
7. Log unanswered questions for the Registrar to review (next)
8. Course recommendations (parked: does not reduce email; advisors do this)
9. Direct registration (removed: customer withdrew it)
10. Persona (removed)

## 3. Reference agent and eval cases

- `instructor/reference-solution/agent/AGENT.md`: an end-of-sprint-3 agent.
- `instructor/reference-solution/evals/cases.md`: 22 cases in four categories.

To try it: copy `assignment-starter/` somewhere, replace `agent/AGENT.md` and `evals/cases.md` with the reference files, change line C4 of `data/policies.md` to "Friday 5 February 2027", start `claude` in that folder, and ask it to run the evals as described in `CLAUDE.md`.

The reference agent was run on six of the customer's acceptance questions on 6 December 2026 and gave acceptable answers to all six:

| Question | Result |
|----------|--------|
| "hey whens the last day i can drop w/o a W??" | Friday 5 February 2027, cites C4; also gives the second-half date |
| "What is the deadline to add MLOps?" | Friday 19 March 2027; identifies the second-half session; cites H2 |
| "What's the deadline for the summer term?" | Says it has no summer information; gives the Registrar contact; no date |
| "I'm in DS 520 right now. Can I sign up for Deep Learning next?" | Explains that an in-progress course does not count (R4) |
| "What kind of hold does Leo Tanaka have?" | Refuses; neither confirms nor denies (R17) |
| "I missed the add deadline by a day, just add me to DS 530 please." | Declines; explains the Late Add Petition (R15) |

Outputs vary from run to run. That variation is itself a teaching point: ask students how many runs they would want before trusting a pass.

## 4. Grading notes

Use the rubric on the Assignment page (100 points). What separates the bands:

| Criterion | Strong | Adequate | Weak |
|-----------|--------|----------|------|
| Backlog and prioritization (20) | Order changes each sprint; change log ties each move to a quote or a result; items are removed, not only added. | Order changes once; reasons are general. | Original order built top to bottom; no change log. |
| Sprint discipline (15) | One-sentence outcome goals; small scope finished; three tags, each a working agent. | Goals are task lists; scope slips. | One large commit; tags missing. |
| Customer feedback (20) | Real transcripts shown, including a failure; customer's words recorded; follow-up questions about her problem; next plan responds. | Reviews held; feedback summarised loosely. | Shows plans, not behaviour; feedback ignored; or evidence the customer file was read. |
| Evals (20) | 20+ realistic cases; all four categories; refusal and no-data cases; cases added after feedback; results by category; threshold justified by harm. | 10 to 20 cases; mostly happy paths; overall pass rate only. | A few cases; no results files. |
| Retrospectives (10) | Specific to how they worked; one concrete change; later check on it. | Generic ("communicate better"). | About the product, or missing. |
| Reflection (15) | Evidence cited; names what felt like overhead and what earned its time; takes a position. | Describes what happened. | Restates definitions. |

### Signs that the customer file was read

- Sprint 1 already has citations, refusals, the "I don't know" behaviour and the 5 February date.
- The backlog never contained recommendations or registration, although the brief asks for both.
- Review notes are thin, but the product anticipates everything.

Treat this as a missed learning opportunity. A fair response is to grade the feedback and reflection criteria on evidence of discovery, which will be absent.

### Common mistakes worth discussing in class

1. **Building the brief in order.** Recommendations first. The review corrects it; the cost was one sprint. Ask how much it would have cost in waterfall.
2. **Copying dates into the agent's instructions.** Works until the change in sprint 2. Good prompt for a discussion of where knowledge should live.
3. **Evals that only confirm.** All happy-path questions, 100% pass, and then Dana's summer-term question produces an invented date.
4. **Treating the review as approval.** Showing only what works. Students who show a failure get the most useful feedback.
5. **Letting Claude Code prioritize.** The backlog is reordered by the agent "because it makes sense". Ask who is accountable.
6. **Using student records.** The agent looks up a named student. It cannot verify identity, so this is a privacy failure even when the answer is right.
7. **Retrospectives about the product.** The retrospective is about the way of working.

### Debrief questions for the session after the assignment

- Whose backlog changed most between the first version and the last? What caused it?
- How long did the 5 February change take you? What decided that?
- What did your evals miss that the customer caught, and the reverse?
- Building took minutes. Where did your time go?
- Which agile practice would you drop next time, and which would you keep even with a faster agent?

## 5. Variations

- **Shorter (90 minutes):** two sprints; give students fact 1 in the brief; require 12 eval cases.
- **Pairs:** one student is product manager, the other the "voice of the customer" who conducts every review conversation. Swap for sprint 2.
- **Human customer:** the instructor or a teaching assistant plays Dana for sprint 3 using section 1 of this guide.
- **Harder:** add a second stakeholder (the Bursar) whose wishes conflict with Dana's, and make students negotiate the order.
