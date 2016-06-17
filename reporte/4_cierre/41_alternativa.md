# Implementación alternativa: Búsqueda libre
El sistema presentado, como se detalla en el apartado \vref{iteraciuxf3n-1-generaciuxf3n-de-predicciones-de-acoplamiento-1}, recibe como entrada un archivo que describe un conjunto de cavidades a explorar con el formato que provee la herramienta auxiliar LISE (apartado \vref{lise}).

Para liberar la dependencia del archivo de cavidades, es factible extender el espacio de búsqueda de manera que el ligando explore la mayor parte del espacio tridimensional cercano a la proteína, sin necesidad de conocer _a priori_ la ubicación de las cavidades. Además de eliminar la dependencia de una entidad externa como es el servidor donde se aloja LISE, esto ahorraría el tiempo de espera del procesamiento de esta herramienta.

A modo de prueba de concepto se implementó tal versión alternativa del sistema. Para obtener una solución adecuada, dado el considerablemente mayor tamaño del espacio de búsqueda en este esquema, es claro que se requiere más tiempo de cómputo. Para esta aproximación es particularmente importante que el sistema trabaje en un sistema de archivos en memoria como se sugiere en el apartado \vref{detalles-tuxe9cnicos}. Algunos de los parámetros del algoritmo genético se tienen que cambiar respecto a los propuestos para un esquema de búsqueda acotada (apartado \vref{notas-de-implementaciuxf3n-2}). Los cambios realizados son los que siguen.

$\mathrm{gen}_\mathrm{max}$
  ~ 250.

$n_\mathrm{capas}$
  ~ 10.

$\mathrm{esq}_\mathrm{edad}$
  ~ Polinomial (apartado \vref{esquemas-de-edad}).

En la figura \ref{plot-libre} se puede ver la evolución del mejor individuo a lo largo de 250 generaciones. En la generación 113 parece estancarse en un óptimo local, pero en realidad vuelve a mejorar ligeramente en la 204. Sin embargo, el límite en la búsqueda de soluciones no basta para encontrar el resultado deseado, dibujado en color verde en la gráfica. Cabe mencionar que el tiempo de ejecución del algoritmo para esta prueba fue mayor a cinco horas.

![Gráfica de convergencia para el caso de prueba 3PTB con un esquema de búsqueda libre.\label{plot-libre}](img/pruebas/busqlibre_3ptb.jpg)
