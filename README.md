# Agile thinking for AI product management

A teaching module that introduces agile to graduate data science students, in the context of AI product management and agentic coding.

**Site:** https://acatlin.github.io/pm_agile/

## What is here

| Path | Contents |
|------|----------|
| `docs/` | The GitHub Pages site: six overview pages, plus demo, assignment, AI tutor and instructor pages |
| `docs/downloads/agile-ai-pm-lecture.pptx` | Slide deck for a 30-minute lecture, with speaker notes, a live demo and references |
| `docs/downloads/agile-assignment-starter.zip` | Starter kit for the assignment (a zip of `assignment-starter/`) |
| `docs/demo/` | The demo app (ShipCheck) at its starting point and after each sprint |
| `assignment-starter/` | Starter kit: customer brief, data, a simulated customer subagent, templates |
| `instructor/agile-quiz-25-questions.docx` | 25-question multiple-choice quiz with answer key |
| `instructor/demo-guide.md` | Step-by-step demo instructions and solution |
| `instructor/assignment-solution.md` | Hidden customer needs, exemplar run, grading guide |
| `instructor/reference-solution/` | A reference agent and 22 eval cases |
| `tools/` | PowerShell scripts that rebuild the deck and quiz (Windows with Office) |

## The site pages

1. **Start**: why agile matters to a data scientist
2. **Agile basics**: waterfall, the Manifesto, Scrum, Kanban, user stories, MVP
3. **Product loop**: agile within discovery, validation and delivery
4. **AI products**: evals as acceptance tests, experiments, earned autonomy
5. **Agentic debate**: does agile matter less when agents write the code?
6. **Resources**: free readings and videos, checked December 2026

## Rebuilding the Office files

```powershell
powershell -ExecutionPolicy Bypass -File tools/build-deck.ps1
powershell -ExecutionPolicy Bypass -File tools/build-quiz.ps1
Compress-Archive -Path assignment-starter\* -DestinationPath docs\downloads\agile-assignment-starter.zip -Force
```

## Note on solutions

The `instructor/` folder is public with the rest of the repository. Move it somewhere private if students should not be able to find the quiz key and assignment solution.

All linked readings and videos belong to their authors. The fictional university, people and data in the demo and assignment are invented for teaching.
