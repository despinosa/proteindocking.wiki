open: all
	open reporte.pdf

all: abstract.tex 0.\ Introducción.md 1.\ Fundamento\ científico.md 2.\ Bioinformática.md 3.\ Planteamiento\ del\ problema.md 4.\ Aproximaciones\ previas.md referencias.yaml
	pandoc --toc -N --bibliography=referencias.yaml --csl=ieee.csl -B abstract.tex -o reporte.pdf 0.\ Introducción.md 1.\ Fundamento\ científico.md 2.\ Bioinformática.md 3.\ Planteamiento\ del\ problema.md 4.\ Aproximaciones\ previas.md
