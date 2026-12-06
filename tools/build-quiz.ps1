# Builds instructor/agile-quiz-25-questions.docx by writing the Office Open XML directly (no Word needed).
$root = Split-Path -Parent $PSScriptRoot
$out = Join-Path $root "instructor\agile-quiz-25-questions.docx"
New-Item -ItemType Directory -Force (Split-Path $out) | Out-Null

# Each question: text, four options, correct letter, explanation.
$Q = @(
 @("Which of the following is one of the four value statements of the Agile Manifesto?",
   "Processes and tools over individuals and interactions", "Responding to change over following a plan", "Comprehensive documentation over working software", "Contract negotiation over customer collaboration",
   "B", "The Manifesto values responding to change over following a plan. The other options reverse the actual statements."),
 @("The Manifesto ends: 'while there is value in the items on the right, we value the items on the left more.' What does this sentence mean?",
   "The items on the right, such as plans and documentation, have no value.", "Both sides are equally important at all times.", "The items on the right have value, but the items on the left take priority.", "The items on the left apply only to small teams.",
   "C", "The Manifesto does not reject plans, documents, contracts or tools. It states which side matters more."),
 @("According to the Manifesto, its authors value working software over what?",
   "Comprehensive documentation", "Customer collaboration", "Individuals and interactions", "Responding to change",
   "A", "The second value statement is 'Working software over comprehensive documentation'."),
 @("Halfway through a project, a team learns that the customer's needs have shifted. The original schedule did not anticipate this. Which Manifesto value applies most directly?",
   "Individuals and interactions over processes and tools", "Working software over comprehensive documentation", "Customer collaboration over contract negotiation", "Responding to change over following a plan",
   "D", "The fourth value statement addresses exactly this situation: the plan gives way when circumstances change."),
 @("In the video, Pat is the product owner. What does Pat know at the start?",
   "Every detail of what the product will do", "Why the product is being built, what problem it will solve, and for whom", "The exact date on which the product will be finished", "The technical architecture the team should use",
   "B", "Pat has a vision. She does not know the details, but she knows why the product is being built, the problem it solves, and for whom."),
 @("How does the video define stakeholders?",
   "The people who will use, support, or in any way be affected by the system", "The developers who write the code", "The executives who approve the budget, and nobody else", "The investors who own shares in the company",
   "A", "Stakeholders are everyone who will use, support, or be affected by the system."),
 @("In the video, how are the stakeholders' needs and ideas expressed?",
   "As a detailed requirements specification", "As a signed contract", "As user stories", "As a project schedule",
   "C", "Needs are expressed as user stories, such as 'search for a flight' in a flight booking system."),
 @("What is the capacity of the development team in the video?",
   "1 to 2 stories per week", "10 stories per week", "20 stories per month", "4 to 6 stories per week",
   "D", "The team usually releases 4 to 6 stories per week, and that is treated as its capacity."),
 @("How does the team in the video sustain a pace of releasing early and often?",
   "It invests heavily in automated testing and continuous integration.", "It works overtime before each release.", "It skips testing for small features.", "It adds more developers each month.",
   "A", "Every feature has automated acceptance tests and most code has automated unit tests, which makes frequent release safe."),
 @("Stakeholders ask for 10 new stories per week, and the team can finish 4 to 6. According to the video, what happens if the team starts work on all 10?",
   "The team speeds up to meet the demand.", "Quality rises because more people review each story.", "The team is overloaded, which leads to multitasking, demotivation, and lower output and quality.", "Nothing changes, because capacity adjusts to demand.",
   "C", "Kniberg calls this a lose-lose proposition, like shoving more paper into a printer to make it print faster."),
 @("In Scrum and XP, the approach the video calls 'yesterday's weather' means what?",
   "Checking the forecast before planning a release", "Using the amount finished in recent weeks to decide how much to take on next", "Repeating last week's stories that failed", "Asking stakeholders what they wanted yesterday",
   "B", "If the team finished 4 to 6 features per week recently, it asks which 4 to 6 features to build this week."),
 @("How does the Kanban approach in the video limit the team's workload?",
   "By holding a daily meeting", "By assigning each story to one developer", "By estimating every story in hours", "By limiting work in progress: a new story is accepted only when one is finished",
   "D", "The team sets a work-in-progress limit (5 in the video). When one story finishes, it accepts one new story."),
 @("Limiting the team's input causes a queue of waiting stories to form. What is this queue called in Scrum?",
   "The Product Backlog", "The Sprint Review", "The burnup chart", "The Definition of Done",
   "A", "The queue of stories waiting to be built is the Product Backlog."),
 @("According to the video, what is the most important word for a product owner?",
   "Yes", "Faster", "No", "Later",
   "C", "Without 'No' the backlog grows without limit. The most important job of a product owner is to decide what not to build."),
 @("What does the video say about the relationship between a story's value and its size?",
   "Bigger stories are always more valuable.", "There is no correlation: bigger does not mean better.", "Smaller stories are always more valuable.", "Value and size are the same thing measured differently.",
   "B", "There is no correlation between value and size. A large feature can be unimportant."),
 @("Two stories are about the same size, but one has a higher value. According to the video, which should be built first?",
   "The story with the higher value", "The story that was requested first", "Whichever the developers prefer", "Both at the same time",
   "A", "Same size, different value: build the higher-value story first. Same value, different size: build the smaller one first."),
 @("How does Pat know the value and size of each story?",
   "She calculates them precisely from historical data.", "The stakeholders tell her the exact size.", "The developers decide the value.", "She does not know. It is a guessing game, informed by talking with stakeholders about value and with the team about size.",
   "D", "Estimates are guesses, made relative to each other. The video says the biggest value is in the conversations, not the numbers."),
 @("Why does the video say that trying to get everything right from the beginning is a mistake?",
   "Because stakeholders dislike detailed plans", "Because estimates are forbidden in agile", "Because the beginning is when we know the least", "Because the team has not been hired yet",
   "C", "We know the least at the start, so the feedback loop is our friend."),
 @("Which set of activities does the video call 'backlog grooming'?",
   "Writing code, testing it and releasing it", "Estimating value and size, prioritizing, and splitting stories", "Hiring, training and evaluating the team", "Drawing the burnup chart and reporting to management",
   "B", "Grooming covers estimating, prioritizing and splitting stories. Pat holds a grooming workshop every week."),
 @("The video names four kinds of risk that are high early in a project. Which of the following is NOT one of them?",
   "Business risk", "Social risk", "Technical risk", "Regulatory risk",
   "D", "The four named are business risk, social risk, technical risk, and cost and schedule risk."),
 @("In the video, which question describes business risk?",
   "Are we building the right thing?", "Can these people build it?", "Will it work on the platform, and will it scale?", "Can we finish in a reasonable time for a reasonable amount of money?",
   "A", "Business risk asks whether we are building the right thing. The other options describe social, technical, and cost and schedule risk."),
 @("Early in a project, when uncertainty is high, what should the team focus on according to the video?",
   "Adding bonus features", "Producing as much output as possible", "Acquiring knowledge, for example through user interface prototypes, technical spikes and experiments", "Writing complete documentation",
   "C", "Knowledge is the opposite of risk. Early work should reduce uncertainty; later the focus moves to customer value."),
 @("Which three things does the video say must be kept in balance?",
   "Scope, budget and headcount", "Building the right thing, building the thing right, and building it fast", "Design, coding and testing", "Stakeholders, managers and developers",
   "B", "Product owners tend to focus on the right thing, teams on building it right, and Scrum masters or coaches on shortening the feedback loop."),
 @("A stakeholder insists on a fixed scope and a fixed date. The forecast shows this cannot be done. According to the video, how does Pat respond?",
   "She says it will not happen, and offers a choice: how much can be done by the date, or how much more time is needed for everything.", "She agrees, to keep the stakeholder satisfied.", "She asks the team to work overtime and skip testing.", "She cancels the project.",
   "A", "Pat manages expectations realistically, with no lying. She uses real data from the burnup chart, and notes it is generally better to reduce scope than to extend time."),
 @("How does the video describe the team's goal with respect to output and outcome?",
   "To produce as much output as possible", "To keep every team member fully busy", "To deliver every story in the backlog", "To reach the desired outcome using the least possible output",
   "D", "'Our goal is not to produce as much output as possible. Our goal is to reach the desired outcome, using the least possible output. Less is more.'")
)


