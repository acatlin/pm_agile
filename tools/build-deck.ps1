# Builds docs/downloads/agile-ai-pm-lecture.pptx by driving PowerPoint (Windows, PowerPoint installed).
# Usage: powershell -File tools/build-deck.ps1 [-PngDir <folder>]
param([string]$PngDir = "")

$root = Split-Path -Parent $PSScriptRoot
$out = Join-Path $root "docs\downloads\agile-ai-pm-lecture.pptx"
$img = Join-Path $root "docs\assets\continuous-product-learning-loop.jpg"
New-Item -ItemType Directory -Force (Split-Path $out) | Out-Null

function C($hex) { [Convert]::ToInt32($hex.Substring(0,2),16) + [Convert]::ToInt32($hex.Substring(2,2),16)*256 + [Convert]::ToInt32($hex.Substring(4,2),16)*65536 }
$INK = C "14213D"; $BODY = C "2B3550"; $MUTED = C "5B6477"; $WHITE = C "FFFFFF"; $BG = C "FBFBF9"
$BLUE = C "1D5FD1"; $ORANGE = C "D9620C"; $GREEN = C "0B8A5F"; $RED = C "C4302B"
$BLUES = C "E8F0FD"; $ORANGES = C "FDEEDE"; $GREENS = C "E2F5EE"; $GREY = C "E2E5EC"; $PALE = C "C9D3E8"
$FONT = "Calibri"

$ppt = New-Object -ComObject PowerPoint.Application
$pres = $ppt.Presentations.Add(0)
$pres.PageSetup.SlideWidth = 960
$pres.PageSetup.SlideHeight = 540
$script:n = 0

function Slide($title, $bg = $BG, $titleColor = $INK) {
  $script:n++
  $s = $pres.Slides.Add($script:n, 11)
  $s.FollowMasterBackground = 0
  $s.Background.Fill.Solid()
  $s.Background.Fill.ForeColor.RGB = $bg
  $t = $s.Shapes.Title
  $t.Left = 48; $t.Top = 26; $t.Width = 864; $t.Height = 70
  $t.TextFrame.WordWrap = -1
  $t.TextFrame.VerticalAnchor = 3
  $r = $t.TextFrame.TextRange
  $r.Text = $title
  $r.Font.Name = $FONT; $r.Font.Size = 30; $r.Font.Bold = -1; $r.Font.Color.RGB = $titleColor
  $r.ParagraphFormat.Alignment = 1
  if ($script:n -gt 1) {
    $f = T $s "Agile x AI Product Management" 48 512 400 20 11 $MUTED
    $p = T $s "$($script:n)" 812 512 100 20 11 $MUTED $false 3
  }
  return $s
}
function T($s, $text, $l, $t, $w, $h, $size = 18, $color = $BODY, $bold = $false, $align = 1, $anchor = 1, $italic = $false) {
  $b = $s.Shapes.AddTextbox(1, $l, $t, $w, $h)
  $b.TextFrame.WordWrap = -1
  $b.TextFrame.AutoSize = 0
  $b.Height = $h
  $b.TextFrame.MarginLeft = 0; $b.TextFrame.MarginRight = 0; $b.TextFrame.MarginTop = 0; $b.TextFrame.MarginBottom = 0
  $b.TextFrame.VerticalAnchor = $anchor
  $r = $b.TextFrame.TextRange
  $r.Text = $text
  $r.Font.Name = $FONT; $r.Font.Size = $size; $r.Font.Color.RGB = $color
  $r.Font.Bold = $(if ($bold) { -1 } else { 0 })
  $r.Font.Italic = $(if ($italic) { -1 } else { 0 })
  $r.ParagraphFormat.Alignment = $align
  $r.ParagraphFormat.SpaceAfter = 4
  return $b
}
function Box($s, $l, $t, $w, $h, $fill, $text = "", $size = 16, $color = $WHITE, $bold = $true, $align = 2, $shape = 5) {
  $b = $s.Shapes.AddShape($shape, $l, $t, $w, $h)
  if ($shape -eq 5) { $b.Adjustments.Item(1) = 0.14 }
  $b.Fill.Solid(); $b.Fill.ForeColor.RGB = $fill
  $b.Line.Visible = 0
  $b.TextFrame.WordWrap = -1
  $b.TextFrame.MarginLeft = 10; $b.TextFrame.MarginRight = 10; $b.TextFrame.MarginTop = 4; $b.TextFrame.MarginBottom = 4
  $b.TextFrame.VerticalAnchor = 3
  $r = $b.TextFrame.TextRange
  $r.Text = $text
  $r.Font.Name = $FONT; $r.Font.Size = $size; $r.Font.Color.RGB = $color
  $r.Font.Bold = $(if ($bold) { -1 } else { 0 })
  $r.ParagraphFormat.Alignment = $align
  return $b
}
function Bul($s, $items, $l, $t, $w, $h, $size = 18, $color = $BODY, $space = 8) {
  $b = T $s ($items -join "`r") $l $t $w $h $size $color
  $r = $b.TextFrame.TextRange
  $r.ParagraphFormat.Bullet.Visible = -1
  $r.ParagraphFormat.Bullet.Character = 8226
  $r.ParagraphFormat.Bullet.Font.Color.RGB = $GREEN
  $r.ParagraphFormat.SpaceAfter = $space
  $b.TextFrame.Ruler.Levels.Item(1).FirstMargin = 0
  $b.TextFrame.Ruler.Levels.Item(1).LeftMargin = 18
  return $b
}
function Bold($shape, $text, $color = $null) {
  $f = $shape.TextFrame.TextRange.Find($text)
  if ($f) { $f.Font.Bold = -1; if ($color -ne $null) { $f.Font.Color.RGB = $color } }
}
function Arrow($s, $x1, $y1, $x2, $y2, $color = $MUTED, $head = $true, $weight = 2.25) {
  $a = $s.Shapes.AddLine($x1, $y1, $x2, $y2)
  $a.Line.ForeColor.RGB = $color; $a.Line.Weight = $weight
  if ($head) { $a.Line.EndArrowheadStyle = 2 }
  return $a
}
function Notes($s, $text) { $s.NotesPage.Shapes.Placeholders.Item(2).TextFrame.TextRange.Text = $text }

