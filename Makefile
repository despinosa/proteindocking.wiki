open: all
	open reporte.pdf

all: tex pdf

pdf: abstract.txt referencias.yaml reporte/referencias.md reporte/glosario.md reporte/template.tex
	pandoc -o reporte.pdf -V lof -V biblio-title="Referencias" -V abstract="$(shell cat abstract.txt)" --template=reporte/template.tex --chapters -N --bibliography=referencias.yaml --csl=ieee.csl reporte/1_marcoteorico/*.md reporte/2_problema/*.md reporte/3_desarrollo/*.md reporte/4_cierre/*.md reporte/glosario.md reporte/referencias.md

tex: abstract.txt referencias.yaml reporte/referencias.md reporte/glosario.md reporte/template.tex
	pandoc -o reporte.tex -V lof -V biblio-title="Referencias" -V abstract="$(shell cat abstract.txt)" --template=reporte/template.tex --chapters -N --bibliography=referencias.yaml --csl=ieee.csl reporte/1_marcoteorico/*.md reporte/2_problema/*.md reporte/3_desarrollo/*.md reporte/4_cierre/*.md reporte/glosario.md reporte/referencias.md

ejecutivo: abstract.txt referencias.yaml reporte/referencias.md papers/exec-template.tex
	pandoc -N -o ejecutivo.tex -V biblio-title="Referencias" -V abstract="$(shell cat abstract.txt)" --template=papers/exec-template.tex --bibliography=referencias.yaml --csl=ieee.csl papers/ejecutivo.mdown
	pandoc -N -o ejecutivo.pdf -V biblio-title="Referencias" -V abstract="$(shell cat abstract.txt)" --template=papers/exec-template.tex --bibliography=referencias.yaml --csl=ieee.csl papers/ejecutivo.mdown
## pandoc --toc --chapters -N --bibliography=referencias.yaml --csl=ieee.csl -o reporte.pdf "0. Introducción.md" "1. Fundamento científico.md" "2. Bioinformática.md" "3. Planteamiento del problema.md" "4. Aproximaciones previas.md" "5. Propuesta de solución.md" "6. Generación de predicciones de acoplamiento.md"

ccarla: abstract.txt referencias.yaml reporte/referencias.md papers/llncs-template.tex
	pandoc -N -o ccarla.tex -V institute="Laboratorio Transdisciplinario de Investigación en Sistemas Evolutivos de la Escuela Superior de Cómputo del Instituto Politécnico Nacional, Av. Juan de Dios Bátiz esq. Av. Miguel Othón de Mendizábal, Ciudad de México C.P. 07738, México \linebreak \email{\{jlrosas, rpalma\}@ipn.mx}" -V biblio-title="References" -V abstract="$(shell cat abstract-en.txt)" --template=papers/llncs-template.tex --bibliography=referencias.yaml --csl=ieee.csl papers/ccarla.mdown
	pandoc -N -o ccarla.pdf -V institute="Laboratorio Transdisciplinario de Investigación en Sistemas Evolutivos de la Escuela Superior de Cómputo del Instituto Politécnico Nacional, Av. Juan de Dios Bátiz esq. Av. Miguel Othón de Mendizábal, Ciudad de México C.P. 07738, México \linebreak \email{\{jlrosas, rpalma\}@ipn.mx}" -V biblio-title="References" -V abstract="$(shell cat abstract-en.txt)" --template=papers/llncs-template.tex --bibliography=referencias.yaml --csl=ieee.csl papers/ccarla.mdown

