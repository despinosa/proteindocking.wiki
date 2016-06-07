# Implementación alternativa: Búsqueda libre
El sistema presentado, como se detalla en el apartado \vref{iteraciuxf3n-1-generaciuxf3n-de-predicciones-de-acoplamiento-1}, recibe como entrada un archivo que describe un conjunto de cavidades a explorar con el formato que provee la herramienta auxiliar LISE (apartado \vref{lise}).

Para liberar la dependencia del archivo de cavidades, es factible extender el espacio de búsqueda de manera que el ligando explore la mayor parte del espacio tridimensional cercano a la proteína, sin necesidad de conocer _a priori_ la ubicación de las cavidades. Además de eliminar la dependencia de una entidad externa como es el servidor donde se aloja LISE, esto ahorraría el tiempo de espera del procesamiento de esta herramienta.

Se implementó como prueba de concepto una versión alternativa del sistema que hace la búsqueda de esta manera. Para obtener una solución adecuada, evidentemente se requiere más tiempo de cómputo con una serie de parámetros diferentes a los propuestos para una búsqueda acotada (apartado \vref{notas-de-implementaciuxf3n-2}). Los cambios realizados fueron los que siguen.

$\mathrm{gen}_\mathrm{max}$
  ~ Establecida en 250 en lugar de 25.

$n_\mathrm{capas}$
  ~ Establecida en 10 capas, de 4.

Esquema de edad
  ~ Polinomial en lugar de Fibonacci (apartado \vref{esquemas-de-edad}).

En la figura \ref{plot-libre} se puede ver la evolución del mejor individuo a lo largo de 20 generaciones. Alrededor de la generación 13 se llega al resultado deseado, ya que converge a la estructura como ocurre en la naturaleza.

!(Gráfica de convergencia para el caso de prueba 3PTB con un esquema de búsqueda libre.\label{plot-libre})[img/pruebas/busqlibre_3ptb.jpg]
