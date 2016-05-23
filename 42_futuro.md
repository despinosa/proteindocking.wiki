# Trabajo a futuro
## Modos normales
Los modos normales son patrones de movimiento libre en una molécula de la que se deriva la mayoría de sus variaciones naturales. La obtención y análisis de estos estados aumentaría bastante el espacio de búsqueda del algoritmo. Pero devolvería una conformación mucho más cercana a la que ocurre en la naturaleza. Por lo tanto se considera importante agregar dicho cambio al proyecto en un futuro.



## Redescubrimiento de cavidades
En la experimentación destacó un caso de estudio (sección \ref{proteasa-del-vih-en-complejo-con-inhibidor}) en que el sistema no fue capaz de encontrar el acoplamiento esperado. Para éste y posiblemente otros problemas de acoplamiento, las cavidades identificadas por la herramienta auxiliar LISE no puedan ser las suficientes para resolver el problema. Por lo tanto el algoritmo debe adaptarse para que pueda crear nuevas posibles cavidades, de acuerdo al tamaño del ligando.

Se propone el siguiente algoritmo para la búsqueda de cavidades adicionales en casos como el probado en la sección \ref{proteasa-del-vih-en-complejo-con-inhibidor}.

1. _Trazar_ todas las rectas posibles uniendo las cavidades.
2. Detectar si hay paso libre entre ellas, i.e. no hay ningún átomo a una distancia por definir de la recta.
    + Si hay paso libre, añadir una cavidad sobre la recta que las une, exactamente a la distancia media. Su puntuación será el promedio de las dos cavidades y su ocupancia tendría que ser definida por el algoritmo.
3. Volver al paso 1 hasta que se tenga el número de cavidades deseado.



## Adaptación a una búsqueda libre
Para liberar la dependencia del archivo de cavidades, es factible extender nuestro espacio de búsqueda de manera que el ligando explore la mayor parte del espacio tridimensional cercano a la proteína, sin necesidad de conocer _a priori_ la ubicación de las cavidades. Además de eliminar la dependencia de una entidad externa como los servidores de LISE (sección \ref{lise}), esto ahorraría el tiempo de espera del procesamiento de esta herramienta.



## Optimización de la función objetivo
La función objetivo propuesta le da el mayor peso a la energía libre devuelta por la herramienta auxiliar GROMACS. Pero como se vio anteriormente (sección \ref{funciuxf3n-objetivo}) se le agrega un término para considerar también la distancia al centro de la cavidad elegida. Este término adicional puede ser modificado o reemplazado con consideraciones adicionales sobre la física del problema como hidrofobicidad para llevar a una aproximación más cercana a la naturaleza.
