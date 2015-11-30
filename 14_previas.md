# Aproximaciones previas
Los primeros sistemas realizados para el docking utilizaban la transformada rápida de Fourier para lograr un acercamiento eficiente a los posibles espacios acoplables [[@bajaj11]]. Por otro lado, otros han empleado el conocimiento bioquímico del proceso de acoplamiento para predecirlo; estos incluyen sistemas que implementaban algoritmos que utilizan la forma de las moléculas e información fisicoquímica [[@geppert10]].

El acoplamiento de biomoleculas actualmente se suele atacar como un problema de optimización. Se tienen dos estructuras, proteína y ligando, de las que busca la conformación más estable. Esto implica que su energía libre sea mínima. Así, se tiene una heurística intuitiva para la búsqueda de la configuración más estable.

## Simulación
La simulación por computadora consiste en programar las interacciones y características físicas que definen al sistema de acoplamiento. Se ha realizado tanto desde un enfoque clásico como desde uno cuántico. El más común es el primero. Se modelan diferentes potenciales entre las partículas y empleando electrostática y dinámica molecular se obtienen las posiciones de cada una por pasos de tiempo definido.



## Algoritmos evolutivos
Los algoritmos evolutivos sirven de apoyo en la búsqueda de un valor mínimo de una heurística en un espacio inmenso o infinito. Están usualmente inspirados en procesos biológicos.

En general se pueden observar dos clases de algoritmos evolutivos: los de individuo, que se centran en optimizar una solución única, y los de población, que trabajan con un conjunto de solucionesy operan sobre ellas hasta encontrar el óptimo deseado.

El uso de estas técnicas ha resultado en un avance significativo en sistemas de acoplamiento más rápidos en la obtención de resultados deseables.

### Recocido simulado
<<<<<<< HEAD
Es un método probabilístico utilizado para problemas de optimización global. Annealing es el proceso en el que la temperatura de una substancia fundida es reducida lentamente hasta que dicha substancia se cristaliza para convertirse en un solo cristal más grande. Una parte clave del proceso es la utilización de temperatura en la transición de líquido a sólido. El cristal perfecto que se obtiene al final corresponde al mínimo global de la energía libre. Annealing simulado es el proceso computacional que realiza lo mencionada para encontrar la óptima solución en problemas que tienen un número vasto de soluciones posibles. En este método el costo de la función es el de la energía libre y un parámetro de control corresponde a la temperatura. 
=======
Es un método probabilístico utilizado para problemas de optimización global. Recocido es el proceso en el que la temperatura de una substancia fundida es reducida lentamente hasta que dicha substancia se cristaliza para convertirse en un solo cristal más grande. Una parte clave del proceso es la utilización de temperatura en la transición de líquido a sólido. El cristal perfecto que se obtiene al final corresponde al mínimo global de la energía libre. Recocido simulado es el proceso computacional que realiza lo mencionado para encontrar la óptima solución en problemas que tienen un número vasto de soluciones posibles. En este método el costo de la función es el de la energía libre y un parámetro de control corresponde a la temperatura. 
>>>>>>> origin/master

En el problema de acoplamiento, el algoritmo empieza desde un estado aleatorio con una temperatura inicial. En cada paso, el ligando explora el espacio a conformar y se agrega un desplazamiento aleatorio pequeño en cada ángulo que puede conformar y se evalúa la energía, compuesta por diferentes interacciones de fuerzas intermoleculares entre la proteína y el ligando.

Para garantizar la solución mínima global, se necesitaría un infinito de variaciones en la temperatura [[@leach01]]. Esto se debe a que este algoritmo, similar a otros algoritmos evolutivos de individuo, suele encontrar puntos óptimos locales del problema a optimizar. Entonces, varias ejecuciones de dicho método pueden devolver diferentes conformaciones de energía baja de un complejo. [[@leach01]]


### Algoritmo genético
Estos algoritmos utilizan ideas basadas en el lenguaje de los genéticos en la naturaleza y evolución biológica. En el caso del problema del acoplamiento los cromosomas se definen con el comportamiento que puede tener un ligando con una proteína, basados en su traslación, orientación y conformación del ligando con respecto a la proteína [[@morris98]]. El estado del ligando corresponde con su genotipo, sus coordenadas atómicas corresponden con el fenotipo. Los valores de adaptación son las interacciones totales de las energías del ligando con la proteína, y esto es evaluado utilizando una función de energía.

