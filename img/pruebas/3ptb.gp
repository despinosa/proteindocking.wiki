# coding: utf-8

set terminal png size 700,500 enhanced font 'Palatino, 11'

set output 'proms.png'
#set logscale y
set title 'Distribución de la puntuación de individuos durante la ejecución del sistema para el caso `proms`'
set xlabel 'Generación'
set ylabel 'Valor de función objetivo'
plot 'proms.dat' using 1:(-log($2)) title 'Datos experimentales'
