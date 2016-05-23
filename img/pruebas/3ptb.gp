# coding: utf-8

set terminal png size 700,500 enhanced font 'Palatino, 11'

set output '3ptb.png'
#set logscale y
set title 'Distribución de la puntuación de individuos durante la ejecución del sistema para el caso `3ptb`'
set xlabel 'Generación'
set ylabel 'Valor de función objetivo'
plot '3ptb.dat' using 1:($2) title 'Datos experimentales'
