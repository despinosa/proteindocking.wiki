# Trabajo a futuro
## Modos normales
La búsqueda de modos normales aumentaría bastante el espacio de búsqueda del algoritmo. Pero nos daría una conformación mucho mas cercana a la que ocurre en la naturaleza. Por lo tanto vemos importante agregar dicho cambio al proyecto en un futuro.

## Redescubrimiento de cavidades

En la experimentación destacó un caso de estudio en que el sistema no fue capaz de encontrar el acoplamiento esperado. Para éste y posiblemente otros problemas de acoplamiento, las cavidades identificadas por la herramienta auxiliar LISE no puedan ser las suficientes para reolver el problema. Por lo tanto nuestro algoritmo se debe de adaptar para que pueda crear nuevas posibles cavidades, de acuerdo al tamaño del ligando.

## Adaptación a una búsqueda libre

Para liberar la dependencia del archivo de cavidades, podemos extender nuestro espacio de búsqueda de manera que el ligando explorará la mayor parte del espacio tridimensional cercano a la proteína.

## Optimización de la función objetivo
El factor al cual sumamos la energía libre devuelta por GROMACS podemos modificarlo de manera que nuestro algoritmo pueda converger más rápidamente.
