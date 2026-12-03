.PHONY: all local clean docker

SRC      := src/main.tex
OUTDIR   := build
PDF_OUT  := Muhammad_Argya_Vityasy_CV.pdf
JOBNAME  := $(basename $(PDF_OUT))
XELATEX  ?= xelatex

all: docker

local:
	mkdir -p $(OUTDIR)
	$(XELATEX) -output-directory=$(OUTDIR) -jobname=$(JOBNAME) $(SRC)
	$(XELATEX) -output-directory=$(OUTDIR) -jobname=$(JOBNAME) $(SRC)
	cp $(OUTDIR)/$(PDF_OUT) .

docker: $(SRC) src/settings.tex
	mkdir -p $(OUTDIR)
	docker run --rm -v "$(CURDIR):/workspace" -w /workspace texlive/texlive:latest \
		xelatex -output-directory=$(OUTDIR) -jobname=$(JOBNAME) $(SRC)
	docker run --rm -v "$(CURDIR):/workspace" -w /workspace texlive/texlive:latest \
		xelatex -output-directory=$(OUTDIR) -jobname=$(JOBNAME) $(SRC)
	cp $(OUTDIR)/$(PDF_OUT) .

clean:
	rm -rf $(OUTDIR) $(PDF_OUT)
