# Trabajo a futuro
## Validación de la implementación con búsqueda libre
En el apartado \vref{implementaciuxf3n-alternativa-buxfasqueda-libre} se presenta una implementación alternativa que no restringe la búsqueda a un conjunto de cavidades dadas y en su lugar explora todo el espacio de soluciones. Debido a que éste no era el enfoque original del proyecto, esta implementación se realizó como prueba de concepto y no está refinada, ni se consiguió llegar al resultado esperado en el único caso probado.

Se recomienda verificar la validez de los resultados entregados por el sistema, así como definir si en general los tiempos de cálculo son aceptables. De no serlo, se sugiere ajustar los parámetros del algoritmo genético (apartados \vref{notas-de-implementaciuxf3n-1} y \vref{notas-de-implementaciuxf3n-1}) de acuerdo a la mayor difícultad del nuevo enfoque al problema. También puede ser necesario revisar la función objetivo como se sugiere en la sección \vref{optimizaciuxf3n-de-la-funciuxf3n-objetivo}.



## Redescubrimiento de cavidades
Durante la etapa de pruebas destacó un caso (apartado \vref{proteasa-del-vih-en-complejo-con-inhibidor}) en que el sistema no fue capaz de encontrar el acoplamiento esperado. Para éste y posiblemente otros problemas de acoplamiento, las cavidades identificadas por la herramienta auxiliar LISE no puedan ser las suficientes para resolver el problema. Por lo tanto, alternativamente a la sugerencia en el apartado \vref{validaciuxf3n-de-la-implementaciuxf3n-con-buxfasqueda-libre}), se recomienda adaptar el sistema para que pueda reconocer nuevas posibles cavidades de acuerdo al tamaño del ligando.

Se propone el siguiente algoritmo para la búsqueda de cavidades adicionales en casos como el probado en el apartado \vref{proteasa-del-vih-en-complejo-con-inhibidor}.

1. _Trazar_ todas las rectas posibles uniendo las cavidades.
2. Detectar si hay paso libre entre ellas, i.e. no hay ningún átomo a una distancia por definir de la recta.
    + Si hay paso libre, añadir una cavidad sobre la recta que las une, exactamente a la distancia media. Su puntuación será el promedio de las dos cavidades y su ocupancia tendría que ser definida por el algoritmo.
3. Volver al paso 1 hasta que se tenga el número de cavidades deseado.



## Modos normales
Los modos normales son patrones de movimiento libre en una molécula de la que se deriva la mayoría de sus variaciones naturales. La obtención y análisis de estos estados aumentaría bastante el espacio de búsqueda del algoritmo. Pero devolvería una conformación mucho más cercana a la que ocurre en la naturaleza. Por lo tanto se considera importante agregar dicho cambio al proyecto en un futuro.



## Optimización de la función objetivo
La función objetivo propuesta le da el mayor peso a la energía libre devuelta por la herramienta auxiliar GROMACS. Pero como se vio anteriormente (apartado \vref{funciuxf3n-objetivo}) se le agrega un término para considerar también la distancia al centro de la cavidad elegida. Este término adicional puede ser modificado o reemplazado con consideraciones adicionales sobre la física del problema como hidrofobicidad para llevar a una aproximación más cercana a la naturaleza.
