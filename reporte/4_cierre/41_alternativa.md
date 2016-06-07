# Implementación alternativa: Búsqueda libre
El sistema presentado, como se detalla en el apartado \vref{iteraciuxf3n-1-generaciuxf3n-de-predicciones-de-acoplamiento-1}, recibe como entrada un archivo que describe un conjunto de cavidades a explorar con el formato que provee la herramienta auxiliar LISE (apartado \vref{lise}).

Para liberar la dependencia del archivo de cavidades, es factible extender el espacio de búsqueda de manera que el ligando explore la mayor parte del espacio tridimensional cercano a la proteína, sin necesidad de conocer _a priori_ la ubicación de las cavidades. Además de eliminar la dependencia de una entidad externa como es el servidor donde se aloja LISE, esto ahorraría el tiempo de espera del procesamiento de esta herramienta.

Se implementó como prueba de concepto una versión alternativa del sistema que hace la búsqueda de esta manera. Para obtener una solución adecuada, evidentemente se requiere más tiempo de cómputo con una serie de parámetros diferentes a los propuestos para una búsqueda acotada (apartado \vref{notas-de-implementaciuxf3n-2}). Los cambios realizados fueron los que siguen.

$\mathrm{gen}_\mathrm{max}$
  ~ 250.

$n_\mathrm{capas}$
  ~ 10.

Esquema de edad
  ~ Polinomial (apartado \vref{esquemas-de-edad}).

En la figura \ref{plot-libre} se puede ver la evolución del mejor individuo a lo largo de las 250 generaciones. A partir de la iteración 113 parece estancarse, pero vuelve a haber una variación en la iteración 204. Esto refleja el hecho de que durante toda la ejecución va variando, pero no le son suficientes las 250 iteraciones para alcanzar el resultado esperado, marcado en la línea verde. En esta ejecución el sistema tardó aproximadamente 5 horas y media.

!(Gráfica de convergencia para el caso de prueba 3PTB con un esquema de búsqueda libre.\label{plot-libre})[img/pruebas/busqlibre_3ptb.jpg]
