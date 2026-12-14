# Builds the PDF syllabus, docs/Syllabus.pdf, from the website sources:
#   docs/index.Rmd      the syllabus text (the master copy)
#   docs/schedule.csv   the weekly schedule table (via docs/_schedule.R)
#   docs/_readings.Rmd  readings by week and suggested readings
# The PDF is the home page with its "Course schedule" pointer replaced by the full schedule
# and reading lists. Run from the repo root (build_site.py runs it):
#   Rscript syllabus/make_syllabus_pdf.R
# Needs LaTeX (MiKTeX or TinyTeX) and pandoc 2 or later (set RSTUDIO_PANDOC).

site_url <- "https://kevintshoemaker.github.io/Causal-Inference/"
docs <- normalizePath("docs", winslash = "/")

lines <- readLines(file.path(docs, "index.Rmd"), encoding = "UTF-8")

# drop the YAML header and HTML comments
yaml_end <- which(lines == "---")[2]
body <- lines[(yaml_end + 1):length(lines)]
body <- body[!grepl("^<!--.*-->$", body)]

# drop the "Syllabus (PDF)" line and the line break that led into it
pdf_line <- grep("^\\*\\*Syllabus \\(PDF\\):\\*\\*", body)
if (length(pdf_line)) {
  body[pdf_line - 1] <- sub("\\\\$", "", body[pdf_line - 1])
  body <- body[-pdf_line]
}

# replace the "Course schedule" section (a pointer to the Schedule page) with the schedule
# itself: the intro paragraph from schedule.Rmd, the table and the reading lists
sched <- readLines(file.path(docs, "schedule.Rmd"), encoding = "UTF-8")
intro <- grep("^Reading should be completed", sched, value = TRUE)
start <- grep("^## Course schedule", body)
end <- grep("^## ", body)
end <- end[end > start][1] - 1
schedule_section <- c(
  "## Course schedule", "",
  intro, "",
  "```{r schedule-table, echo = FALSE, results = 'asis'}",
  sprintf('source("%s/_schedule.R")', docs),
  sprintf('cat(schedule_table("%s/schedule.csv", base_url = "%s"), sep = "\\n")', docs, site_url),
  "```", "",
  sprintf("```{r readings, child = '%s/_readings.Rmd'}", docs),
  "```", "")
body <- c(body[1:(start - 1)], schedule_section, body[(end + 1):length(body)])

# links to other pages of the site must be full addresses in a PDF
body <- gsub("\\]\\(([A-Za-z0-9_]+\\.html)\\)", paste0("](", site_url, "\\1)"), body)

title <- sub('^title: *"(.*)"$', "\\1", grep("^title:", lines, value = TRUE)[1])
subtitle <- sub('^author: *"(.*)"$', "\\1", grep("^author:", lines, value = TRUE)[1])
term <- sub('^date: *"(.*)"$', "\\1", grep("^date:", lines, value = TRUE)[1])

header <- c(
  "---",
  sprintf('title: "%s"', title),
  sprintf('subtitle: "%s, %s (draft syllabus)"', subtitle, term),
  "output:",
  "  pdf_document:",
  "    latex_engine: xelatex",
  "geometry: margin=1in",
  "fontsize: 11pt",
  "colorlinks: true",
  "---",
  "",
  paste0("*The current version of this syllabus is on the course website, <", site_url, ">.*"),
  ""
)

tmp <- file.path(tempdir(), "syllabus_pdf.Rmd")
writeLines(enc2utf8(c(header, body)), tmp, useBytes = TRUE)

rmarkdown::render(tmp, output_file = "Syllabus.pdf", output_dir = docs, quiet = TRUE)