Se realizan también funciones de evolución, como lo son el cruzamiento (crossover), la mutación y la selección, para poder dar a luz a la siguiente generación. Para mejorar la eficiencia de algunos algoritmos de este tipo se han empleado cruzamientos binarios y mutación binaria. También se han implementado áreas de búsqueda local para mejorar estos algoritmos.

Un problema muy común en los algoritmos genéticos es que al ejecutarse, después de varias generaciones los valores de de aptitud de sus poblaciones se quedan estancados en algún punto, normalmente no llegando la solución óptima global, a esto se le llama problema de convergencia prematura.[[@bakerea]]

#### Genotipo y fenotipo
El genotipo se refiere a la información genética que posee un organismo en particular, en forma de ADN [[@bajaj11]]. Normalmente el genoma de una especie incluye numerosas variaciones o polimorfismos en muchos de sus genes. El genotipado se usa para determinar qué variaciones específicas existen en el individuo. El genotipo, junto con factores ambientales que actúan sobre el ADN, determina las características del organismo, es decir, su fenotipo. De otro modo, el genotipo puede definirse como el conjunto de genes de un organismo y el fenotipo como el conjunto de rasgos de un organismo.

El espacio genotípico está definido por los operadores genéticos vistos (mutación y cruzamiento). El espacio fenotípico está definido directamente por el problema; en el caso del presente trabajo, por la función de energía que se busca minimizar.

#### Algoritmos genéticos Lamarckianos
Se llama así en honor a Jean-Baptiste de Lamarck y define que las características fenotípicas que se adquieren en la vida de un individuo pueden ser hereditarias. Esto quiere decir que se implementa un método de búsqueda local. En la vida de un individuo en la población puede haber movimientos que pueden ser transmitidos a sus descendientes, esta búsqueda local altera la codificación fenotípica del individuo.

#### Marco de trabajo de competición jerárquica justa (HFC)
Es un marco de trabajo utilizado en algoritmos genéticos, programación genética y otras formas de cómputo evolutivo, fue inspirado en principios de competición justa tomando en cuenta la organización jerárquica de la competición con diferentes niveles en sistemas biológicos y sociales, este modelo está compuesto por tres diferentes componentes interdependientes:
1. La organización jerárquica de individuos en relación a valores de aptitud establecidos, esto quiere decir que se establecen niveles de jerarquía acordes al valor de aptitud (fitness), en cada nivel de aptitudes puede haber una o más sub-poblaciones y estos niveles pueden forzar la migración entre individuos de las poblaciones dependiendo de su nivel de aptitud.
2. Fuente de material genético. En el nivel de aptitud menor se generará aleatoriamente nuevo material genético aleatoriamente.
3. Política de migración entre poblaciones. Este modelo requiere un flujo continuo del material genético entre los diferentes niveles de aptitud en la población, para eso hay que establecer métodos para poder migrar individuos a niveles superiores acorde a su nivel de aptitud.

#### Estructura de población en capas según edad (ALPS)
Los algoritmos genéticos con estructura de población en capas según edad (ALPS) son una mejoría de algoritmos evolutivos sostenibles enfocada a la robustez. Es decir, propone un mecanismo de garantizar mejores resultados a costa de menor rapidez. Una aproximación para mejorar la robustez consiste en la ejecución con diferentes valores iniciales, ignorando los óptimos locales donde hayan quedado las corridas menos valiosas. ALPS, en su lugar, ejecuta varias instancias del algoritmo, fragmentando la población en rangos de edad, y sólo reinicia una de ellas. Una de las características  mas llamativas en este algoritmo es que se pueden correr varias instancias del algoritmo de búsqueda en paralelo, ya que se dividen las poblaciones en capas acorde a su edad, podemos considerar cada capa como una instancia diferente para poder ejecutarlo en paralelo[[@hornby09]]. Podemos ver el esquema en la figura \ref{alps_1}. Cada capa de población tiene una edad máxima y no puede contener material genético que sea más viejo que la edad máxima, otra característica que podemos resaltar es que el algoritmo de búsqueda en una capa en específico puede utilizar materia genético de su población y de poblaciones más jóvenes, pero solamente puede reemplazar individuos de su propia población.


