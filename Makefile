open: all
	open reporte.pdf

all: tex pdf

pdf: abstract.txt referencias.yaml reporte/referencias.md reporte/glosario.md reporte/template.latex
	pandoc -o reporte.pdf -V lof -V biblio-title="Referencias" -V abstract="$(shell cat abstract.txt)" --template=reporte/template.latex --chapters -N --bibliography=referencias.yaml --csl=ieee.csl reporte/1_marcoteorico/*.md reporte/2_problema/*.md reporte/3_desarrollo/*.md reporte/4_cierre/*.md reporte/glosario.md reporte/referencias.md

tex: abstract.txt referencias.yaml reporte/referencias.md reporte/glosario.md reporte/template.latex
	pandoc -o reporte.tex -V lof -V biblio-title="Referencias" -V abstract="$(shell cat abstract.txt)" --template=reporte/template.latex --chapters -N --bibliography=referencias.yaml --csl=ieee.csl reporte/1_marcoteorico/*.md reporte/2_problema/*.md reporte/3_desarrollo/*.md reporte/4_cierre/*.md reporte/glosario.md reporte/referencias.md

paper: abstract.txt referencias.yaml reporte/referencias.md exec-template.latex
	pandoc -N -o paper.tex -V biblio-title="Referencias" -V abstract="$(shell cat abstract.txt)" --template=exec-template.latex --bibliography=referencias.yaml --csl=ieee.csl ejecutivo.mdown
	pandoc -N -o paper.pdf -V biblio-title="Referencias" -V abstract="$(shell cat abstract.txt)" --template=exec-template.latex --bibliography=referencias.yaml --csl=ieee.csl ejecutivo.mdown
## pandoc --toc --chapters -N --bibliography=referencias.yaml --csl=ieee.csl -o reporte.pdf "0. Introducción.md" "1. Fundamento científico.md" "2. Bioinformática.md" "3. Planteamiento del problema.md" "4. Aproximaciones previas.md" "5. Propuesta de solución.md" "6. Generación de predicciones de acoplamiento.md"