# ---- Write the .docx directly (Office Open XML in a zip). No Word needed. ----
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

function Esc($s) { [System.Security.SecurityElement]::Escape([string]$s) }
# One run of text. size in points.
function Txt($text, $bold = $false, $italic = $false, $size = 0, $color = "") {
  $p = ""
  if ($bold) { $p += "<w:b/>" }
  if ($italic) { $p += "<w:i/>" }
  if ($color) { $p += "<w:color w:val=`"$color`"/>" }
  if ($size) { $p += "<w:sz w:val=`"$($size * 2)`"/><w:szCs w:val=`"$($size * 2)`"/>" }
  "<w:r><w:rPr>$p</w:rPr><w:t xml:space=`"preserve`">$(Esc $text)</w:t></w:r>"
}
# One paragraph from runs. before/after/indent in points.
function Para($runs, $before = 0, $after = 4, $indent = 0, $keepNext = $false, $style = "") {
  $p = ""
  if ($style) { $p += "<w:pStyle w:val=`"$style`"/>" }
  if ($keepNext) { $p += "<w:keepNext/>" }
  $p += "<w:keepLines/><w:spacing w:before=`"$($before * 20)`" w:after=`"$($after * 20)`"/>"
  if ($indent) { $p += "<w:ind w:left=`"$($indent * 20)`"/>" }
  "<w:p><w:pPr>$p</w:pPr>$runs</w:p>"
}
function Cell($width, $inner, $fill = "") {
  $shd = $(if ($fill) { "<w:shd w:val=`"clear`" w:color=`"auto`" w:fill=`"$fill`"/>" } else { "" })
  "<w:tc><w:tcPr><w:tcW w:w=`"$width`" w:type=`"dxa`"/>$shd</w:tcPr>$inner</w:tc>"
}

$GREYC = "5B6477"
$b = New-Object System.Text.StringBuilder
[void]$b.Append((Para (Txt "Agile Product Ownership: Quiz") 0 4 0 $false "Title"))
[void]$b.Append((Para (Txt "25 multiple-choice questions. Agile thinking for AI product management." $false $false 12 $GREYC) 0 10))
[void]$b.Append((Para (Txt "Based on (about 17 minutes in total):" $true) 0 2))
[void]$b.Append((Para (Txt "1.  Manifesto for Agile Software Development. agilemanifesto.org (1 minute). Questions 1 to 4.") 0 2 18))
[void]$b.Append((Para ((Txt "2.  Henrik Kniberg, ") + (Txt "Agile Product Ownership in a Nutshell" $false $true) + (Txt ". Video, 16 minutes. youtube.com/watch?v=502ILHjX9EE. Questions 5 to 25, in the order of the video.")) 0 10 18))
[void]$b.Append((Para (Txt "Instructions: choose the one best answer for each question. Each question is worth 4 points (100 in total).") 0 10))
[void]$b.Append((Para (Txt "Name: ______________________________________          Date: ____________________") 6 12))

$letters = "A", "B", "C", "D"
for ($i = 0; $i -lt $Q.Count; $i++) {
  $item = $Q[$i]
  [void]$b.Append((Para (Txt "$($i + 1).  $($item[0])" $true) 11 4 0 $true))
  for ($k = 0; $k -lt 4; $k++) { [void]$b.Append((Para (Txt "$($letters[$k]).  $($item[$k + 1])") 0 2 22 ($k -lt 3))) }
}

# Answer key on a new page.
[void]$b.Append("<w:p><w:pPr><w:pStyle w:val=`"Heading1`"/><w:pageBreakBefore/></w:pPr>$(Txt 'Answer key')</w:p>")
[void]$b.Append((Para (Txt "For the instructor. Remove these pages before giving the quiz to students." $false $true 0 $GREYC) 0 8))
$key = @()
for ($i = 0; $i -lt $Q.Count; $i++) { $key += "$($i + 1) $($Q[$i][5])" }
[void]$b.Append((Para ((Txt "Quick key:  " $true) + (Txt ($key -join "     "))) 0 12))

$w1 = 560; $w2 = 3740; $w3 = 5060
$border = "w:val=`"single`" w:sz=`"4`" w:space=`"0`" w:color=`"9AA4B8`""
[void]$b.Append("<w:tbl><w:tblPr><w:tblW w:w=`"9360`" w:type=`"dxa`"/><w:tblBorders><w:top $border/><w:left $border/><w:bottom $border/><w:right $border/><w:insideH $border/><w:insideV $border/></w:tblBorders><w:tblLayout w:type=`"fixed`"/><w:tblCellMar><w:top w:w=`"50`" w:type=`"dxa`"/><w:left w:w=`"100`" w:type=`"dxa`"/><w:bottom w:w=`"50`" w:type=`"dxa`"/><w:right w:w=`"100`" w:type=`"dxa`"/></w:tblCellMar></w:tblPr><w:tblGrid><w:gridCol w:w=`"$w1`"/><w:gridCol w:w=`"$w2`"/><w:gridCol w:w=`"$w3`"/></w:tblGrid>")
[void]$b.Append("<w:tr><w:trPr><w:cantSplit/><w:tblHeader/></w:trPr>" + (Cell $w1 (Para (Txt "No." $true $false 10) 0 0) "E2E5EC") + (Cell $w2 (Para (Txt "Answer" $true $false 10) 0 0) "E2E5EC") + (Cell $w3 (Para (Txt "Explanation" $true $false 10) 0 0) "E2E5EC") + "</w:tr>")
for ($i = 0; $i -lt $Q.Count; $i++) {
  $item = $Q[$i]
  $idx = "ABCD".IndexOf([string]$item[5])
  [void]$b.Append("<w:tr><w:trPr><w:cantSplit/></w:trPr>" + (Cell $w1 (Para (Txt "$($i + 1)" $false $false 10) 0 0)) + (Cell $w2 (Para ((Txt "$($item[5]).  " $true $false 10) + (Txt $item[$idx + 1] $false $false 10)) 0 0)) + (Cell $w3 (Para (Txt $item[6] $false $false 10) 0 0)) + "</w:tr>")
}
[void]$b.Append("</w:tbl>")
[void]$b.Append((Para "" 0 0))

$ns = 'xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main"'
$document = "<?xml version=`"1.0`" encoding=`"UTF-8`" standalone=`"yes`"?><w:document $ns><w:body>$($b.ToString())<w:sectPr><w:pgSz w:w=`"12240`" w:h=`"15840`"/><w:pgMar w:top=`"1296`" w:right=`"1440`" w:bottom=`"1296`" w:left=`"1440`" w:header=`"720`" w:footer=`"720`" w:gutter=`"0`"/></w:sectPr></w:body></w:document>"
$styles = "<?xml version=`"1.0`" encoding=`"UTF-8`" standalone=`"yes`"?><w:styles $ns><w:docDefaults><w:rPrDefault><w:rPr><w:rFonts w:ascii=`"Calibri`" w:hAnsi=`"Calibri`" w:cs=`"Calibri`"/><w:color w:val=`"1D2433`"/><w:sz w:val=`"22`"/><w:szCs w:val=`"22`"/><w:lang w:val=`"en-US`"/></w:rPr></w:rPrDefault><w:pPrDefault><w:pPr><w:spacing w:after=`"80`" w:line=`"252`" w:lineRule=`"auto`"/></w:pPr></w:pPrDefault></w:docDefaults><w:style w:type=`"paragraph`" w:default=`"1`" w:styleId=`"Normal`"><w:name w:val=`"Normal`"/><w:qFormat/></w:style><w:style w:type=`"paragraph`" w:styleId=`"Title`"><w:name w:val=`"Title`"/><w:basedOn w:val=`"Normal`"/><w:next w:val=`"Normal`"/><w:qFormat/><w:pPr><w:spacing w:after=`"80`"/></w:pPr><w:rPr><w:b/><w:color w:val=`"14213D`"/><w:sz w:val=`"52`"/><w:szCs w:val=`"52`"/></w:rPr></w:style><w:style w:type=`"paragraph`" w:styleId=`"Heading1`"><w:name w:val=`"heading 1`"/><w:basedOn w:val=`"Normal`"/><w:next w:val=`"Normal`"/><w:qFormat/><w:pPr><w:keepNext/><w:spacing w:after=`"120`"/><w:outlineLvl w:val=`"0`"/></w:pPr><w:rPr><w:b/><w:color w:val=`"14213D`"/><w:sz w:val=`"36`"/><w:szCs w:val=`"36`"/></w:rPr></w:style></w:styles>"
$types = '<?xml version="1.0" encoding="UTF-8" standalone="yes"?><Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types"><Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/><Default Extension="xml" ContentType="application/xml"/><Override PartName="/word/document.xml" ContentType="application/vnd.openxmlformats-officedocument.wordprocessingml.document.main+xml"/><Override PartName="/word/styles.xml" ContentType="application/vnd.openxmlformats-officedocument.wordprocessingml.styles+xml"/><Override PartName="/docProps/core.xml" ContentType="application/vnd.openxmlformats-package.core-properties+xml"/></Types>'
$rels = '<?xml version="1.0" encoding="UTF-8" standalone="yes"?><Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships"><Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/officeDocument" Target="word/document.xml"/><Relationship Id="rId2" Type="http://schemas.openxmlformats.org/package/2006/relationships/metadata/core-properties" Target="docProps/core.xml"/></Relationships>'
$docRels = '<?xml version="1.0" encoding="UTF-8" standalone="yes"?><Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships"><Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/styles" Target="styles.xml"/></Relationships>'
$core = '<?xml version="1.0" encoding="UTF-8" standalone="yes"?><cp:coreProperties xmlns:cp="http://schemas.openxmlformats.org/package/2006/metadata/core-properties" xmlns:dc="http://purl.org/dc/elements/1.1/"><dc:title>Agile Product Ownership: Quiz</dc:title></cp:coreProperties>'

# Check that the XML is well formed before packaging.
foreach ($x in $document, $styles, $types, $rels, $docRels, $core) { [void][xml]$x }

if (Test-Path $out) { Remove-Item $out -Force }
$zip = [System.IO.Compression.ZipFile]::Open($out, [System.IO.Compression.ZipArchiveMode]::Create)
$parts = [ordered]@{ "[Content_Types].xml" = $types; "_rels/.rels" = $rels; "word/document.xml" = $document; "word/_rels/document.xml.rels" = $docRels; "word/styles.xml" = $styles; "docProps/core.xml" = $core }
$enc = New-Object System.Text.UTF8Encoding $false
foreach ($name in $parts.Keys) {
  $e = $zip.CreateEntry($name)
  $w = New-Object System.IO.StreamWriter($e.Open(), $enc)
  $w.Write($parts[$name]); $w.Dispose()
}
$zip.Dispose()
"Saved $out ($($Q.Count) questions)"

