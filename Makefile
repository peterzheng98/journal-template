# =====================================================================
#  Makefile for the Nature submission LaTeX project
#  ---------------------------------------------------------------------
#  Common targets:
#      make            # build every PDF (main, supplementary, cover)
#      make main       # build main.pdf
#      make supp       # build supplementary.pdf
#      make cover      # build cover-letter.pdf
#      make watch      # rebuild main.pdf on every save (latexmk -pvc)
#      make diff OLD=v1.tex   # produce a latexdiff against OLD
#      make wordcount  # rough word count of main.tex via texcount
#      make bundle     # zip everything needed for submission
#      make clean      # remove LaTeX aux files
#      make distclean  # also remove final PDFs and the bundle
# =====================================================================

# ---------- Configuration --------------------------------------------
LATEXMK      ?= latexmk
LATEXMKFLAGS ?= -pdf -interaction=nonstopmode -halt-on-error -file-line-error
BIBTOOL      ?= bibtex
TEXCOUNT     ?= texcount
LATEXDIFF    ?= latexdiff

MAIN  := main
SUPP  := supplementary
COVER := cover-letter

DOCS  := $(MAIN) $(SUPP) $(COVER)
PDFS  := $(addsuffix .pdf,$(DOCS))

BUNDLE := submission.zip

# Optional: pass OLD=path/to/previous.tex to `make diff`
OLD ?=

# ---------- Default ---------------------------------------------------
.PHONY: all
all: $(PDFS)

# ---------- Convenience aliases --------------------------------------
.PHONY: main supp cover
main:  $(MAIN).pdf
supp:  $(SUPP).pdf
cover: $(COVER).pdf

# ---------- Build rules ----------------------------------------------
# Every .pdf depends on its .tex; main and supp also depend on the .bib.
$(MAIN).pdf:  $(MAIN).tex  references.bib
$(SUPP).pdf:  $(SUPP).tex  references.bib
$(COVER).pdf: $(COVER).tex

%.pdf: %.tex
	$(LATEXMK) $(LATEXMKFLAGS) $<

# ---------- Continuous preview ---------------------------------------
.PHONY: watch
watch: $(MAIN).tex
	$(LATEXMK) $(LATEXMKFLAGS) -pvc $(MAIN)

# ---------- latexdiff against a previous version ---------------------
# Usage:  make diff OLD=submitted/main.tex
.PHONY: diff
diff:
	@if [ -z "$(OLD)" ]; then \
		echo "Usage: make diff OLD=path/to/previous-main.tex"; exit 2; \
	fi
	$(LATEXDIFF) $(OLD) $(MAIN).tex > diff.tex
	$(LATEXMK) $(LATEXMKFLAGS) diff.tex
	@echo "Produced diff.pdf"

# ---------- Word count -----------------------------------------------
.PHONY: wordcount
wordcount:
	$(TEXCOUNT) -inc -sum -merge -q $(MAIN).tex

# ---------- Submission bundle ----------------------------------------
# Zip up the files a journal typically asks for: source, PDFs, figures.
.PHONY: bundle
bundle: $(PDFS)
	@rm -f $(BUNDLE)
	zip -r $(BUNDLE) \
		$(addsuffix .tex,$(DOCS)) \
		references.bib \
		$(PDFS) \
		$(wildcard figures/*) \
		README.md \
		-x '*.DS_Store'
	@echo "Wrote $(BUNDLE)"

# ---------- Cleanup --------------------------------------------------
.PHONY: clean distclean
clean:
	$(LATEXMK) -c $(addsuffix .tex,$(DOCS)) 2>/dev/null || true
	rm -f *.aux *.bbl *.bcf *.blg *.fdb_latexmk *.fls *.log *.out \
	      *.run.xml *.synctex.gz *.toc *.lof *.lot *.nav *.snm *.vrb \
	      *.spl *.brf diff.tex

distclean: clean
	rm -f $(PDFS) diff.pdf $(BUNDLE)
