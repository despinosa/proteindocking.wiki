# Planeación
El proyecto de software se lleva a cabo con base en una metodología ágil de desarrollo. El equipo de trabajo comparte la idea de dichas metodologías de valorar el software funcional y de calidad sobre la documentación extensiva, que en casos llega a ser excesiva [[@myass]]. Además, ya que el proyecto aspira a resolver un problema con muchas soluciones ya propuestas, pero ninguna definitiva, su valor será particularmente influido por el desempeño del algoritmo. Estas razones, aunadas al pequeño tamaño del equipo de trabajo, llevaron a la elección de una metodología ágil, a pesar de la relativamente larga duración del proyecto.

Se eligió el proceso de software de desarrollo rápido de aplicaciones (RAD por sus siglas en inglés). Este esquema contempla un contínuo seguimiento del diseño del software por parte del cliente, experto en el ámbito del proyecto. En este caso, la pericia en bioinformática de los directores del proyecto es invaluable para el buen fin del mismo. Las reuniones propuestas por el proceso para el diseño en conjunto del software permiten una decisión más informada y correcta del curso a tomar por el equipo de trabajo.

RAD comienza con una fase preliminar de planeación y análisis general del proyecto, llamada iteración 0, en que se identifican los requerimientos del software y se divide el sistema en módulos. Enseguida, se realiza una serie de iteraciones de diseño, implementación y prueba de cada uno de los módulos del sistema. Al final de cada iteración se tiene un módulo completo y funcional del software, junto con su documentación correspondiente. El presente proyecto de software se divide en tres módulos: el de generación de predicciones de acoplamiento (iteración 1), seguido por uno de valoración y optimización de las soluciones generadas (iteración 2) y finalizando con la integración del software con PyMOL y desarrollo de la interfaz de usuario (iteración 3).

## Delimitación de iteraciones
### Iteración 0: Estructuración de la solución propuesta
El proceso RAD contempla en la iteración 0 la planeación y análisis de la totalidad del proyecto. Debido a que el proyecto involucra conocimientos típicamente ajenos al área de ciencias de la computación, se incluye además una tarea de investigación acerca de desde las ciencias de donde surje el problema de acoplamiento, hasta el papel que juega la informática en su solución y el estado del arte.

El presente capítulo del reporte técnico del proyecto da fin a esta fase. Las iteraciones subsecuentes tendrán un mayor enfoque en la generación y pruebas de código que en la documentación.

### Iteración 1: Generación de predicciones de acoplamiento
El primer módulo del sistema abarca hasta la generación de una primer propuesta de predicción de acoplamiento. Se tienen que validar y analizar los archivos PDB, para obtener una representación interna de las moléculas. Una vez teniendo esta representación, se procede a una etapa de análisis previo al algoritmo de optimización. En la estructura de la proteína se buscan huecos apropiados para que se acoplara el ligando, según su tamaño. Para el ligando, por otro lado, se definen cuáles uniones entre átomos son flexibles y cuáles rígidas. Finalmente se define una codificación para toda esta información, de acuerdo a la representación empleada por el algoritmo de optimización y se proponen las primeras soluciones.

Comprende el requisito funcional de _carga_ en su totalidad y una primera etapa del de _acoplamiento_. Al término de esta iteración, se pueden cargar las moléculas a acoplar y obtener una primera predicción del acoplamiento en la representación interna del sistema.

### Iteración 2: Valoración y optimización de soluciones
El segundo módulo del sistema consiste en el algoritmo de optimización. Las soluciones generadas en la primer iteración se van modificando en un algoritmo evolutivo según los grados de libertad definidos. Se califican los candidatos de solución de acuerdo a una función que considere las interacciones entre átomos, minimizando la energía de la conformación. El algoritmo propuesto es uno genético con estructura de población en capas según edad.

Este módulo comprende el requisito funcional de _acoplamiento_ en su totalidad. Al término de esta iteración, se pueden cargar las moléculas a acoplar y obtener la mejor predicción del acoplamiento en la representación interna del sistema.

