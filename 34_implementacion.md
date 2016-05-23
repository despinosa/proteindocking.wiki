# Notas de implementación
Se ha descrito el proceso de investigación y de desarrollo software seguido para construir el sistema de predicción presentado en este trabajo. Sin embargo, algunos aspectos de implementación, considerados importantes por el equipo, quedan por detallar. A continuación se explica la toma de decisiones con mayor impacto en el producto final, así como algunas otras consideraciones para el óptimo desempeño del sistema.

## Problema de acoplamiento (módulo `docking`)
El módulo `docking` contiene la representación interna de un problema de acoplamiento, así como sus soluciones posibles y una interfaz a la herramienta auxiliar GROMACS.

Como se ha visto anteriormente, el problema de acoplamiento molecular suele verse como un problema de optimización exploratoria en un espacio de 5 dimensiones reales. Tres de ellas corresponden a una traslación de una molécula respecto a la otra, mientras que las otras dos a la rotación relativa que presentan respecto a un punto de referencia.

Para el sistema del presente trabajo se tiene como descripción del problema las estructuras atómicas de las moléculas a acoplar y una serie de cavidades de la proteína. Toda esta información se emplea en la representación del problema y su solución.

Las cavidades provistas por la herramienta auxiliar LISE contienen, además de las coordenadas de cada una, una distancia al átomo más cercano de la proteína y una puntuación de la cavidad. A partir de las puntuaciones de las cavidades se construye una ruleta de selección para determinar la cavidad a probar en una solución propuesta. La distancia al átomo más cercano se ocupa como distancia máxima al centro de la cavidad a la que se explorará por soluciones.

### Codificación del arreglo
El problema se codifica en un arreglo de 6 dimensiones reales, representadas como `float`, con precisión sencilla. El estándar de precisión sencilla es de 4 bytes, lo que daría un total de $(2^{32})^6 \approx 6.277 \cdot 10^{57}$ combinaciones posibles. Como se vio anteriormente, el algoritmo se probó con una versión de la función de Rastregin con exactamente la misma codificación con buenos resultados. Más importante, esta precisión permite explorar una amplia gama de posibles soluciones, a la vez que manitene el uso de memoria en apenas 24 bytes por individuo.

A pesar de tener una posición más que la codificación más intuitiva, esto permite una búsqueda más limitada a las posiciones más probables de tener una mejor solución. Debido a que esta posición se mapea a un conjunto pequeño de cavidades candidatas, en realidad las soluciones posibles se reducen a $n_{cavs} \cdot (2^{32})^5 \approx 1.461 \cdot 10^{48} n_\mathrm{cavs}$. A continuación se detalla lo que representa cada una de las posiciones.

`arr[0]`
  ~ Valor del tiro de la ruleta de cavidades. Los límites son de $(0, s)$, donde $s = \sum_{i=1}^{n_\mathrm{cavs}}\mathrm{obj}_\mathrm{LISE}(cav_i)$. Se ocupa para seleccionar una cavidad de la ruleta previamente creada.

`arr[1:2]`
  ~ Ángulos $\alpha$, $\beta$ de rotación del ligando. Los límites para ambos son de $(0, 2\pi)$.

`arr[3:5]`
  ~ Desfase del ligando en coordenadas esféricas ($r, \Theta y \Phi$, respectivamente) respecto del centro de la cavidad. Los límites son de $(0, 1)$ para $r$ y de $(0, 2\pi)$ para $\Theta$ y $\Phi$.


### Función objetivo
La función a ser minimizada en este problema es la energía potencial en el estado propuesto, como se ha mencionado, ya que el estado en que se da el acoplamiento en la naturaleza suele tener una energía mínima. En el presente trabajo esta energía se calcula mediante la herramienta auxiliar GROMACS, como se describe en el desarrollo de la segunda iteración.

Además se propone añadir un término a la función como sigue.

$$\mathrm{obj}(\mathrm{par}) = E_\mathrm{pot}(\mathrm{par}) + \frac{\exp(\pi \cdot \mathrm{desp}(\mathrm{par}))}{\mathrm{obj}_\mathrm{LISE}(\mathrm{par})}$$

Donde:

$\mathrm{obj}$
  ~ Función objetivo.

$\mathrm{par}$
  ~ Propuesta de par acoplado a evaluar.

$E_\mathrm{pot}$
  ~ Energía potencial calculada por GROMACS.

$\mathrm{desp}$
  ~ Desplazamiento respecto al centro de la cavidad elegida.

$\mathrm{obj}_\mathrm{LISE}$
  ~ Función objetivo de LISE para la cavidad elegida.

Se toma una exponencial del desplazamiento entre las moléculas para castigar propuestas muy alejadas y eliminar soluciones poco pertinentes rápidamente. Se pondera con el inverso de la función objetivo de LISE debido a que ésta es de un orden de magnitud similar ($\sim exp(15)$) y se desea darles una ligera ventaja a las cavidades preferidas por LISE.



## Algoritmo genético con ALPS (módulo `alps`)
El algoritmo genético se implementó en un módulo totalmente independiente `alps`. En él está toda la lógica del algoritmo, pero sin función objetivo a evaluar. Esta parte del proyecto es multihilos; como se observó anteriormente, cada capa de población ejecuta el algoritmo genético en un hilo sincronizado con los demás.

