.PHONY: all build check clean

all: check

# Packages are provided by TeX Live (see Dockerfile).
build:
	latexmk -pdf -Werror -halt-on-error -interaction=nonstopmode -file-line-error regimento.tex

check: build
	test -s regimento.pdf
	test -s regimento.log
	@if grep -E 'Overfull \\[hv]box' regimento.log; then echo "Avisos de formatação a revisar no PDF"; fi
	pdfinfo regimento.pdf
	pdftotext regimento.pdf - | grep -q 'Regimento Interno'

clean:
	latexmk -C regimento.tex
	rm -f regimento.synctex.gz