# ---------- 1. Title ----------
$s = Slide "Agile Thinking for AI Product Management" $INK $WHITE
$s.Shapes.Title.Top = 170; $s.Shapes.Title.Left = 60; $s.Shapes.Title.Height = 120
$s.Shapes.Title.TextFrame.TextRange.Font.Size = 46
Box $s 60 150 64 8 $BLUE | Out-Null; Box $s 132 150 64 8 $ORANGE | Out-Null; Box $s 204 150 64 8 $GREEN | Out-Null
T $s "How to find out you are wrong while it is still cheap" 60 300 840 40 24 $PALE | Out-Null
T $s "A 30-minute introduction for data science students" 60 440 840 30 16 $PALE | Out-Null
Notes $s "TIMING 0:00 to 0:30. Welcome. One sentence: today is not about models; it is about how you decide what to build and how quickly you learn you were wrong. If you ran the pre-class poll (will agile matter more, less or the same when agents write code?), show the split now and promise to return to it."

# ---------- 2. Hook ----------
$s = Slide "Ten weeks of excellent work, aimed at the wrong target"
T $s "ONE LONG BUILD" 48 116 400 20 13 $MUTED $true | Out-Null
Box $s 48 138 730 40 $PALE "10 weeks: data cleaning, features, tuning" 16 $INK $false | Out-Null
Box $s 790 138 122 40 $ORANGE "First feedback" 14 $WHITE $true | Out-Null
T $s "THE SAME TEN WEEKS, IN FIVE LOOPS" 48 198 500 20 13 $MUTED $true | Out-Null
for ($i = 0; $i -lt 5; $i++) {
  $x = 48 + $i * 174
  Box $s $x 220 118 40 $GREENS "2 weeks" 15 $INK $false | Out-Null
  Box $s ($x + 122) 220 46 40 $GREEN "ask" 13 $WHITE $true | Out-Null
}
$q = Box $s 48 292 864 96 $BLUES "The stakeholder: `"This is a great churn model. What we needed was to know which customers we can still save, by Friday of each week.`"" 20 $INK $false 1
$q.TextFrame.MarginLeft = 20; $q.TextFrame.MarginRight = 20
T $s "Nothing was wrong with the model. Nobody found out for ten weeks." 48 408 864 30 20 $BODY | Out-Null
T $s "Agile is a way of working that makes this surprise small and early." 48 446 864 40 24 $INK $true | Out-Null
Notes $s "TIMING 0:30 to 3:00. Tell the story slowly. Ask: has anyone lived this, in a course project or internship? Take one or two answers (or read student-submitted stories if you collected them). Then point at the two timelines: the work is identical; the only difference is when someone who needs the result gets to react to it. That difference is the subject of today."

# ---------- 3. Waterfall ----------
$s = Slide "The plan-first approach: `"waterfall`""
$labels = "1. Requirements", "2. Design", "3. Build", "4. Test", "5. Release"
for ($i = 0; $i -lt 5; $i++) {
  Box $s (48 + $i * 160) (120 + $i * 58) 150 50 $INK $labels[$i] 16 | Out-Null
  if ($i -lt 4) { Arrow $s (198 + $i * 160) (145 + $i * 58) (228 + $i * 160) (176 + $i * 58) $MUTED | Out-Null }
}
$b = Bul $s @("Works when requirements can be known up front and stay put, as for a bridge.", "Fails when they cannot. The misunderstanding surfaces at the most expensive moment.") 430 112 482 110 17
T $s "The customer first sees a working product here, often a year after step 1." 440 434 472 44 17 $ORANGE $true 3 | Out-Null
Arrow $s 866 431 836 406 $ORANGE | Out-Null
T $s "Royce's 1970 paper, usually credited as the origin of waterfall, never used the word, and warned that the pure sequence was risky." 48 340 290 120 14 $MUTED | Out-Null
Notes $s "TIMING 3:00 to 4:00. Each phase finishes before the next starts. This is rational if you can know the requirements in advance. Ask: for which kinds of project is that true? (Bridges, regulatory filings.) For software and especially for AI products it is almost never true. Mention Royce briefly: the paper everyone cites as inventing waterfall actually warned against using it without iteration."