Como se revisó en la sección \ref{algoritmo-genuxe9tico}, en la ejecución del algoritmo genético existen diversos parámetros que deben ser variados según el problema para la obtención eficiente de los resultados deseados. Los principales parámetros que se consideraron en la implementación del presente trabajo son los siguientes.

$\mu$
  ~ Número de individuos en la población.

$\mathrm{tasa}_\mathrm{mutación}$
  ~ Tasa con la que se presentan mutaciones en la creación de una población nueva.

$\mathrm{tasa}_\mathrm{cruza}$
  ~ Proporción de la población que se genera a partir de la cruza de individuos.

$\mathrm{cond}_\mathrm{paro}$
  ~ Condición de paro del sistema.

$\mathrm{reemplazo}$
  ~ Función de reemplazo de la población al final de una iteración.

$\mathrm{cruza}$
  ~ Función de cruza.

$\mathrm{gen}_\mathrm{max}$
  ~ Límite de generaciones del algoritmo.

$n_\mathrm{capas}$
  ~ Numero de capas ALPS a ejecutar.

De los anteriores, a continuación se explican a mayor detalle los que, al parecer del equipo, constituyen una aportación más importante a la resolución del problema y la innovación en el ámbito de algoritmos evolutivos.

### Esquemas de edad
Se proponen, de acuerdo a la literatura [[@hornby09]], diversos esquemas para los límites de edad en cada capa. La importancia de estos es doble: según el esquema indicado se darán las migraciones entre capas; además, el valor del límite de cada capa se emplea para calcular el tamaño del torneo en cada capa y así, tener una presión variante como se menciona en la sección \ref{selecciuxf3n-1}. Las siguientes funciones se implementaron como generadores de Python; todas reciben un factor que multiplica a cada término de la sucesión.

+ Fibonacci
+ Lineal
+ Polinomial
+ Exponencial


### Selección
El método de selección implementado es el de torneo. Se eligió este métdodo por ser el de menor costo computacional y por la facilidad de ajustar la presión con sólo variar el tamaño del torneo.

Se optó por una presión diferente en cada capa, para generar mayor variedad en las primeras capas y una selección más elitista conforme se acerca a la útlima. Esto se consigue proponiendo un tiempo de _takeover_ (sección \ref{selecciuxf3n}) deseado en cada capa de edad de acuerdo a:

$$t_\mathit{takeover} = \frac{\mathrm{gen}_\mathrm{max}}{\mathrm{edad}_\mathrm{max}}^2$$

Donde:

$t_\mathit{takeover}$
  ~ Tiempo deseado de _takeover_.

$\mathrm{edad}_\mathrm{max}$
  ~ Límite de edad en la capa.

Y, a partir de esto, se obtiene el tamaño del torneo necesario como:

$$\mathrm{n}_\mathrm{torneo} = exp(\frac{\ln \mu + \ln(\ln \mu)}{t_\mathit{takeover}})$$

Con:

$n_\mathrm{torneo}$
  ~ Número de individos a seleccionar en cada torneo.


### Reemplazo
De los métodos de reemplazo definidos en la sección \ref{reemplazo}, se optó por el propuesto, $\lambda + q \mu$. Se ocupa el parámetro del algoritmo genético $\mathrm{taza}_\mathrm{cruza}$, que define la taza de cruza al crear una población nueva. Se toma que $q = 1 - \mathrm{taza}_\mathrm{cruza}$.



## Detalles técnicos
El sistema hace un uso intensivo de operaciones entrada/salida para comunicarse con la herramienta auxiliar GROMACS. Trabaja en el directorio temporal del sistema operativo, que puede ser modificado facilmente por el usuario. Se recomienda encarecidamente considerar el uso de un disco virtual en memoria RAM, como `tmpfs` en Linux/GNU o su equivalente. En el manual de usuario se detallan instrucciones de cómo configurar esto. Se aseguró que existen alternativas para los sistemas operativos Windows, OS X y Linux/GNU.

El sistema se distribuirá como un archivo _zip_, el cual contiene los archivos de código fuente, así como ciertos archivos necesarios para el correcto funcionamiento del mismo. Dicho archivo se instalará como un plugin, haciendo uso de la herramienta auxiliar PyMOL. Los archivos necesarios son los siguientes:

1. Archivo `em.mdp`: Archivo de configuración que utilizará la herramienta auxiliar GROMACS, necesario para el cálculo de la energía libre.

2. Carpeta `gromos54a7_atb_pd`: Carpeta que contiene los archivos necesarios para hacer uso del campo de fuerza `gromos54a7` modificado que se necesita para calcular la energía al hacer uso de ligandos obtenidos de la herramienta auxiliar ATB (sección \ref{atb}). <!-- https://atb.uq.edu.au/ -->

3. Archivo `elements.dat`: Archivo necesario para hacer uso del campo de fuerza `gromos54a7_atb_pd`.

4. Archivo `residuetypes.dat`: Archivo necesario para hacer uso del campo de fuerza `gromos54a7_atb_pd`.

5. Archivo `specbond.dat`: Archivo necesario para hacer uso del campo de fuerza `gromos54a7_atb_pd`.

6. Archivo `xlateat.dat`: Archivo necesario para hacer uso del campo de fuerza `gromos54a7_atb_pd`.
