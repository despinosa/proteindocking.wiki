open: all
	open reporte.pdf

all: 0.\ Introducción.md 1.\ Fundamento\ científico.md 2.\ Bioinformática.md 3.\ Planteamiento\ del\ problema.md 4.\ Aproximaciones\ previas.md 5.\ Propuesta\ de\ solución.md referencias.yaml
	pandoc --toc -N --bibliography=referencias.yaml --csl=ieee.csl -o reporte.pdf 0.\ Introducción.md 1.\ Fundamento\ científico.md 2.\ Bioinformática.md 3.\ Planteamiento\ del\ problema.md 4.\ Aproximaciones\ previas.md 5.\ Propuesta\ de\ solución.md
 