# ---------- 4. Manifesto ----------
$s = Slide "2001: the Agile Manifesto"
$rows = @(@("Individuals and interactions", "processes and tools"), @("Working software", "comprehensive documentation"), @("Customer collaboration", "contract negotiation"), @("Responding to change", "following a plan"))
for ($i = 0; $i -lt 4; $i++) {
  $y = 122 + $i * 64
  T $s $rows[$i][0] 48 $y 420 44 28 $INK $true 3 3 | Out-Null
  T $s "over" 480 $y 70 44 18 $GREEN $true 2 3 | Out-Null
  T $s $rows[$i][1] 562 $y 350 44 24 $MUTED $false 1 3 | Out-Null
}
$q = Box $s 48 392 864 60 $GREENS "`"While there is value in the items on the right, we value the items on the left more.`"" 19 $INK $false 2
T $s "Seventeen practitioners, Snowbird, Utah, February 2001. agilemanifesto.org" 48 468 864 22 14 $MUTED $false 2 | Out-Null
Notes $s "TIMING 4:00 to 5:30. Read the four lines aloud. Stress the last sentence: the Manifesto does not say plans and documents are worthless. It says which side wins when they conflict. Quick activity if time: where have you seen a right-hand item win when it should not have? Also say: agile is a set of values. Scrum and Kanban are methods. Do not confuse the meetings with the idea."

# ---------- 5. The loop ----------
$s = Slide "The whole idea is one loop"
Box $s 48 122 250 80 $BLUE "Build a small piece that works" 19 | Out-Null
Box $s 355 122 250 80 $ORANGE "Show it to the customer" 19 | Out-Null
Box $s 662 122 250 80 $GREEN "Adjust the plan" 19 | Out-Null
Arrow $s 302 162 351 162 | Out-Null; Arrow $s 609 162 658 162 | Out-Null
Arrow $s 787 206 787 232 $MUTED $false | Out-Null; Arrow $s 787 232 173 232 $MUTED $false | Out-Null; Arrow $s 173 232 173 206 | Out-Null
T $s "repeat every week or two" 330 238 300 22 14 $MUTED $false 2 | Out-Null
T $s "Every step must be usable on its own" 48 290 864 28 20 $INK $true | Out-Null
$steps = "Skateboard", "Scooter", "Bicycle", "Motorcycle", "Car"
for ($i = 0; $i -lt 5; $i++) {
  Box $s (48 + $i * 176) 328 152 44 $GREENS $steps[$i] 16 $INK $false | Out-Null
  if ($i -lt 4) { Arrow $s (202 + $i * 176) 350 (222 + $i * 176) 350 | Out-Null }
}
T $s "Not: wheel, then chassis, then body, then (finally) a car. Nothing to ride, nothing to learn from." 48 384 864 24 15 $MUTED | Out-Null
T $s "`"What is the cheapest and fastest way we can start learning?`"  Henrik Kniberg, Making sense of MVP" 48 438 864 28 18 $BODY $false 1 1 $true | Out-Null
Notes $s "TIMING 5:30 to 6:30. This loop is all of agile. Everything else is machinery for running it reliably with a team. Then the minimum viable product: the smallest thing you can put in front of a user to learn whether you are on track. Kniberg's skateboard: the customer needs to get from A to B. Each delivery can be ridden, and each teaches you what they really need. Ask: what is the skateboard for a hospital readmission model? (A weekly list from a simple rule, handed to one nurse.)"

