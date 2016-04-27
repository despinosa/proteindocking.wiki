open: all
	open reporte.pdf

modified: 12_bioinformatica.md 14_arte.md 15_auxiliares.md 21_delimitacion.md 22_planeacion.md 23_analisis.md 31_generacion.md referencias.yaml
	pandoc --template=template.latex --chapters -V partial --bibliography=referencias.yaml --csl=ieee.csl -o reporte.pdf 01_introduccion.md 10_investigacion.md 14_arte.md 15_auxiliares.md 12_bioinformatica.md 20_solucion.md 21_delimitacion.md 22_planeacion.md 23_analisis.md 30_desarrollo.md 31_generacion.md

all: 01_introduccion.md 10_investigacion.md 11_fundamento.md 12_bioinformatica.md 13_problema.md 14_arte.md 15_auxiliares.md 20_solucion.md 21_delimitacion.md 22_planeacion.md 23_analisis.md 30_desarrollo.md 31_generacion.md 32_optimizacion.md 33_integracion.md 50_apendice.md 59_referencias.md referencias.yaml
	pandoc --template=template.latex --chapters --bibliography=referencias.yaml --csl=ieee.csl -o reporte.pdf 01_introduccion.md 10_investigacion.md 11_fundamento.md 12_bioinformatica.md 13_problema.md 14_arte.md 15_auxiliares.md 20_solucion.md 21_delimitacion.md 22_planeacion.md 23_analisis.md 30_desarrollo.md 31_generacion.md 32_optimizacion.md 33_integracion.md 50_apendice.md 59_referencias.md
 
# pandoc --toc --chapters -N --bibliography=referencias.yaml --csl=ieee.csl -o reporte.pdf "0. Introducción.md" "1. Fundamento científico.md" "2. Bioinformática.md" "3. Planteamiento del problema.md" "4. Aproximaciones previas.md" "5. Propuesta de solución.md" "6. Generación de predicciones de acoplamiento.md"
