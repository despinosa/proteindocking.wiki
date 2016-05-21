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

El sistema se distribuirá como un archivo .zip, el cual contendrá los archivos de código fuente y los archivos necesarios para el correcto funcionamiento del mismo. Dicho archivo se instalará como un plugin, haciendo uso de la herramienta auxiliar PyMOL. Los archivos necesarios son los siguientes:

1. Archivo em.mdp: Archivo de configuración que utilizará la herramienta auxiliar GROMACS, necesario para el cálculo de la energía libre.
2. Carpeta gromos54a7_atb_pd: Carpeta que contiene los archivos necesarios para hacer uso del campo de fuerza gromos54a7 que se necesita para calcular la energía al hacer uso de ligandos que se obtuvieron del sitio: https://atb.uq.edu.au/
3. Archivo elements.dat: Archivo necesario para hacer uso del campo de fuerza gromos54a7_atb_pd.
4. Archivo residuetypes.dat: Archivo necesario para hacer uso del campo de fuerza gromos54a7_atb_pd.
5. Archivo specbond.dat: Archivo necesario para hacer uso del campo de fuerza gromos54a7_atb_pd.
6. Archivo xlateat.dat: Archivo necesario para hacer uso del campo de fuerza gromos54a7_atb_pd.