# ---------- 6. Vocabulary ----------
$s = Slide "The vocabulary, in one sprint"
$names = "Product backlog", "Sprint planning", "Sprint", "Sprint review", "Retrospective"
$desc = "One ordered list. The top is built next.", "Choose a goal and the top few items.", "One or two weeks. 15-minute daily check-in.", "Show working software. Get feedback.", "Improve how we work."
$cols = $INK, $BLUE, $BLUE, $ORANGE, $GREEN
for ($i = 0; $i -lt 5; $i++) {
  $x = 48 + $i * 176
  Box $s $x 120 160 50 $cols[$i] $names[$i] 16 | Out-Null
  T $s $desc[$i] $x 176 160 50 13 $BODY $false 2 | Out-Null
  if ($i -lt 4) { Arrow $s ($x + 161) 145 ($x + 175) 145 | Out-Null }
}
$c = Box $s 48 252 520 220 $WHITE "" 16 $INK $false 1
$c.Line.Visible = -1; $c.Line.ForeColor.RGB = $GREY; $c.Adjustments.Item(1) = 0.05
T $s "A USER STORY" 68 266 480 20 13 $GREEN $true | Out-Null
$u = T $s "As a student, I want to ask when the last day to drop a course is, so that I do not miss it." 68 292 480 80 21 $INK
Bold $u "As a"; Bold $u "I want"; Bold $u "so that"
T $s "ACCEPTANCE CRITERIA" 68 384 480 20 13 $GREEN $true | Out-Null
T $s "The answer gives the date in the term policy and says where it came from." 68 408 480 50 17 $BODY | Out-Null
$v = Bul $s @("Product owner: decides the order and speaks for the customer. Often the product manager.", "Scrum: fixed sprints, five events, three roles.", "Kanban: no sprints. Limit the work in progress and finish before starting.") 600 256 312 220 15
Bold $v "Product owner:"; Bold $v "Scrum:"; Bold $v "Kanban:"
Notes $s "TIMING 6:30 to 8:00. Do not teach every term. Walk the top row left to right once. Then read the user story: who, what, why. The acceptance criteria say how we will know it is done; agree them before building. Students will use exactly this format in the assignment. Optional 60-second exercise: rewrite 'Build a churn model' as a user story with one acceptance criterion."

# ---------- 7. Demo intro ----------
$s = Slide "Demo: two sprints in ten minutes"
Box $s 48 120 310 54 $ORANGE "You: the customer" 18 | Out-Null
Box $s 48 184 310 54 $BLUE "Claude Code: the development team" 18 | Out-Null
Box $s 48 248 310 54 $GREEN "Me: the product manager" 18 | Out-Null
$p = T $s "The product: ShipCheck. A one-page dashboard that answers one question: should we ship the Registration Advisor agent? The agent was tested on 40 student questions." 48 324 310 150 16 $BODY
Bold $p "ShipCheck."
$c = Box $s 390 120 522 356 $WHITE "" 16 $INK $false 1
$c.Line.Visible = -1; $c.Line.ForeColor.RGB = $GREY; $c.Adjustments.Item(1) = 0.04
T $s "THE PLAN: BACKLOG IN PRIORITY ORDER" 412 134 480 20 13 $GREEN $true | Out-Null
$bl = T $s ("1.  See the overall pass rate`r2.  Export the report as a PDF`r3.  Dark mode`r4.  Trend chart across past runs`r5.  Log in, so only staff see results`r6.  Results broken down by question category`r7.  Each failed case, most harmful first") 412 168 480 300 22 $INK
$bl.TextFrame.TextRange.ParagraphFormat.SpaceAfter = 10
Notes $s "TIMING 8:00 to 9:00. DEMO STARTS. Have ready: browser on shipcheck/index.html (empty page), terminal with claude running in that folder, BACKLOG.md visible. Say: here is our plan, seven features in priority order, written before anyone saw anything. In waterfall we would build all seven and meet in three months. Instead we build only the top one, then talk. Full run of show and fallbacks: demo page on the site and instructor/demo-guide.md."

