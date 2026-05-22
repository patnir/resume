all:
	@find . -maxdepth 1 -name '*.tex' -exec sh -c 'pdflatex "$$1" && pdflatex "$$1"' _ {} \;
	@cp -f "Rahul Patni 5-2026.pdf" ~/foundingengineer/public/resume.pdf
	@find . -maxdepth 1 -name '*.pdf' -exec open -a Preview {} +

clean:
	rm -f *.aux *.log *.fls *.fdb_latexmk *.synctex.gz *.out

.PHONY: all clean
