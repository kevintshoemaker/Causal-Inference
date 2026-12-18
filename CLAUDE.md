# CLAUDE.md

Guidance for Claude (and other contributors) working in this repository.

## What this project is

Course materials for **NRES 701A: Causal Inference and Analysis**, a 2-credit, letter-graded graduate
course at the University of Nevada, Reno, first offered **Spring 2027**. Todd set the course up in
Curriculog; the official name change was complete in MyNevada by 2026-12-02.

- **Instructors:** Kevin Shoemaker and Todd Steury (Dept. of Natural Resources & Environmental Science).
  An NRES course only, with no cross-listing.
- **Format:** an instructor-led class, not a student-led seminar. Each weekly meeting (one per week)
  opens with a **lecture/discussion by Kevin or Todd (usually 20–30 minutes)**, followed by discussion of the
  readings (students help lead) and a hands-on in-class exercise. The time split is flexible (see
  "Weekly class materials"). Kevin and Todd hold all
  organizational and leadership responsibilities. **Kevin develops the course materials** (Todd
  said on or before 2026-12-12 that he is happy with this and will be much less involved in
  development); check with Todd only about major syllabus changes. One guest lecture is confirmed (Pierce Donovan,
  Week 13; see "Related course: ECON 741").
- **Connor Ball** (UNR Anthropology PhD student) drafted syllabus v1 but is **simply a student
  participant**. He has no organizer, instructor or grading role. Don't list him as an organizer or
  instructor in course materials.
- **Audience:** graduate students from NRES, Anthropology, EECB, Economics, agriculture, education
  and other programs. One regression-level
  statistics course is recommended but **not enforced**; assume no prior causal inference, philosophy or R.
- **Grading scale:** the UNR Graduate School requires C or better for graduate credit, so the scale's
  lowest passing grade is C (73); below that is F. No C− or D grades.
- **Final project:** individual. Each student builds a well-reasoned causal DAG of their own study system
  to support their thesis research: initial DAG around Week 5, revised through the semester, with a final
  presentation and write-up.

The repo has two jobs:

1. Working space for course documents (reading lists, assignments, planning notes).
2. Source for the **public course website on GitHub Pages**:
   https://kevintshoemaker.github.io/Causal-Inference/ (repo:
   `https://github.com/kevintshoemaker/Causal-Inference`, public).

## Current state (as of 2026-12-13)