# ---------- 8. Demo run ----------
$s = Slide "You are the customer. Here is how it runs"
$st = "Sprint 1`rBuild story 1", "Review`rWould you ship?", "Reprioritize`rReorder the backlog", "Sprint 2`rBuild the new top", "Retrospective`rWhat do we change?"
$tm = "3 min", "2 min", "1 min", "2 min", "1 min"
$cc = $BLUE, $ORANGE, $GREEN, $BLUE, $GREEN
for ($i = 0; $i -lt 5; $i++) {
  $x = 48 + $i * 176
  $b = Box $s $x 122 160 78 $cc[$i] $st[$i] 15 $WHITE $false
  $b.TextFrame.TextRange.Paragraphs(1).Font.Bold = -1; $b.TextFrame.TextRange.Paragraphs(1).Font.Size = 18
  T $s $tm[$i] $x 206 160 20 13 $MUTED $false 2 | Out-Null
  if ($i -lt 4) { Arrow $s ($x + 161) 161 ($x + 175) 161 | Out-Null }
}
T $s "Your job" 48 262 864 30 22 $INK $true | Out-Null
Bul $s @("While it builds: predict the agent's overall pass rate.", "At the review: would you release this to every student tomorrow?", "Say what you would need to see before putting your name on that decision.") 48 302 864 130 20 | Out-Null
T $s "Snapshots of each sprint: acatlin.github.io/pm_agile/demo.html" 48 462 864 22 14 $MUTED | Out-Null
Notes $s "TIMING 9:00 to 17:00. SPRINT 1 (3 min): paste prompt 1 from the demo page. While it builds, collect predictions of the pass rate. Refresh: 80%. REVIEW (2 min): hands up, who would release this tomorrow? Wait. Someone will ask which 20% failed. If not, ask: what would you want to know before signing off? REPRIORITIZE (1 min): move stories 6 and 7 to the top of BACKLOG.md live. Say: your question was story 6; PDF export and dark mode were ranked above it. SPRINT 2 (2 min): paste prompt 2. While it builds: guess the weakest category. Refresh: Deadlines 40%, six confident wrong dates. RETRO (1 min): if we had followed the original plan, what would we have built next? If the live build fails, open the snapshots at the URL on the slide and continue."

# ---------- 9. Debrief ----------
$s = Slide "What you just watched"
Box $s 48 120 180 150 $GREENS "" | Out-Null
T $s "80%" 48 134 180 70 54 $GREEN $true 2 | Out-Null
T $s "passed overall.`r`"Ship it?`"" 48 208 180 50 15 $BODY $false 2 | Out-Null
Box $s 48 284 180 150 $ORANGES "" | Out-Null
T $s "40%" 48 298 180 70 54 $RED $true 2 | Out-Null
T $s "on deadlines. Six confident wrong dates." 58 372 160 50 15 $BODY $false 2 | Out-Null
$b = Bul $s @("The plan ranked `"by category`" sixth. PDF export and dark mode came first. Nobody was foolish: we could not see it until something real was on screen.", "One look at working software reordered the plan. Cost: one minute.", "The code took two minutes. Deciding what mattered took the rest.", "What was `"done`" for the agent itself? We never said. An average is not a definition of done.") 264 120 648 320 18 $BODY 12
Box $s 48 454 864 40 $INK "Responding to change over following a plan.  Working software over comprehensive documentation." 16 $WHITE $false | Out-Null
Notes $s "TIMING 17:00 to 18:00. DEMO ENDS. Ask which line of the Manifesto they just watched. Make two points. First: the plan was reasonable and still wrong, and the only thing that exposed it was working software in front of a customer. Second: the build was nearly free; the scarce thing was judgment about what mattered. Hold that thought for the debate about agents. Also: the delivery work produced a discovery finding (fix deadline answers), which leads to the next slide."

# ---------- 10. Product loop ----------
$s = Slide "Agile is the delivery third of a larger loop"
$pic = $s.Shapes.AddPicture($img, 0, -1, 158, 98, 644, 359.5)
T $s "Discovery: is this problem worth solving?    Validation: will our idea solve it?    Delivery: can we build it in small steps and learn from use?" 48 466 864 40 15 $BODY $false 2 | Out-Null
Notes $s "TIMING 18:00 to 21:00. Agile tells you how to deliver in small steps. It does not tell you whether the problem is worth solving. A team can run flawless sprints and build something nobody wants. So product teams pair it with two earlier disciplines. Discovery (design thinking): find the real struggle beneath the feature request and state one testable hypothesis. Validation (lean startup): prototype fast and measure commitment, meaning behaviour that costs the user something, such as coming back on day 7, not clicks or compliments. Delivery (agile): ship small increments and instrument them. Then the return arrows: telemetry, support tickets and retention flow back into discovery. Two rules: feed support data into discovery; when time is short, cut scope and keep the rhythm. These are not three phases done once in order (that would be waterfall with new labels): discovery and delivery run continuously side by side (Cagan's dual-track agile). Optional: assign the 5-minute video on the Product loop page."

