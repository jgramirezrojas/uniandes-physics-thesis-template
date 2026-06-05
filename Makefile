# Makefile for compiling the Uniandes Physics Thesis Template

# Executables
LATEXMK = latexmk
XELATEX = xelatex
BIBTEX = bibtex
BIBER = biber

# Main target file (without extension)
MAIN = main

.PHONY: all clean xelatex pdflatex

# Default target: compile using latexmk with xelatex (highly recommended)
all: xelatex

# Compile using latexmk and xelatex (auto detects biber/bibtex and re-runs as needed)
xelatex:
	@echo "Compiling with XeLaTeX using latexmk..."
	$(LATEXMK) -pdfxe -use-make $(MAIN).tex

# Compile using latexmk and pdfLaTeX (fallback)
pdflatex:
	@echo "Compiling with pdfLaTeX using latexmk..."
	$(LATEXMK) -pdf -use-make $(MAIN).tex

# Traditional compilation manual steps (in case latexmk is not installed)
manual_xelatex:
	$(XELATEX) $(MAIN)
	$(BIBER) $(MAIN) || $(BIBTEX) $(MAIN)
	$(XELATEX) $(MAIN)
	$(XELATEX) $(MAIN)

manual_pdflatex:
	pdflatex $(MAIN)
	$(BIBER) $(MAIN) || $(BIBTEX) $(MAIN)
	pdflatex $(MAIN)
	pdflatex $(MAIN)

# Clean up auxiliary files
clean:
	@echo "Cleaning auxiliary compilation files..."
	$(LATEXMK) -C
	rm -f *.aux *.bbl *.blg *.log *.out *.toc *.lof *.lot *.run.xml *.bcf *-blx.bib
	rm -f frontmatter/*.aux chapters/*.aux appendices/*.aux