- **To do: add a license (Kevin, 2026-12-13; note left from the NRES 470 thread).** Do here what was
  done in NRES 470 that day: CC BY-NC-SA 4.0 for text, figures made for the course and widgets; MIT
  for the R code. In `E:\GIT\NRES-470` see `LICENSE.md`, `_footer.html` (a footer notice on every
  page, attached through `output: html_document: includes: after_body` in `_site.yml`) and the
  "Reuse of course materials" section of the syllabus (`index.Rmd`). The license covers only the
  instructor's own work: third-party images need their own credits, and exams, keys and handouts
  are excluded. This course has had other contributors (see Connor's instructor notes below), so
  check with Kevin whose name goes on the copyright line. Not started in this repo.

- **The syllabus source is the website (Kevin, 2026-12-13), as in NRES 746 and NRES 470:**
  - `docs/index.Rmd` (home page) holds the syllabus text. Edit it by hand.
  - `docs/schedule.csv` holds the weekly schedule table, `docs/_readings.Rmd` the readings by week
    and suggested readings. `docs/schedule.Rmd` (Schedule page) builds its table from the CSV
    through `docs/_schedule.R` and pulls in the reading lists as a child file.
  - `syllabus/make_syllabus_pdf.R` knits the PDF syllabus, `docs/Syllabus.pdf` (the one to email),
    from all three: the home page with its schedule pointer replaced by the full table and reading
    lists. `build_site.py` runs it on every build.
  - So any syllabus change is: edit the sources, run `python build_site.py`, check the pages and
    PDF, then commit and push.
  - If Todd needs Word, render a one-off `.docx` from the sources and merge his changes back into
    the `.Rmd`/CSV by hand. Don't keep Word copies in the repo.
- **Retired Claude Docs:** the syllabus was drafted in a Claude Doc (Draft v5,
  https://claude.ai/artifact/QaQxtB6SDMe67wzjiWVZfG) until 2026-12-13; at the switch its text matched
  the website exactly (revision 214). It is retired: don't edit it. Its comment threads (e.g. on
  Connor's late weeks) are still readable there. The older v2 doc
  (https://claude.ai/artifact/FfbPf9nXA92B1aZifMCVPq) is also superseded.
- `syllabus/archive/` holds earlier versions: v1, v2 Markdown/Word and its build script, Connor's
  v3, the v4 PDF, the v5 Word export and the last PDF exported from the doc
  (`NRES701A_Syllabus_v5_DRAFT.pdf`). Connor's v1 and v3 drafts there are git-ignored (local only).
  Connor's v3 was built from v1, not v2, so diff v3 against v1 to see his real edits.
- The website home page has a "Syllabus (PDF)" line, plus the Schedule → "Syllabus (PDF)" menu
  entry. The PDF drops that line and links back to the website.
- Syllabus layout follows Kevin's NRES 470 syllabus (`syllabus/Syllabus_NRES_470.pdf`): a "Welcome to
  NRES 701A" title with a subtitle line, labeled contact lines (no table and no author byline), a
  meeting-time section, then bullet-list Prerequisites, Texts and Software, and "SLO 1." outcomes. The
  grading components are a % list, followed by a one-line grading scale.
- Contact lines list offices (Kevin: Fleischmann Agriculture 220e; Todd: Fleischmann Agriculture 217)
  and email, marked "(preferred contact)". Phone numbers were removed on purpose (2026-11-24); don't
  add them back. Todd prefers to edit in Word.
- UNR syllabus boilerplate comes verbatim from the Provost's **Fall 2026 syllabus template**, saved
  at `syllabus/syllabus-template-fall-2026.docx` (download requires a UNR NetID). Its University
  Policies statements: Academic Standards (UAM 6,502); Student Compliance with University Policies;
  Disability Services (seated-classroom version + third-party content sentence); Audio and Video
  Recording (student- and instructor-created); Maintaining a Safe Learning and Work Environment
  (Center for Civil Rights & Equal Access); Campus Closures or Delays; Academic Success Services;
  Mental Health Support; Veteran. The appendix has three sample AI statements; the course uses the "allowed for certain purposes
  and/or assignments" version, so each assignment's instructions must say which AI uses are allowed. Never paraphrase these
  or reuse v1's older text; when a newer template is released, update from it.
- `planning/` holds internal planning material. It is git-ignored and stays local. Contents:
  the 2026-11-20 meeting agenda PDF, `syllabus_v2_citation_notes.md`, `2026-11-23_email_drafts.md`,
  `2026-12-02_econ741_donovan_notes.md` with Pierce Donovan's ECON 741 syllabus PDF,
  `teaching_note_fixedX_endogeneity.md`, and `fan_li_sta640/` (reference slides and labs).
- Copyrighted readings and student submissions live outside the repo, in Kevin's Box folder (see
  Conventions).
- **What is public:** the repo is public and pushed to `main`. Tracked: `CLAUDE.md` (Kevin chose to
  track it on 2026-11-25, so everything written here is public), `docs/`, `build_site.py`,
  `.gitignore`, the root `index.html`/`.nojekyll`, and `syllabus/` (current PDF, NRES 470 layout
  reference, UNR template, and the archive minus Connor's drafts). Local only: `planning/`,
  `.claude/` and Connor's v1/v3 drafts. Never `git add -A` here; add paths by name.
- MyNevada listing (2026-11-23): NRES 701A section 1003, class number 30643, 2 units, in person,
  letter grade, capacity 15 (waitlist 999; easy to raise, so don't advertise the cap), 1/19/2027–5/4/2027, days/times and room TBA. On
  2026-11-23 it still showed the old title "Advanced Resource Management" and listed only Kevin as
  instructor. **Name change: complete in MyNevada as of 2026-12-02, according to Todd** (not checked
  on the listing itself, and it is not known whether Todd now shows as an instructor). Student-facing
  messages no longer need the old-name warning.
- Meeting time (confirmed 2026-11-25): **Tuesdays 1:30 to 3:30 PM**; room still TBD.
  Office hours are by appointment. Still open: the room.
- Enrollment (2026-12): Pierce Donovan's email congratulated Kevin on the class already being full
  and mentioned raising the cap. The current enrollment count and cap are not recorded here; ask
  Kevin before stating either.
- Enrollment permission (2026-11-30): Kevin, Todd and Connor agreed to drop the permission
  requirement, and Kevin believes he has changed the MyNevada setting so students can enroll
  without it (not yet confirmed by a student enrolling). Todd wants expectations and necessary
  background covered on the first day of class, or when students reach out. Todd also approved
  the schedule and sharing the announcement widely; Connor will share it with Anthropology.
- Schedule dates (from UNR's Spring 2027 academic calendar, unr.edu/admissions/records/academic-calendar):
  15 Tuesday meetings, Week 1 = Jan 19 through Week 15 = May 4 (final presentations). No class
  Mar 23 (spring break, Mar 20–28); the doc's schedule table has a spring-break row between Weeks 9
  and 10. Prep day May 5; finals week May 6–12 (the final write-up is due then).
- **Announcement email:** `planning/2026-11-23_email_drafts.md` holds Kevin's short version (he
  prefers it bare-bones; don't pad it), updated 2026-11-25 with the confirmed time and the draft
  website link (its MyNevada old-name note was removed on 2026-12-02, once the name change was done). It also holds the earlier note to Todd and Connor (sent;
  asked for feedback and their GitHub usernames). Kevin sends email himself from Outlook. On
  2026-11-25 Kevin sent Todd and Connor his (possibly) final version for a last check, proposing
  that Todd share it with NRES faculty/grads, Kevin with EECB/Geography, and Connor with Anthropology.
- **Website (live since 2026-11-23):** https://kevintshoemaker.github.io/Causal-Inference/. An
  R Markdown site in `docs/`, modeled at Kevin's request on his NRES 746 and NRES 470 sites (flatly
  theme, `_site.yml` navbar), not Quarto. Structure:
  - **Home** (`index.Rmd`): the syllabus, minus the schedule table and reading list, with a floating
    table of contents and a pointer to the Schedule page.
  - **Schedule** dropdown: "Course Schedule" (`schedule.Rmd`: the weekly table from `schedule.csv`,
    readings by week and suggested readings from `_readings.Rmd`) and "Syllabus (PDF)"
    (`Syllabus.pdf`).
  - **Lectures** dropdown: Weeks 1–13 by topic. Week 1 has its own page (`docs/week01.Rmd`,
    drafted 2026-12-13, not yet reviewed by Kevin); the rest point at placeholder sections of
    `docs/lectures.Rmd` (`lectures.html#weekN`). Give each week its own page as notes are written,
    then update `docs/_site.yml` and link the page from its section of `lectures.Rmd`. If week titles change in the syllabus, update `lectures.Rmd` and
    `_site.yml` by hand to match. **Before drafting Week 3 or Week 4 lecture notes, read
    `planning/teaching_note_fixedX_endogeneity.md`** (local only) and build its key message and worked
    example into them: predictors are random variables, and confounding means Cov(X, ε) ≠ 0.
  - **Resources** dropdown (added 2026-12-12): "DAG and notation conventions" (`conventions.Rmd`;
    see the conventions section below) and "Links".
  - **Links** (`Links.Rmd`, under Resources): software (dagitty, R/RStudio); free books and online texts (The Effect,
    Causal Inference: The Mixtape, A Primer to Causal Reasoning About a Complex World, the SEP entry
    on causation and manipulability, Statistical Rethinking, and Peng Ding's A First Course in
    Causal Inference, added 2026-12-10); Laura Dee's reading list; Stats Chats.
- **Hosting:** GitHub Pages serves `main` → `/docs` (Kevin set this on 2026-11-23; verified). The
  site lives in `docs/`, not the repo root as in NRES 746, so that internal files at the root are
  never rendered or served. The root `index.html` (a redirect to `docs/`) and root `.nojekyll` are
  leftovers from when Pages briefly served the root; they are unused and harmless. Publishing is just
  commit + push to `main`; Pages redeploys in about a minute. So far Kevin has had site updates he
  asked for pushed straight to `main`. The `gh` CLI is not installed; check the live site with
  `curl` or the browser instead.

## Build

Build the website with:

```
python build_site.py
```

It knits the PDF syllabus (`syllabus/make_syllabus_pdf.R` → `docs/Syllabus.pdf`), knits each
handout in `docs/handouts/*.Rmd` to a PDF beside it, then runs `rmarkdown::render_site("docs")`.
After a handout changes, copy its PDF to that week's Box folder by hand. To rebuild only the PDF, run `Rscript syllabus/make_syllabus_pdf.R`
from the repo root with `RSTUDIO_PANDOC` set (see Tools).

- All `.Rmd`, `.R`, `.csv`, `_site.yml`, `_footer.html` and `styles.css` files in `docs/` are
  hand-edited sources.
  Files starting with `_` (`_dag_svg.R`, `_schedule.R`, `_readings.Rmd`) are helpers that
  `render_site` doesn't render as pages.
- The rendered `.html`, `Syllabus.pdf` and `site_libs/` are committed (Pages serves them as-is;
  `docs/.nojekyll` turns Jekyll off).
- The PDF script finds the home page's `## Course schedule` section and swaps in the schedule, so
  keep that heading. It takes the PDF title, subtitle and term from the home page's YAML (`title`,
  `author`, `date`) and turns links to site pages into full URLs.
- The schedule table's column widths (on the page and in the PDF) come from the dash counts in the
  separator row in `docs/_schedule.R`. A CSV row with no Week (spring break) shows only its Topics.
- Links in `schedule.csv` to site files are written relative to `docs/` (e.g.
  `[handout](handouts/week01_handout.pdf)`); `schedule_table(base_url = ...)` makes them full
  addresses in the PDF syllabus.
- **Widgets follow the NRES 746 convention (Kevin, 2026-12-13):** each widget is a standalone
  HTML/JavaScript file in `docs/widgets/`, placed by an R chunk that calls
  `widget("name.html")` (`docs/_widget.R`, sourced in the page's setup chunk). Running that
  chunk in RStudio opens the widget in the Viewer. Never put a widget in a `{=html}` raw block.
  - A widget that needs simulated data gets it from the page's own R code:
    `widget("name.html", data = d)` writes `d` into the page as JSON and the widget reads
    `window.widgetData["name"]`, so the page's numbers and the widget always agree
    (see `week01.Rmd` and `widgets/tutoring.html`).
  - Scope each widget's CSS under a wrapper class (`w701...`) and prefix its element ids, so
    several widgets can share a page.
- Tools: R 4.5.1 at `C:\Program Files\R\R-4.5.1` with rmarkdown; the script points rmarkdown at
  RStudio's bundled pandoc 3.x because the pandoc on PATH is 1.17 (too old). Both paths are constants
  at the top of the script. The PDF needs LaTeX: MiKTeX's xelatex is installed.
- Preview locally with the `course-site` launch config (`.claude/launch.json`, port 8701), and check
  the pages in the browser before pushing.

## Course design principles

- **Light reading load:** at most 2 required readings a week, usually one framing piece and one
  applied paper. Only 4 *Book of Why* chapters are required (Intro, Ch. 1, 4, 7).
- **Emphasize reading and critiquing applied papers,** with ecology/conservation examples alongside
  anthropology/archaeology ones.
- **Draw examples from many fields (Kevin, 2026-12-13):** ecology and conservation, natural
  resources, anthropology and archaeology, economics, agriculture, education, and medicine. No
  student is from the School of Medicine, but medical examples are engaging and welcome. A topic
  doesn't need an example from every field; aim for a mix across each week's materials so every
  student sees their own field regularly.
- **"Causal claims in the wild" critique:** students find a paper that makes causal claims *without*
  formal causal methods and evaluate whether the claims hold up.
- **Weekly hands-on exercise:** problems solvable with pencil and paper; R is an optional extension.
- **Link every topic back to regression (Kevin, 2026-12-11).** Most students know regression, GLMs,
  GLMMs and model selection with likelihood and AIC, but not causal inference. Every lecture, exercise
  and set of notes should connect each new idea to that toolkit. Starting points:
  - DAGs and the back-door criterion: the DAG decides which covariates go in the model formula.
    Adding a collider or a mediator as a covariate can create bias instead of removing it.
  - Model selection: AIC ranks models by how well they predict, not by whether a coefficient has a
    causal meaning. The best-AIC model can give a biased effect estimate.
  - Confounding: a predictor correlated with the error term (see the next principle).
  - Mediation: products and sums of regression coefficients along paths.
  - SEM and path analysis: a system of linked regressions (e.g. piecewiseSEM fits each piece as a
    GLM or GLMM).
  - Instrumental variables: two-stage regression.
  - Unmeasured confounders and panel data: group-level fixed and random effects (and the
    "within-group" estimator) as ways to control for unmeasured group-level confounders.
  - Time series: autoregressive and lagged-predictor regressions.
- **Interactive widgets on the website (Kevin, 2026-12-11)** wherever one helps illustrate a point.
  Keep each one simple: one clear point and only the controls that point needs, with no extra
  sliders. GitHub Pages is static, so widgets must run in the browser (plain JavaScript or
  htmlwidgets such as plotly); Shiny needs a server and won't work there.
- **Teach early (Kevin, 2026-12-04): predictors are random variables, not fixed numbers.** Unlike the
  "fixed X" of a regression class, every variable in a causal model is random, so a predictor can be
  correlated with the error term (Cov(X, ε) ≠ 0: endogeneity, i.e. confounding). Introduce it in
  Week 3, define confounding with it in Week 4. **Distinguish error from residuals (Kevin,
  2026-12-12):** students know GLMs/GLMMs but have little calculus-based statistics (random
  variables, expectations), so they will confuse the error term (unobserved: Y minus its true causal
  mean) with fitted residuals. Least-squares residuals are uncorrelated with the predictors by
  construction, so residuals can never reveal confounding. For GLMs, say "associated with the
  unmeasured causes of Y" rather than "correlated with the error." Draft notes and a worked example:
  `planning/teaching_note_fixedX_endogeneity.md` (local only).
- The complexity, feedback and systems material (diversity–stability debate; M. Salmon 1978) is kept
  as two late-semester weeks. Connor dropped Flannery 1968 from Week 12 in v5 (2026-11-23) as a weak reading;
  v5 also dropped "archaeology/archaeologists" from the course description. Kevin kept both edits.

## Weekly class materials (Kevin, 2026-12-13)

Each weekly meeting gets four resources:

1. **Lecture page:** an `.Rmd` page on the public website.
2. **Student handout:** problems to work on individually and in groups, reinforcing the week's key
   concepts.
3. **Answer key** for the handout.
4. **Instructor guide:** helps Kevin and Todd manage the 2-hour meeting (timing, activities, paper
   discussion and its main discussion topics).

- **The time split is flexible.** How much of each meeting goes to lecture, activities and
  discussion varies week to week with the material. Plan each week around what makes sense for
  that week, not around a fixed template. The syllabus says the lecture is "usually 20 to 30
  minutes" and that the split varies by week (reworded 2026-12-13).
- **Kevin lectures by projecting the lecture page itself** (2026-12-13), as in NRES 746; there are
  no separate slides. Write each lecture page in short sections with figures and worked examples,
  readable on a projector and complete enough for students to review afterward.
- **Hidden "where to land" notes on lecture pages (Kevin, 2026-12-13; as in NRES 746):** right
  under each discussion question or in-page prompt, a ```` ```{asis, echo=FALSE} ```` chunk
  holds a *Land:* note with the points the discussion should reach. Kevin reads and edits
  them in the `.Rmd` when rewriting or judging a question, without opening the instructor
  guide; they never reach the HTML.
  - Never use `<!-- -->` comments for this: they end up in the public HTML source.
  - The `.Rmd` is in the public repo, so the notes can be found on GitHub. Keep answers that
    must stay private (handout keys) out of them.
  - The instructor guide keeps its own copy. When a question changes, update its hidden note
    and tell Kevin the guide needs the same change.
  - After a build, check that "Land:" does not appear in the page's HTML.
- **Answer keys and instructor guides live in the Box folder** (Kevin, 2026-12-13), the main home
  for materials that are not version-controlled. They are instructor-only: never put them under
  `docs/` or anywhere else tracked in this public repo.
- **Handouts live in both places** (Kevin, 2026-12-13): on the website, so students can print
  their own copy from a link on the main Schedule page, and in Box alongside that week's key and
  guide. The website copy is the source; the Box copy is a copy of the built PDF.
- **Handouts are posted publicly by default, before class** (Kevin, 2026-12-13). When an exercise
  depends on students not seeing something ahead of time (a prediction before a reveal, a planted
  error to find, information given out in stages), keep that part off the public handout: put the
  reveal in the instructor guide or lecture, or print the later part separately and keep it in Box.
- **Week 1 handout, claim-sorting exercise** (Kevin, 2026-12-13): groups sort about eight
  abstract-style claims that Claude writes (invented, so no citations to check, and the key can
  cover them), then each student places the causal question from their own research on the
  ladder. Students don't need to bring anything.
- **Week 1 lecture, worked example and widget** (Kevin, 2026-12-13): tutoring and test scores.
  Struggling students are sent to tutoring, so tutored students score lower in the observed data
  although tutoring helps. Simulated, following the "Simulating data from a DAG" conventions. The
  page gets one "seeing vs. doing" widget: a scatterplot with a single toggle between observing
  tutoring as it happened and assigning it ourselves. Confounding isn't named until Week 4.
- **Week 1 status (2026-12-13):** lecture page and handout drafted by Claude, built and copied
  to Box; Kevin said they look good. Not yet committed or pushed. Answer key and instructor
  guide drafted in Box (`week01_key.docx`, `week01_instructor_guide.docx`), not yet reviewed.
  Still to write: welcome email, pre-course survey. Open in the guide: who leads which part,
  and whether discussion sign-up starts at Week 3 with an instructor leading Week 2 (Claude's
  suggestion).
- **The Word files in Box are the working copies.** Claude drafts a key or guide in Markdown and
  converts it once with pandoc (RStudio's bundled copy). After that, Kevin and Todd edit the
  `.docx` directly, so read the current Word file before changing it and never regenerate it
  from an old draft.
- **Instructor guide layout** (as drafted for Week 1): goals, materials, a before-class
  checklist, a timed run sheet, what to cut if time runs short, lecture notes with questions
  students may ask, what to listen for during each handout part, discussion prompts with points
  to draw out, wrap-up, an after-class checklist and a notes section. Keys are written for
  students (they are posted on WebCampus), so the writing-style rules apply to them.
- **Before the first meeting** (Kevin, 2026-12-13): a welcome email about a week ahead asks
  students to read *Book of Why* Introduction and Ch. 1 if they can, but Week 1 is planned to work
  for students who haven't, and no reading response is due. The email also links the pre-course
  survey, done online and due the day before class, so Kevin and Todd see backgrounds first and
  can form mixed-discipline groups. Neither the email nor the survey is drafted yet.
- **In-class exercises are done without laptops or phones** (Kevin, 2026-12-13), so handouts
  carry no AI-use line. Phones come out only for the upload at the end; say so in the instructor
  guide. A week with an R or dagitty exercise needs laptops and its own instructions.
- **Collecting in-class exercises** (Kevin, 2026-12-13): students upload a photo of their
  completed handout to a weekly WebCampus assignment (complete/incomplete) and keep the paper.
  To keep this quick for students:
  - Each handout fits on one double-sided sheet, so it is two photos. This is a starting
    default, not a hard rule; Kevin may revisit it if it proves too restrictive. Ways to make
    room, in his order of preference: project figures and other reference material from the
    website instead of printing them on the handout; or have students write answers on separate
    paper and upload only their answers, not the instruction sheet. More than one upload link in
    a week is a last resort.
  - Every student writes on their own handout, even in group work.
  - The last two minutes of class are for uploading.
  - A student without a phone hands in the paper instead.
  - Optional R extensions are not uploaded or graded.
- **Folder and file names** (confirmed by Kevin, 2026-12-13):
  - Lecture page: `docs/weekNN.Rmd` (e.g. `week01.Rmd`).
  - Handout source: `docs/handouts/weekNN_handout.Rmd`, knitted to a PDF in the same folder,
    with the link in that week's row of `docs/schedule.csv`.
  - Box: `class-materials\weekNN\` holding `weekNN_handout.pdf`, `weekNN_key.docx` and
    `weekNN_instructor_guide.docx`. Create each week's folder when its first file is ready.
- **Keys and instructor guides are Word files** (Kevin, 2026-12-13), so Kevin and Todd can edit
  them in Box. **Keys are posted on WebCampus after each meeting**, never on the public website.

## Ideas to revisit (Connor's instructor notes from v3, 2026-11-23)

Kept here, not in student-facing materials. Connor never saw v2 before writing v3, so his v3 changes
reflect v1's structure.

- Reading lists he drew on: Laura Dee's Ecology Causal Inference readings
  (https://lauradee.github.io/EcologyCausalInference/readings.html) and a causal-AI course syllabus
  (https://www.causalai.net/cs4775_syllabus22f.pdf).
- Short (10-min) student presentations on papers they find that make implicit causal claims.
  Adopted in v4 as pair presentations for the "claims in the wild" critique.
- Core Book of Why chapters: Intro, Ch. 1 (ladder of causation), Ch. 4 (confounding), Ch. 7
  (do-calculus). Adopted.
- Best readings for building complex DAGs: Bulbulia 2024 Parts 1 and 2; Laubach et al. 2021 is also good.
- "Testing assumptions?" — a session on testing a DAG's assumptions against data.
- One class day on testing for and addressing missing or impossible-to-measure confounders.
- Fisher on smoking and lung cancer (found: Fisher 1958, "Lung cancer and cigarettes?", Nature
  182: 108; follow-up letter Nature 182: 596). Now in Week 4 (confounding and the smoking debate).
- Review DAGs and explain them in small groups.
- "Correctness" exercise: rerun the adjustment sets in the Arif & MacNeil paper. Adopted as a Week 4
  exercise.
- A written DAG review assignment.
- Student involvement is key: discussion of ideas, examples, and reviewing each other's work.
- Connor's early-weeks sequence (v3 Weeks 2–8): adopted on 2026-11-23 as a hybrid with v4's design
  weeks: 2 What is a cause (Woodward, Cheng 1997); 3 Causal models and graphs (Arif & MacNeil 2022,
  Bulbulia Pt 1); 4 Confounding and the smoking debate (BoW Ch. 4, Arif & MacNeil 2023, Fisher 1958);
  5 Back-door criterion and do-operator (BoW Ch. 7, McElreath Ch. 6; initial DAG due); 6 Two frameworks
  and mediation (Hernán 2019, Bulbulia Pt 2); 7 Experiments and quasi-experiments (Arif & Massey 2023,
  Butsic 2017); 8 Unmeasured confounders (Byrnes & Dee 2025 + Watson 2025 or Cardillo & Carranza 2025).
  Cut from required, still available: Glymour 2003, Holland 1986, W. Salmon 1982, Kimmel 2021,
  Laubach 2021, Dee et al. 2023, Ferraro 2009, Ferraro & Hanauer 2014.
- Still open: Connor's late weeks (v3 Weeks 11–14: networks week, Bateson, May, Tainter, Johansson);
  see the comment thread in the syllabus doc.

## Idea bank (Kevin)

Teaching ideas not yet built into the syllabus or lectures.

- **"Name the confounder" warm-up (2026-12-08):** a short exercise for the confounding section
  (Week 4). Give students a list of associations; for each, they name the most likely confounder.
  Example: ice cream sales and drownings, confounded by temperature (summer).
- **Week 9 tool: piecewiseSEM, with GAMs as an optional extension (Kevin, 2026-12-13).** Use the
  piecewiseSEM package (Lefcheck) for the Week 9 path-model exercise. Each arrow is a GLM or GLMM
  students already know. The model test is a set of d-separation checks, one per missing arrow
  (tying back to Weeks 3–5), and it has a d-separation-based AIC. Kevin hasn't used it yet.
  - GAMs: piecewiseSEM accepts mgcv `gam` fits. Not yet checked: how its d-separation tests
    handle smooth terms; check its vignette or source before teaching it. Shipley's separate
    pwSEM package is built on `mgcv::gam()`/`gamm4()`, uses GAMs in its d-separation tests, uses
    mgcv's default smoother settings, and allows random intercepts only.
  - Caveats to teach with GAMs:
    - A smooth arrow has no single coefficient: indirect effects are not products of
      coefficients, and standardized coefficients aren't defined. Compute effects as predicted
      differences or by simulation.
    - A linear test of a missing arrow can miss curved dependence, so a wrong model can pass;
      smooths help there but cost power at small n.
    - mgcv's p-values for smooths are approximate (the smoothing is estimated from the same data).
    - Watch for overfitting and concurvity.
  - Teaching point: back-door adjustment is nonparametric, so the DAG never assumed straight
    lines; linearity is an extra assumption of linear SEM.

## DAG and notation conventions (decided by Kevin, 2026-12-12)

The student-facing reference is the **"DAG and notation conventions" page**
(`docs/conventions.Rmd` → `conventions.html`, under the Resources menu). It is the source of truth;
use it in every lecture, exercise and widget, and update it if a convention changes. Each item
carries a tag with the week it is taught. Its diagrams come from `docs/_dag_svg.R` (`dag_svg()`),
which draws inline SVG in these conventions; reuse it for lecture-note DAGs.

- **Framework: DAGs and the do-operator are the home notation, with potential outcomes as a
  translation.** Todd may lean even harder on Pearl; Kevin wants to bridge the two frameworks.
  - Weeks 3–5: DAGs plus the do-operator, always contrasted with regression's E[Y | X].
  - Week 6 ("Two frameworks"): potential outcomes, with an explicit translation table, e.g.
    E[Y | do(X = x)] = E[Y(x)]; the back-door criterion holds for Z ⇒ Y(x) ⊥ X | Z (one direction only; the converse can fail); randomization ⇔
    cutting every arrow into X. Both from then on.
  - Week 7 onward (designs, IV, diff-in-diff, Pierce's guest lecture): estimands in
    potential-outcomes form, each assumption justified with a DAG (the Hernán & Robins *What If*
    hybrid).
  - Throughout: plain statistical notation (E, Var, Cov, ⊥, regression coefficients) is the bridge.
  - Potential outcomes are written Y(x) (not Y^x or Y_x). Teach the do-operator with the back-door
    and front-door criteria, not the full do-calculus. Single-world intervention graphs (SWIGs) are
    optional, late in the course at most.
- **Symbols:**
  - Observed (measured) variable: bare label, no shape.
  - Unmeasured variable: **circled** (solid by hand; solid or dashed in software), usually named U.
  - **"Latent" is reserved for the SEM sense**: a construct measured only through indicators or
    proxies (e.g. body condition → mass-to-length index), drawn circled with arrows to its
    indicators. An unmeasured cause such as a confounder is "unmeasured" or "unobserved".
  - **Box = conditioned on (adjusted for, selected on).** Flag the clash with SEM in Week 9, where
    rectangles mean "observed".
  - **Unmeasured common cause: an explicit circled U (X ← U → Y) through Week 8.** The dashed
    two-headed arc comes in Week 8 as declared shorthand, linked to SEM's correlated errors.
  - **Signed arrows (+/−): optional, never required.** Introduced in Week 4 for reasoning about the
    direction of bias (multiply signs along a back-door path), with the caveats that this assumes
    monotonic effects and doesn't apply to paths opened by conditioning on a collider. Reused for
    loop signs in Weeks 10–12. Unknown signs: "?" or blank; never guess.
  - **Effects that change direction (Kevin, 2026-12-13): ∩ (hump) or ∪ (U shape) on the arrow,**
    also optional, Week 4. They mark a hypothesized reversal (e.g. intermediate disturbance),
    warn that the sign rule doesn't apply on that path, and flag that a linear fit or linear
    d-separation test can miss the effect (fit a quadratic or GAM; see the Week 9 piecewiseSEM
    note). No symbol for "unknown, probably nonlinear": a plain arrow already claims nothing about
    shape (DAGs are nonparametric). Avoid ± (reads as "sign unknown"), ~ (clashes with R formulas)
    and drawn squiggles.
  - Layout: left to right; confounders above the X → Y line, mediators on it, colliders below.
  - Error terms left out unless the lesson needs them (drawn small, ε_Y → Y).
- **Feedback and time:** address the "but my system has feedback" worry early, in Week 3 when DAGs
  first appear, not only in Weeks 10–12. A feedback loop is unrolled over time into a time-indexed
  DAG (Prey_t → Predators_t+1, etc.); a looped "summary graph" is allowed only as a sketch. With a
  single snapshot, the system's past states (its trajectory) are unmeasured confounders
  (simultaneity). Students' project DAGs of dynamic systems should be time-indexed where feedback
  matters.
- **Simulating data from a DAG (Kevin, 2026-12-13);** full text in the "Simulating data from a DAG"
  section of `docs/conventions.Rmd`, with a worked example. Use it for every simulation, exercise
  and widget.
  - One line of code per node, in causal order, using only that node's parents plus its own
    noise. Independent noise per node; a shared unmeasured cause is an explicit U.
  - Every variable is random, exogenous ones included. A fixed value means an intervention
    (`X <- 1` is do(X = 1)); a randomized treatment is random but has no parents.
  - Each simulation names its estimand and gets the true value by intervening in the simulation
    (set X, keep the other draws), not from a coefficient.
  - Straight lines only for a first demo of an idea; otherwise GLM-type (link scale), saturating,
    threshold or ∩ shapes. Change one thing at a time: confounding and collider demos fit the
    right model form and leave interactions out.
  - Many replicate datasets to separate bias from noise; state n, set a seed, base R.
  - Names: `b_XY` = effect of X on Y, cause first, only for a single slope (say whether on Y's
    scale or the link scale); other shapes are a function `f_XY` with parameters named by role
    (`XY_peak`); interactions `b_XZ_Y`. SEM texts write outcome first (p_YX): flag in Week 9.
  - Interactions (Week 6, with Bulbulia Part 2): important for students; not drawn in the DAG
    (it's nonparametric and already allows them), written in Y's equation or as "X × Z" beside Y;
    never an arrow pointing at an arrow. Teach that effect modification is not confounding, that
    with an interaction the average effect depends on the population's distribution of Z, and that
    a confounder-modifier needs the interaction fitted and predictions averaged.
- Possible addition, not yet made: a one-page printable cheat sheet (the summary table plus the
  layout diagram) for in-class pencil-and-paper exercises. `docs/styles.css` has print rules (no
  navbar, floating contents or MathJax box), so any site page prints cleanly to PDF.

## Related course: ECON 741 (noted 2026-12-02)

Pierce Donovan (UNR Economics) teaches **ECON 741: Applied Econometrics** each fall and got in touch
after seeing the NRES 701A syllabus; Economics is sharing our course with its graduate students.
Full notes, his syllabus PDF and a draft reply are in `planning/2026-12-02_econ741_donovan_notes.md`
(local only).

- The courses complement each other. ECON 741 covers design-based estimation in depth (RCTs,
  regression/matching, instrumental variables, regression discontinuity, diff-in-diff), with one
  lecture on DAGs and replications in Stata; it requires ECON 441 or BADM 700. That is roughly our
  Week 7 expanded to a semester, so it is a natural follow-on for students who want the estimation
  toolkit.
- Candidate reading, **not yet adopted**: Donovan (2024), "Visualizing Causal Hypotheses in
  Environmental Econometrics," *Review of Environmental Economics and Policy* 18(2): 331–342. Kevin
  is reading it to judge the fit (Week 3 or Week 5, or suggested readings). Citation unverified.
- The planning notes also list environmental applied papers from his syllabus that could serve as
  Week 7 examples.
- **Guest lecture: confirmed for Week 13, Tuesday April 20, 2027** (Pierce's email, 2026-12-17;
  Synthesis: from DAG to study design). Pierce will give a talk on his own application of the
  front-door criterion, in a development economics setting, planned for about 90 minutes
  including discussion and a plug for ECON 741. That leaves about 30 minutes of the meeting.
  Added to the Week 13 row of `docs/schedule.csv` and the Week 13 entry in `docs/lectures.Rmd`
  on 2026-12-17; the exercise and the Siegel & Dee reading were left in place for Kevin to decide.
  - He will send a new draft of the paper over winter break; then decide whether it becomes the
    Week 13 reading (a working paper may not be public: post it on WebCampus, not the website,
    unless he says otherwise). The vultures paper is no longer the likely reading.
  - Students need the front-door criterion before his talk. As of 2026-12-17 no week of the
    schedule names it (Week 5 covers the back-door criterion); Kevin to decide where it goes.
- Pierce can make exceptions to the ECON 741 prerequisite for our students.
- Papers he recommended, **not yet adopted**: Frank & Sudarshan 2024 (vulture collapse in India and
  human mortality; diff-in-diff) and Assunção, Gandour & Rocha 2023 (Amazon deforestation
  enforcement, with cloud cover as an instrument; https://doi.org/10.1257/app.20200196). Both PDFs
  are in the Box readings folder. Also Blonz et al. 2025 (smart thermostats; instrumental variables).
- Kevin plans to add more materials, including open-source texts. These belong on the Links page
  (`docs/Links.Rmd`) or in the syllabus's suggested readings.

## Reference course: Fan Li's STA 640 (noted 2026-12-04)

Fan Li (Duke Statistical Science) posts the lecture slides and labs for **STA 640: Causal Inference**
at https://www2.stat.duke.edu/~fl35/CausalInferenceClass.html. Kevin rates the course highly; it
goes into far more detail than NRES 701A can (potential outcomes, propensity scores, sensitivity
analysis, instrumental variables, regression discontinuity, diff-in-diff, Bayesian causal inference).

- A local reference copy (19 lecture decks, 5 lab handouts, downloaded 2026-12-04) is in
  `planning/fan_li_sta640/`, with a `README.md` index. It is git-ignored; never commit or republish
  the files.
- **If any of this material is used, credit Fan Li and link to the website above.** The course page
  asks for proper acknowledgement when the material is used for teaching.
- The slides are updated periodically; check the website for newer versions.

## Conventions

- **Never commit copyrighted readings (PDFs) to this public repo.** They go on WebCampus. The website
  lists citations and links (DOIs, open-access versions) only.
- **Box folder for private material (Kevin, 2026-12-12):** `C:\Users\kshoemaker\Box\Causal-Inference`
  holds copyrighted readings (in `readings\`), will hold student submissions, and is the home for
  answer keys and instructor guides (see "Weekly class materials"). Save reading PDFs
  there, not in the repo. Nothing from it goes into the repo or onto the website.
- Anything under the website source is public. Keep student information, grades and internal planning
  notes out of published pages.
- Treat citations as unverified until someone has checked the DOI or journal page; see
  `planning/syllabus_v2_citation_notes.md` for what has and hasn't been checked.
- Write for a mixed audience (ecologists, anthropologists, archaeologists): define jargon, use plain
  language.
- Prefer Markdown/R Markdown (`.md`/`.Rmd`) over `.docx` as the source of new materials, so changes
  show in git diffs.

## Writing style (Kevin, 2026-12-13)

Applies to all student-facing prose: web pages, lecture notes, exercises, handouts. Readers quickly
spot text that sounds AI-generated and take it less seriously. Kevin edits the `.Rmd` files by
hand too; keep his wording when editing. The same rules are in the NRES 746 and NRES 470
CLAUDE.md files.

- **Stop when the content stops.** No closing line that restates the paragraph or sounds like a
  motto ("Plain statistical notation connects the two." "Confounding has to be argued from the
  DAG.").
- **People are the subject, not concepts.** "We adjust for rainfall", not "the DAG tells us",
  "notation connects" or "feedback breaks".
- **No "not X; it's Y" reframes** ("Feedback doesn't break the DAG; it tells us what to
  measure."). State the positive claim.
- **Don't announce what's coming:** no "X tells you two things:", "The answer is to…", "This is
  the hardest case:". Give the content.
- **No pointer sentences.** These are short sentences that only promise an explanation
  is coming: "The dot colors show why." "Here's the catch." "The figure tells the story."
  "That's where the DAG comes in." Delete the sentence and start with the explanation
  itself. If a figure or widget carries the point, tell the reader what to look at and what
  they will see: "Most of the tutored dots are orange: teachers sent the students who
  scored low last year." Two checks: the sentence can be deleted with nothing lost, or it
  ends on a bare "why", "how" or "what happens".
- **Links to other weeks and topics are where the AI sound piles up.** Week tags and tables
  already say when things are taught, so prose needs a week reference only when it helps the
  reader right then, and at most one per paragraph. Make it concrete ("In Week 6 we'll write
  the same quantity as E[Y(x)]"), not abstract ("we translate into potential outcomes from Week 6
  on"). Avoid connective metaphors: bridge, lens, toolkit, map, language, "builds on".
- **No rule-of-three lists for rhythm.** List as many items as there are; one good example often
  beats three quick ones.
- **Bold sparingly:** a term where it's defined, not a lead-in phrase on every bullet.
- **No em-dashes in text you write** (and no `--` in knitted `.Rmd`; pandoc makes it a dash). Use
  a comma, period, colon or parentheses. Dashes Kevin wrote stay, including the
  dashes between readings in `_readings.Rmd`.
- **Also avoid:** throat-clearing ("It's worth noting", "Furthermore"), hedging ("arguably", "in
  many ways"), and intensifiers ("exactly", "precisely", "genuinely") unless they do real work.
- **Read it aloud.** If Kevin wouldn't say it that way in class, rewrite it. Plain compound
  sentences are fine; strings of short punchy sentences aren't.
- **AI-use note (Kevin, 2026-12-13; adapted from NRES 746):** every page gets the footer in
  `docs/_footer.html` (box with `id="ai-use"`), included site-wide through `includes: after_body`
  in `docs/_site.yml`, so new pages get it automatically. It names Kevin rather than "I", since two
  instructors teach the course. Content pages (the conventions page, and each lecture page as it
  is written) also get a `[How this page was made](#ai-use)` line near the top; Home, Schedule
  and Links don't.

Example. Before: "We use DAGs and the do-operator as our main language, and translate into
potential outcomes from Week 6 on. Plain statistical notation connects the two." After: "Most of
this course uses DAGs and the do-operator. In Week 6 we add potential outcomes, the notation used
by most economists and epidemiologists, along with the translations below."