# ---------- 11. AI products differ ----------
$s = Slide "AI products break agile's quiet assumption: that you can specify behaviour"
$s.Shapes.Title.TextFrame.TextRange.Font.Size = 26
Box $s 48 112 400 34 $MUTED "Ordinary software" 15 | Out-Null
Box $s 464 112 448 34 $INK "AI product or agent" 15 | Out-Null
$L = "Same input, same output", "A feature works or it does not", "Effort is roughly predictable", "The specification says what it does"
$R = "Outputs vary. Measure rates over many cases.", "Works on some inputs, fails on others. Decide which errors are unacceptable.", "Nobody knows how good it can get. Plan experiments, not promises.", "You discover what it can do. Prototype early and read real outputs."
for ($i = 0; $i -lt 4; $i++) {
  $y = 154 + $i * 70
  Box $s 48 $y 400 62 $GREY $L[$i] 17 $INK $false | Out-Null
  $b = Box $s 464 $y 448 62 $BLUES $R[$i] 16 $INK $false 1
}
T $s "`"Generative AI, by its nature, is probabilistic, not deterministic.`"  Marty Cagan and Marily Nika, SVPG" 48 448 864 26 16 $BODY $false 1 1 $true | Out-Null
Notes $s "TIMING 21:00 to 22:30. Agile was written for software whose behaviour you can specify. AI products are probabilistic. Go row by row. The conclusion is that short feedback loops become more necessary, and the artifacts change. You cannot test once and tick a box; you measure rates. You must decide how much error is tolerable and which errors are unacceptable: that is a product decision, not an engineering one."

# ---------- 12. Translate ----------
$s = Slide "Translating agile for AI products: evals are the acceptance tests"
$s.Shapes.Title.TextFrame.TextRange.Font.Size = 28
$A = "User story", "Acceptance criteria", "Sprint review", "Minimum viable product"
$Bx = "The story plus eval cases: real questions, each with what a good answer must contain.", "A threshold by category and by harm: `"10 of 10 deadline cases; zero invented dates.`"", "Show real transcripts, failures included. Do error analysis with the customer.", "A narrow task, low autonomy, a human able to override. Autonomy is earned in steps."
for ($i = 0; $i -lt 4; $i++) {
  $y = 116 + $i * 76
  Box $s 48 $y 260 64 $INK $A[$i] 18 | Out-Null
  Arrow $s 314 ($y + 32) 352 ($y + 32) $GREEN | Out-Null
  Box $s 360 $y 552 64 $GREENS $Bx[$i] 16 $INK $false 1 | Out-Null
}
T $s "Eval-driven development: `"build evals to define planned capabilities before agents can fulfill them.`"  Anthropic, 2026" 48 430 864 44 16 $BODY $false 1 1 $true | Out-Null
Notes $s "TIMING 22:30 to 24:00. An eval is a repeatable check of the system on realistic inputs. For a product manager the eval set is the most precise statement of what the product should do. Connect to the demo: 80% overall was not a definition of done; '10 of 10 on deadlines and zero invented dates' is. Notice that threshold encodes a product decision: wrong is worse than silent. Sources: Hamel Husain (error analysis gives the highest-return improvements; count experiments, not features), Anthropic (start with 20 to 50 cases from real failures; read the transcripts), Reganti and Badam (agency is earned over time)."

# ---------- 13. Case for less ----------
$s = Slide "Agents write the code. Does agile still matter?  The case for LESS"
$s.Shapes.Title.TextFrame.TextRange.Font.Size = 26
Bold $s.Shapes.Title "LESS" $ORANGE
Box $s 48 102 864 6 $ORANGE | Out-Null
$b = Bul $s @("Two-week sprints are too slow. AWS replaces them with `"bolts`" measured in hours or days.", "Story points and velocity lose meaning. `"Velocity becomes a vanity metric.`" (Scrum.org)", "Specifications or prototypes replace tickets. Code is a `"lossy projection`" of intent. (Sean Grove, OpenAI)", "Up-front planning is cheap again: `"waterfall in 15 minutes.`" (Addy Osmani, crediting Les Orchard)", "Teams shrink and roles blur. Scrum's roles assume a team of several specialists.") 48 132 864 350 23 $BODY 20
Bold $b "Two-week sprints are too slow."; Bold $b "Story points and velocity lose meaning."; Bold $b "Specifications or prototypes replace tickets."; Bold $b "Up-front planning is cheap again:"; Bold $b "Teams shrink and roles blur."
Notes $s "TIMING 24:00 to 25:15. Present this case at full strength. Agile was designed around a fact that is no longer true: that writing code is slow and expensive. If an agent builds a story in minutes, a fortnightly cycle is the delay. Estimating human effort in points measures the wrong thing when checking, not drafting, is the cost. The Claude Code team says it could not have shipped if it had started with a requirements document; it built prototypes instead. Sources on the Agentic debate page."

