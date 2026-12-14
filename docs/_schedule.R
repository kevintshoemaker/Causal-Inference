# Builds the weekly schedule table from schedule.csv, for the Schedule page (schedule.Rmd)
# and the PDF syllabus (syllabus/make_syllabus_pdf.R). Edit the schedule in schedule.csv.
#
# schedule.csv columns: Week, Date, Title, Topics, Exercise, Reading, Due. Cells may contain
# Markdown (e.g. **bold** in Due). A row with no Week (spring break) shows its Topics only.

# Links to site files (e.g. [handout](handouts/week01_handout.pdf)) are written relative to
# docs/; the PDF syllabus passes the site address as base_url to make them full addresses.

schedule_table <- function(csv = "schedule.csv", base_url = "") {
  s <- read.csv(csv, colClasses = "character", na.strings = NULL, encoding = "UTF-8")
  s[] <- lapply(s, function(x) gsub("\\]\\((?!https?:)", paste0("](", base_url), x, perl = TRUE))
  week <- ifelse(nzchar(s$Week), paste0(s$Week, " (", s$Date, ")"), paste0("(", s$Date, ")"))
  topic <- ifelse(nzchar(s$Title), paste0("**", s$Title, "**"), "")
  topic <- trimws(paste(topic, s$Topics))
  topic <- ifelse(nzchar(s$Exercise), paste0(topic, " *Exercise:* ", s$Exercise), topic)
  # the dash counts in the separator row set the column widths
  c("| Week | Topic and in-class exercise | Required reading | Due |",
    "|---|-------------------------|-------------|----------|",
    paste("|", week, "|", topic, "|", s$Reading, "|", s$Due, "|"))
}
