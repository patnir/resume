TEX = $(wildcard *.tex)
PDF = $(TEX:.tex=.pdf)

all: $(PDF)

%.pdf: %.tex
	pdflatex "$<"
	pdflatex "$<"

clean:
	rm -f *.aux *.log *.fls *.fdb_latexmk *.synctex.gz *.out

.PHONY: all clean
