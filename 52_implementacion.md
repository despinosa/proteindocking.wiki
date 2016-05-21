# Notas de implementación
Se ha descrito el proceso de investigación y de desarrollo software seguido para construir el sistema de predicción presentado en este trabajo. Sin embargo, algunos aspectos de implementación, considerados importantes por el equipo, quedan por detallar. A continuación se explica la toma de decisiones con mayor impacto en el producto final, así como algunas otras consideraciones para el óptimo desempeño del sistema.

## Problema de acoplamiento (módulo `docking`)
### Codificación del cromosoma
El problema de acoplamiento molecular se codifica en un arreglo de longitud 6.

Se construye una _ruleta_ de selección para determinar la cavidad a probar en una solución propuesta. También se definenlos límites superior e inferior de cada posición del arreglo.

`arr[0]`
  ~ Valor del tiro de la _ruleta_ de cavidades.

`arr[1:2]`
  ~ Ángulos de rotación del ligando.

`arr[3:5]`
  ~ Desfase del ligando en coordenadas esféricas respecto del centro de la cavidad.

### Función objetivo



## Algoritmo genético con ALPS (módulo `alps`)
### Selección


### Reemplazo



## Detalles técnicos