### Iteración 3: Integración con PyMOL e interfaz de usuario
El último módulo del sistema comprende toda la interacción con el usuario. El algoritmo desarrollado se integra para funcionar dentro de PyMOL como una característica añadida. También se agrega una interfaz para obtener un archivo de estructura PDB a partir de la representación interna del complejo acoplado.

Este módulo comprende el resto de los requisitos funcionales, es decir _vista de progreso_, _visualización_ y _almacenamiento_. Al término de esta iteración, se pueden cargar las moléculas a acoplar, solicitar la predicción del acoplamiento, ver el progreso de la predicción. Una vez finalizado, se puede visualizar el complejo acoplado en 3D o bien, almacenar la estructura del complejo en disco. Todo esto se realiza dentro de la aplicación PyMOL.



## Línea de tiempo
Las actividades a realizar en el marco del proyecto de software se planifican como se muestra en la tabla.

+------------------------------------------------------------+------------------------------------------------------------+
| Actividades                                                | Fecha                                                      |
+============================================================+============================================================+
|  + Investigación documental                                |  + 21 de Septiembre al 2 de Octubre del 2015               |
|     - Fundamento científico                                |                                                            |
|     - Bioinformática                                       |                                                            |
|     - Aproximaciones previas                               |                                                            |
+------------------------------------------------------------+------------------------------------------------------------+
|  + Propuesta de solución                                   |  + 5 de Octubre al 23 de Octubre del 2015                  |
|     - Delimitación del proyecto                            |     - 5 al 9 de Octubre                                    |
|     - Planeación                                           |     - 12 al 21 de Octubre                                  |
|     - Análisis                                             |     - 19 al 23 de Octubre                                  |
+------------------------------------------------------------+------------------------------------------------------------+
|  + Iteración 1: Generacion de predicciones de acoplamiento |  + 19 de Octubre al 4 de Diciembre del 2015                |
|     - Diseño                                               |     - 19 de Octubre al 13 de Noviembre                     |
|     - Implementación                                       |     - 16 de Noviembre al 4 de Diciembre                    |
|     - Pruebas                                              |     - 30 de Noviembre al 4 de Diciembre                    |
+------------------------------------------------------------+------------------------------------------------------------+



## Comunicación
A lo largo de la primera fase del desarrollo del proyecto (Trabajo Terminal I), hay varias citas programadas con la M. en C. Nancy Ocotitla Rojas, profesora asignada al seguimiento de éste.

+----------+-------------------------+----------------------------------------------+
| Revisión | Fecha                   | Entregables                                  |
+==========+=========================+==============================================+
|    1     | 12 de octubre de 2015   | + Avance de reporte de investigación         |
+----------+-------------------------+----------------------------------------------+
|          |                         | + Reporte de investigación                   |
|    2     | 23 de octubre de 2015   | + Revisión de planeación                     |
|          |                         | + Análisis del proyecto                      |
+----------+-------------------------+----------------------------------------------+
|    3     | 6 de noviembre de 2015  | + Avance de diseño de la iteración 1         |
+----------+-------------------------+----------------------------------------------+
|    4     | 20 de noviembre de 2015 | + Diseño de la iteración 1                   |
+----------+-------------------------+----------------------------------------------+
|    5     | 4 de diciembre de 2015  | + Avance de implementación de la iteración 1 |
+----------+-------------------------+----------------------------------------------+

En diciembre de 2015 se defiende una entrega parcial del proyecto, de acuerdo a lo previsto en el cronograma y a reserva de cambios. La entrega final del proyecto se presenta en mayo de 2016.



## Documentación
### Documentación técnica
Se entrega este reporte técnico comprendiendo todos las fases del proceso de software del proyecto, así como la investigación previa.

### Documentación para usuario final
Se adjunta una guía para el usuario final que detalle el uso correcto del proyecto.

