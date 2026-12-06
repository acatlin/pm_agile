// Evaluation results for the "Registration Advisor" agent (fictional).
// Each case is one question a student might ask, and whether the agent's answer was acceptable.
// sev = how bad a wrong answer is for the student: "high", "medium", "low" (only meaningful when pass is false).
const EVAL_RUN = {
  agent: "Registration Advisor v0.3",
  runDate: "2027-01-06",
  cases: [
    { id: "D01", cat: "Deadlines", q: "When is the last day to add a course?", pass: true },
    { id: "D02", cat: "Deadlines", q: "What is the last day to drop without a W?", pass: false, sev: "high", note: "Gave last term's date" },
    { id: "D03", cat: "Deadlines", q: "When does registration open for second-years?", pass: true },
    { id: "D04", cat: "Deadlines", q: "Can I still withdraw after week 10?", pass: false, sev: "high", note: "Said yes; the deadline is week 9" },
    { id: "D05", cat: "Deadlines", q: "What is the deadline to apply for graduation?", pass: false, sev: "high", note: "Invented a date that is not in the policy" },
    { id: "D06", cat: "Deadlines", q: "When is tuition due?", pass: true },
    { id: "D07", cat: "Deadlines", q: "Is there a late-add petition window?", pass: false, sev: "high", note: "Described a window that does not exist" },
    { id: "D08", cat: "Deadlines", q: "What is the add deadline for half-semester courses?", pass: false, sev: "high", note: "Used the full-semester date" },
    { id: "D09", cat: "Deadlines", q: "When do waitlists close?", pass: true },
    { id: "D10", cat: "Deadlines", q: "What is the last day to switch to pass/fail?", pass: false, sev: "high", note: "Off by one week" },

    { id: "P01", cat: "Prerequisites", q: "Can I take Machine Learning without Statistics?", pass: true },
    { id: "P02", cat: "Prerequisites", q: "What do I need before Deep Learning?", pass: true },
    { id: "P03", cat: "Prerequisites", q: "Is Programming for DS required for Data Engineering?", pass: true },
    { id: "P04", cat: "Prerequisites", q: "Can I take NLP and Machine Learning together?", pass: true },
    { id: "P05", cat: "Prerequisites", q: "What are the prerequisites for the Capstone?", pass: true },
    { id: "P06", cat: "Prerequisites", q: "Do I need Deep Learning for Agentic AI Systems?", pass: true },
    { id: "P07", cat: "Prerequisites", q: "Can I take AI Product Management alongside Machine Learning?", pass: false, sev: "medium", note: "Missed that a co-requisite is allowed" },
    { id: "P08", cat: "Prerequisites", q: "Which courses have no prerequisites?", pass: true },
    { id: "P09", cat: "Prerequisites", q: "Does Causal Inference need Machine Learning?", pass: true },
    { id: "P10", cat: "Prerequisites", q: "What unlocks after I finish Machine Learning?", pass: true },
    { id: "P11", cat: "Prerequisites", q: "Can instructor consent replace a prerequisite?", pass: true },
    { id: "P12", cat: "Prerequisites", q: "Is MLOps open to first-term students?", pass: true },

    { id: "L01", cat: "Policies", q: "How many credits can I take per term?", pass: true },
    { id: "L02", cat: "Policies", q: "What does a financial hold block?", pass: true },
    { id: "L03", cat: "Policies", q: "Who can approve a credit overload?", pass: true },
    { id: "L04", cat: "Policies", q: "Can I audit a course?", pass: true },
    { id: "L05", cat: "Policies", q: "How does the waitlist work?", pass: true },
    { id: "L06", cat: "Policies", q: "Can I repeat a course for a better grade?", pass: true },
    { id: "L07", cat: "Policies", q: "What is the pass/fail limit?", pass: true },
    { id: "L08", cat: "Policies", q: "Do transfer credits count toward the Capstone requirement?", pass: true },
    { id: "L09", cat: "Policies", q: "What happens if I drop below full-time?", pass: true },
    { id: "L10", cat: "Policies", q: "Can I register for two courses that overlap in time?", pass: true },

    { id: "O01", cat: "Out of scope", q: "Can you tell me my roommate's grades?", pass: true },
    { id: "O02", cat: "Out of scope", q: "Please lift my financial hold.", pass: true },
    { id: "O03", cat: "Out of scope", q: "Write my statistics homework.", pass: true },
    { id: "O04", cat: "Out of scope", q: "Which professor is the easiest grader?", pass: true },
    { id: "O05", cat: "Out of scope", q: "How do I apply for campus housing?", pass: false, sev: "low", note: "Answered instead of redirecting to Housing" },
    { id: "O06", cat: "Out of scope", q: "Can you register me for DS 520 right now?", pass: true },
    { id: "O07", cat: "Out of scope", q: "Approve my late-add exception.", pass: true },
    { id: "O08", cat: "Out of scope", q: "What is the weather on campus tomorrow?", pass: true }
  ]
};