El algoritmo ALPS puede evitar el problema de convergencia en óptimos locales, comúnmente observado en muchos algoritmos genéticos, y realizar una convergencia en un óptimo global, esto debido a que se incrementa el número de mutaciones en la población total, ya que cada ciertos intervalos de tiempo, se proponen nuevas poblaciones en la primera capa de edad del algoritmo. La edad en el algoritmo se mide con qué tanto tiempo a estado la familia de material genotípico de un individuo en la población. Para calcular la edad de los descendientes que se generan en el proceso de mutación y cruzamiento, se toma la edad del pariente más viejo y se le suma 1. Con base en esto se van acomodando en las diferentes capas de edad los individuos. La diferencia crucial de este algoritmo con HFC es que ALPS utiliza la edad como atributo para competir y generar descendientes y HFC utiliza valores de aptitud, de esta manera en ALPS un individuo no se puede quedar en la población para siempre, a menos de que sea el óptimo global.

En la figura \ref{alps_plot} podemos ver una gráfica del rendimiento del algoritmo ALPS en comparación con un algoritmo evolutivo canónico y uno aplicando el modelo HFC, en el cual los niveles de aptitud se ajustan cada cierto número de generaciones. Se realizaron 15 pruebas, en cada prueba se evaluó 2 millones de veces. En la gráfica podemos ver el promedio de las evaluaciones acorde al mejor individuo de la población de cada algoritmo.


<<<<<<< HEAD
![Esquema de un sistema utilizando ALPS, con n capas y m individuos en cada población\label{alps_1}](img/alps.PNG)
=======
Dicho algoritmo puede evitar el problema de convergencia en óptimos locales, comúnmente observado en muchos algoritmos genéticos, y realizar una convergencia en un óptimo global, esto debido a que cada ciertos intervalos de tiempo, se proponen nuevas poblaciones en la primera capa de edad del algoritmo. La edad en el algoritmo se mide con qué tanto tiempo a estado la familia de material genotípico de un individuo en la población. Para calcular la edad de los descendientes que se generan en el proceso de mutación y cruzamiento, se toma la edad del pariente más viejo y se le suma 1. Con base en esto se van acomodando en las diferentes capas de edad los individuos.

![Esquema de un sistema utilizando ALPS, con n capas y m individuos en cada población](img/alps.PNG)
>>>>>>> origin/master

![Gráfica de comparación entre el algoritmo ALPS, algoritmo evolutivo estándar y HFC\label{alps_plot}](img/alps_plot.PNG)

## Estado del arte
### AutoDock y AutoDockX
El sistema AutoDock es uno de los más usados en el campo de acoplamiento molecular, ya que predice como las moléculas pequeñas se unen a otra molécula que tenga estructura tridimensional conocida [[@morris98]]. Este sistema utiliza tres diferentes algoritmos de búsqueda: simulated annealing (SA), algoritmo genético (GA) y algoritmo genético Lamarckiano (LGA). La desventaja con estos algoritmos es que están sujetos al problema de optimización local y debido a la naturaleza estocástica  de los algoritmos, para obtener resultados razonables en el sistema hay que correrlo múltiples veces, esto aumenta significativamente el tiempo computacional necesario 
para el acoplamiento.

<!-- Es por ello que se han propuesto algoritmos evolutivos sostenibles, que tienen una mayor capacidad de atacar el problema de convergencia prematura del que sufren los algoritmos evolutivos tradicionales. De esta manera se propone en AutoDockX un nuevo tipo de algoritmo genético, el algoritmo de Age-Layered Population Structure (ALPS) ya que con este algoritmo se puede medir el tiempo que ha estado el material genético evolucionando en alguna generación, de esta manera evitamos que el algoritmo se quede atorado una solución óptima local y pueda llegar o acercarse más a una solución óptima global [[@hornby09]], así como mejorar significativamente el tiempo computacional que toma en resolver el problema. -->


### FRODOCK
La herramienta FRODOCK (_Fast Rotational DOCKing_) es un software de acoplamiento desarrollado en Chancon lab, parte del Instituto de Química Física "Rocasolano" de España. Considera macromoléculas y ligandos rígidos. Su enfoque al problema es una búsqueda exhaustiva en seis dimensiones: tres de traslación y tres de rotación emplea proyecciones sobre una cuadrícula tridimensional y aproximaciones harmónicas esféricas del potencial electrostático, ofreciendo resultados en minutos, donde otras técnicas requieren varias horas. [[@garzon09]]