# ---------- 14. Case for more ----------
$s = Slide "Agents write the code. Does agile still matter?  The case for MORE"
$s.Shapes.Title.TextFrame.TextRange.Font.Size = 26
Bold $s.Shapes.Title "MORE" $GREEN
Box $s 48 102 864 6 $GREEN | Out-Null
$b = Bul $s @("The bottleneck moved. `"The same speed with more frustration.`" (Thoughtworks retreat, 2026)", "Small batches and user focus amplify the gains. `"AI doesn't fix a team; it amplifies what's already there.`" (DORA, 2025)", "Fast feedback makes agents safe: tests, small changes, review. (Kent Beck; Simon Willison)", "The customer is the scarce input. `"You can execute this entire method perfectly and still ship the wrong thing, faster.`" (Dave West)", "Heavy specifications repeat an old mistake: `"The Waterfall Strikes Back.`" (Fran$([char]0xE7)ois Zaninotto)") 48 132 864 360 22 $BODY 16
Bold $b "The bottleneck moved."; Bold $b "Small batches and user focus amplify the gains."; Bold $b "Fast feedback makes agents safe:"; Bold $b "The customer is the scarce input."; Bold $b "Heavy specifications repeat an old mistake:"
Notes $s "TIMING 25:15 to 26:30. The other side. Agile was never about typing speed. Faster coding has not produced faster delivery because review, validation and deciding are now the constraint. One vendor study of 10,000 developers: 98% more pull requests merged, review time up 91%, no company-level gain. DORA finds AI adoption still correlates with less stable delivery, and names small batches and user focus among the practices that turn AI into real benefit. Evidence caution: METR's 2025 trial found experienced developers 19% slower with AI while believing they were faster; its 2026 follow-up found a speed-up but called the figure unreliable. Lesson: measure outcomes, do not trust how fast it feels."

# ---------- 15. Synthesis ----------
$s = Slide "A way to hold both: mechanics fade, principles intensify"
Box $s 48 116 424 36 $ORANGE "Under pressure: the mechanics" 17 | Out-Null
Box $s 488 116 424 36 $GREEN "Reinforced: the principles" 17 | Out-Null
$l = Box $s 48 156 424 220 $ORANGES "" ; $r = Box $s 488 156 424 220 $GREENS ""
Bul $s @("Two-week time-boxes", "Story points and velocity", "A hand-written ticket for every task", "Daily status meetings", "Fixed roles and team sizes") 72 172 380 200 19 $INK 8 | Out-Null
Bul $s @("Short feedback loops (hours, not weeks)", "Working software as the measure of progress", "Small batches that can be reviewed and reversed", "Close contact with the customer", "Regular reflection on how the work is going") 512 172 380 200 19 $INK 8 | Out-Null
$k = Box $s 48 392 864 62 $INK "When building is cheap, three things become expensive: deciding what to build, checking that it is right, and learning from customers fast enough." 19 $WHITE $false
T $s "`"Agile isn't dead. It's optimizing a constraint that moved.`"  Sonya Siderova        A new manifesto? `"Way too early.`"  Martin Fowler" 48 466 864 24 14 $MUTED $false 2 | Out-Null
Notes $s "TIMING 26:30 to 28:00. Nearly every credible source separates agile values from Scrum mechanics. The mechanics are under real pressure; the principles are reinforced. Recall the demo: the build was two minutes; the judgment was everything. Show of hands: more, less or the same? Compare with the pre-class poll. Tell students they will test their answer in the assignment and must take a position in their reflection."

# ---------- 16. Assignment ----------
$s = Slide "Your turn: three sprints with Claude Code as your development team"
$s.Shapes.Title.TextFrame.TextRange.Font.Size = 28
$b = Bul $s @("You are the product manager. Claude Code builds. You decide.", "The product: a Registration Advisor agent for a university registrar.", "A simulated customer reviews every sprint. She has not told you everything.", "You are graded on judgment, not code: backlog, feedback, evals, reflection.") 48 118 540 250 19 $BODY 12
Bold $b "You are the product manager."; Bold $b "The product:"; Bold $b "A simulated customer"; Bold $b "judgment, not code"
T $s "EACH SPRINT" 630 118 282 20 13 $GREEN $true | Out-Null
$cyc = "Plan: goal and top stories", "Build: smallest change", "Evals: run and read them", "Review: show the customer", "Backlog: reorder", "Retrospective: one change"
$cy = $BLUE, $BLUE, $BLUE, $ORANGE, $GREEN, $GREEN
for ($i = 0; $i -lt 6; $i++) { Box $s 630 (144 + $i * 40) 282 34 $cy[$i] $cyc[$i] 15 $WHITE $false | Out-Null }
$f = Box $s 48 400 864 76 $BLUES "Start here: acatlin.github.io/pm_agile`rAlso on the site: an AI tutor prompt that coaches you through a second case." 18 $INK $false 1
$f.TextFrame.MarginLeft = 20
Bold $f "acatlin.github.io/pm_agile"
Notes $s "TIMING 28:00 to 29:30. Explain the assignment in one minute. Three sprints, about 45 minutes each. The customer is a Claude Code subagent with needs she has not stated; they emerge when she sees working software or is asked good questions. Students must not open her file. Deliverables: repository with tagged sprints, backlog with change log, eval cases and results, sprint reviews and retrospectives, and a reflection that takes a position on agile with agents. Instructor solution: instructor/assignment-solution.md."

# ---------- 17. References ----------
$s = Slide "References (all free to read or watch)"
$refs1 = @(
"Beck et al. Manifesto for Agile Software Development. 2001. agilemanifesto.org",
"Schwaber, Sutherland. The 2020 Scrum Guide. scrumguides.org",
"Kniberg. Agile Product Ownership in a Nutshell (video, 16 min). 2012. youtube.com/watch?v=502ILHjX9EE",
"Kniberg. Making sense of MVP. 2016. blog.crisp.se",
"Royce. Managing the Development of Large Software Systems. 1970.",
"Cagan. Dual-Track Agile. 2012. svpg.com/dual-track-agile",
"itinai. Why The Best Teams Stitch Design Thinking, Lean Startup, and Agile Into One Learning Rhythm (video). 2026. youtube.com/watch?v=0lHIauiMU5I",
"Cagan, Nika. AI Product Management. 2024. svpg.com/ai-product-management",
"Husain. A Field Guide to Rapidly Improving AI Products. 2025. hamel.dev",
"Anthropic. Demystifying evals for AI agents. 2026. anthropic.com/engineering",
"Reganti, Badam. Why your AI product needs a different development lifecycle. 2025. lennysnewsletter.com")
$refs2 = @(
"AWS. AI-Driven Development Life Cycle. 2025. aws.amazon.com/blogs/devops",
"Saini. From Velocity to Agent Efficiency. 2026. scrum.org",
"Grove. The New Code (video, 22 min). 2025. youtube.com/watch?v=8rABwKRsec4",
"Osmani. My LLM coding workflow going into 2026. addyosmani.com",
"Thoughtworks. The future of software engineering: retreat findings. 2026.",
"DORA. State of AI-Assisted Software Development. 2025. dora.dev",
"Beck. Augmented Coding: Beyond the Vibes. 2025. newsletter.kentbeck.com",
"Willison. Vibe engineering. 2025. simonwillison.net",
"West. The AWS AI-DLC: Why AI Coding Still Needs Human Accountability. 2026. scrum.org",
"Zaninotto. Spec-Driven Development: The Waterfall Strikes Back. 2025. marmelab.com",
"Wiggers. Does AI Make the Agile Manifesto Obsolete? InfoQ, 2026.",
"METR. Developer productivity study, 2025, and update, 2026. metr.org")
(T $s ($refs1 -join "`r") 48 110 424 380 14 $BODY).TextFrame.TextRange.ParagraphFormat.SpaceAfter = 5
(T $s ($refs2 -join "`r") 488 110 424 380 14 $BODY).TextFrame.TextRange.ParagraphFormat.SpaceAfter = 5
T $s "Full list with links: acatlin.github.io/pm_agile/resources.html" 48 490 864 20 13 $INK $true | Out-Null
Notes $s "TIMING 29:30 to 30:00. Close. Every source is linked on the Resources page of the site. Pre-class viewing for the quiz: the Manifesto and Kniberg's 16-minute video."

if (Test-Path $out) { Remove-Item $out -Force }
$pres.SaveAs($out)
if ($PngDir) { New-Item -ItemType Directory -Force $PngDir | Out-Null; $pres.Export($PngDir, "PNG", 1280, 720) }
$pres.Close()
$ppt.Quit()
[System.Runtime.InteropServices.Marshal]::ReleaseComObject($ppt) | Out-Null
"Saved $out ($script:n slides)"
