open: all
	open reporte.pdf

all: abstract.tex 0.\ Introducción.md 1.\ Fundamento\ científico.md 2.\ Bioinformática.md 3.\ Planteamiento\ del\ problema.md 4.\ Aproximaciones\ previas.md 9.\ Referencias.md
	pandoc --toc -B abstract.tex -o reporte.pdf 0.\ Introducción.md 1.\ Fundamento\ científico.md 2.\ Bioinformática.md 3.\ Planteamiento\ del\ problema.md 4.\ Aproximaciones\ previas.md 9.\ Referencias.md
