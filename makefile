# Prefer tectonic (self-contained); fall back to pdflatex if available.
TECTONIC := $(shell command -v tectonic 2>/dev/null)
PDFLATEX := $(shell command -v pdflatex 2>/dev/null)

.PHONY: all resume cv clean

all: resume cv

resume: gabriel-ochoa-resume.pdf

cv: gabriel-ochoa-cv.pdf

gabriel-ochoa-resume.pdf: gabriel-ochoa-resume.tex resume.sty
ifdef TECTONIC
	tectonic gabriel-ochoa-resume.tex
else ifdef PDFLATEX
	pdflatex gabriel-ochoa-resume.tex
else
	$(error Need tectonic or pdflatex. Install with: brew install tectonic)
endif

gabriel-ochoa-cv.pdf: gabriel-ochoa-cv.tex resume.sty
ifdef TECTONIC
	tectonic gabriel-ochoa-cv.tex
else ifdef PDFLATEX
	pdflatex gabriel-ochoa-cv.tex
else
	$(error Need tectonic or pdflatex. Install with: brew install tectonic)
endif

clean:
	rm -f *.aux *.log *.out
