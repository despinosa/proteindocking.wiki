open: all
	open reporte.pdf

modified: 2.\ Bioinformática.md 4.\ Aproximaciones\ previas.md 5.\ Propuesta\ de\ solución.md 6.\ Generación\ de\ predicciones\ de\ acoplamiento.md referencias.yaml
	pandoc --template=template.latex --bibliography=referencias.yaml --csl=ieee.csl -o reporte.pdf 2.\ Bioinformática.md 4.\ Aproximaciones\ previas.md 5.\ Propuesta\ de\ solución.md 6.\ Generación\ de\ predicciones\ de\ acoplamiento.md

all: 0.\ Introducción.md 1.\ Fundamento\ científico.md 2.\ Bioinformática.md 3.\ Planteamiento\ del\ problema.md 4.\ Aproximaciones\ previas.md 5.\ Propuesta\ de\ solución.md 6.\ Generación\ de\ predicciones\ de\ acoplamiento.md referencias.yaml
	pandoc --template=template.latex --bibliography=referencias.yaml --csl=ieee.csl -o reporte.pdf 0.\ Introducción.md 1.\ Fundamento\ científico.md 2.\ Bioinformática.md 3.\ Planteamiento\ del\ problema.md 4.\ Aproximaciones\ previas.md 5.\ Propuesta\ de\ solución.md 6.\ Generación\ de\ predicciones\ de\ acoplamiento.md
 
# pandoc --toc --chapters -N --bibliography=referencias.yaml --csl=ieee.csl -o reporte.pdf "0. Introducción.md" "1. Fundamento científico.md" "2. Bioinformática.md" "3. Planteamiento del problema.md" "4. Aproximaciones previas.md" "5. Propuesta de solución.md" "6. Generación de predicciones de acoplamiento.md"
