all:
	@find . -maxdepth 1 -name '*.tex' -exec sh -c 'pdflatex "$$1" && pdflatex "$$1"' _ {} \;

clean:
	rm -f *.aux *.log *.fls *.fdb_latexmk *.synctex.gz *.out

.PHONY: all clean
