# Implementación alternativa: Búsqueda libre
El sistema presentado, como se detalla en el apartado \vref{iteraciuxf3n-1-generaciuxf3n-de-predicciones-de-acoplamiento-1}, recibe como entrada un archivo que describe un conjunto de cavidades a explorar con el formato que provee la herramienta auxiliar LISE (apartado \vref{lise}).

Para liberar la dependencia del archivo de cavidades, es factible extender el espacio de búsqueda de manera que el ligando explore la mayor parte del espacio tridimensional cercano a la proteína, sin necesidad de conocer _a priori_ la ubicación de las cavidades. Además de eliminar la dependencia de una entidad externa como es el servidor donde se aloja LISE, esto ahorraría el tiempo de espera del procesamiento de esta herramienta.

Se implementó como prueba de concepto una versión alternativa del sistema que hace la búsqueda de esta manera. Para obtener una solución adecuada, evidentemente se requiere más tiempo de cómputo con una serie de parámetros diferentes a los propuestos para una búsqueda acotada.
