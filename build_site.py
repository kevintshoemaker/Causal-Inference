"""Build the course website in docs/ (an R Markdown site, like NRES 746 and NRES 470).

    python build_site.py

The syllabus source is the website itself (since 2026-12-13; before that it was a Claude Doc):
- docs/index.Rmd: the syllabus text (home page). Edit it by hand.
- docs/schedule.csv: the weekly schedule table, used by docs/schedule.Rmd and the PDF.
- docs/_readings.Rmd: readings by week and suggested readings, used by both as well.

Each run:
1. builds the PDF syllabus, docs/Syllabus.pdf, with syllabus/make_syllabus_pdf.R (needs LaTeX);
2. knits each student handout, docs/handouts/*.Rmd, to a PDF beside it;
3. renders the site with rmarkdown::render_site("docs").
"""
import subprocess
from pathlib import Path

ROOT = Path(__file__).resolve().parent
DOCS = ROOT / "docs"

# RStudio's bundled pandoc (the pandoc on PATH is 1.17, too old for rmarkdown's site templates)
PANDOC_DIR = Path(r"C:\Program Files\RStudio\resources\app\bin\quarto\bin\tools")
RSCRIPT = Path(r"C:\Program Files\R\R-4.5.1\bin\Rscript.exe")


def rscript(code):
    subprocess.run(
        [str(RSCRIPT), "-e", f"Sys.setenv(RSTUDIO_PANDOC='{PANDOC_DIR.as_posix()}'); {code}"],
        check=True, cwd=ROOT,
    )


def main():
    rscript("source('syllabus/make_syllabus_pdf.R')")
    for handout in sorted((DOCS / "handouts").glob("*.Rmd")):
        rscript(f"rmarkdown::render('{handout.as_posix()}', quiet = TRUE)")
    rscript(f"rmarkdown::render_site('{DOCS.as_posix()}')")


if __name__ == "__main__":
    main()
