# Estado del arte
Los primeros sistemas realizados para el acoplamiento utilizaban la transformada rápida de Fourier para lograr un acercamiento eficiente a los posibles espacios acoplables [[@bajaj11]]. Por otro lado, otros han empleado el conocimiento bioquímico del proceso de acoplamiento para predecirlo; estos incluyen sistemas que implementaban algoritmos que utilizan la forma de las moléculas e información fisicoquímica [[@geppert10]].

El acoplamiento de biomoleculas actualmente se suele atacar como un problema de optimización. Se tienen dos estructuras, proteína y ligando, de las que busca la conformación más estable. Esto implica que su energía libre sea mínima. Así, se tiene una heurística intuitiva para la búsqueda de la configuración más estable.

## Simulación
La simulación por computadora consiste en programar las interacciones y características físicas que definen al sistema de acoplamiento. Se ha realizado tanto desde un enfoque clásico como desde uno cuántico. El más común es el primero. Se modelan diferentes potenciales entre las partículas y empleando electrostática y dinámica molecular se obtienen las posiciones de cada una por pasos de tiempo definido.



## Algoritmos evolutivos
Los algoritmos evolutivos sirven de apoyo en la búsqueda de un valor mínimo de una heurística en un espacio inmenso o infinito. Están usualmente inspirados en procesos biológicos.

En general se pueden observar dos clases de algoritmos evolutivos: los de individuo, que se centran en optimizar una solución única, y los de población, que trabajan con un conjunto de soluciones y operan sobre ellas hasta encontrar el óptimo deseado.

El uso de estas técnicas ha resultado en un avance significativo en sistemas de acoplamiento más rápidos en la obtención de resultados deseables.

### Recocido simulado
Es un método probabilístico utilizado para problemas de optimización global. Recocido es el proceso en el que la temperatura de una substancia fundida es reducida lentamente hasta que dicha substancia se cristaliza para convertirse en un solo cristal más grande. Una parte clave del proceso es la utilización de temperatura en la transición de líquido a sólido. El cristal perfecto que se obtiene al final corresponde al mínimo global de la energía libre. Recocido simulado es el proceso computacional que realiza lo mencionado para encontrar la óptima solución en problemas que tienen un número vasto de soluciones posibles. En este método el costo de la función es el de la energía libre y un parámetro de control corresponde a la temperatura.

En el problema de acoplamiento, el algoritmo empieza desde un estado aleatorio con una temperatura inicial. En cada paso, el ligando explora el espacio a conformar y se agrega un desplazamiento aleatorio pequeño en cada ángulo que puede conformar y se evalúa la energía, compuesta por diferentes interacciones de fuerzas intermoleculares entre la proteína y el ligando.

Para garantizar la solución mínima global, se necesitaría un infinito de variaciones en la temperatura [[@leach01]]. Esto se debe a que este algoritmo, similar a otros algoritmos evolutivos de individuo, suele encontrar puntos óptimos locales del problema a optimizar. Entonces, varias ejecuciones de dicho método pueden devolver diferentes conformaciones de energía baja de un complejo. [[@leach01]]


### Algoritmo genético
Estos algoritmos utilizan ideas basadas en el lenguaje de los genéticos en la naturaleza y evolución biológica. En el caso del problema del acoplamiento los cromosomas se definen con el comportamiento que puede tener un ligando con una proteína, basados en sus angulos de traslación, rotación, orientación y conformación del ligando con respecto a la proteína [[@morris98]]. El estado del ligando corresponde con su genotipo, sus coordenadas atómicas corresponden con el fenotipo. Los valores de adaptación son las interacciones totales de las energías del ligando con la proteína, y esto es evaluado utilizando una función de energía.

El genotipo se refiere a la información genética que posee un organismo en particular, en forma de ADN [[@bajaj11]]. Normalmente el genoma de una especie incluye numerosas variaciones o polimorfismos en muchos de sus genes. El genotipado se usa para determinar qué variaciones específicas existen en el individuo. El genotipo, junto con factores ambientales que actúan sobre el ADN, determina las características del organismo, es decir, su fenotipo. De otro modo, el genotipo puede definirse como el conjunto de genes de un organismo y el fenotipo como el conjunto de rasgos de un organismo.

El espacio genotípico está definido por los operadores genéticos vistos (mutación y cruzamiento). El espacio fenotípico está definido directamente por el problema.

Se realizan también funciones de evolución, como lo son el cruzamiento (crossover), la mutación, el elitismo y la selección, para poder dar a luz a la siguiente generación. Para mejorar la eficiencia de algunos algoritmos de este tipo se han empleado cruzamientos binarios y mutación binaria. También se han implementado áreas de búsqueda local para mejorar estos algoritmos.

Un problema muy común en los algoritmos genéticos es que al ejecutarse, después de varias generaciones los valores de de aptitud de sus poblaciones se quedan estancados en algún punto, normalmente no llegando la solución óptima global, a esto se le llama problema de convergencia prematura. [[@bakerea]]

#### Selección
Es la primer etapa del algoritmo, en la cual se seleccionan los individuos que serán padres de la siguiente generación. Hay diversos métodos para realizarla, cada una con ciertas ventajas y desventajas. [[@arranz07]]

Para definir la pertinencia de uno u otro método se tienen diferentes parámetros a considerar. Discutiblemente, el aspecto más importante y difícil de equilibrar en un algoritmo evolutivo es conciliar el interés de llevar la población a converger a una buena solución con la necesidad de mantener la diversidad en ella. Para los algoritmos genéticos se tiene una métrica llamada tiempo de _takeover_ que se refiere al número de generaciones que, dada una población fija, le toma al algoritmo en hacer que la población consista en su totalidad de clones del individuo más apto. Cabe mencionar que esta métrica es una aproximación calculada para un caso ideal. [[@goldberg91]]

Otro aspecto importante a considerar es la complejidad en tiempo del método de seleccion que, en conjunto con el tamaño de la poblacion, determina el tiempo de ejecución del algoritmo y puede ser decisivo en la viabilidad de su uso. [[@goldberg91]]

Para algunos métodos de selección es posible variar la presión. [[@goldberg91]]

De la literatura se conoce un análisis formal comparativo de los principales métodos de selección. A continuación se detallan los dos empleados en el presente trabajo.

Selección por torneo
  ~ Esta selección se efectúa mediante una comparación entre un pequeño subconjunto de individuos elegidos al azar de la población. Con este método de selección se previene, en cierto grado, la convergencia prematura y es rápido debido a que no se evalúa la población en su totalidad, pero la principal desventaja es que se debe establecer el parámetro correspondiente al tamaño del subconjunto a evaluar.

    Para este método de selección el tiempo de _takeover_ para un torneo de tamaño $s$ sobre una población de tamaño $n$ es $\frac{1}{\ln s} (\ln n + \ln (\ln n))$. En cuanto a la complejidad en tiempo es $O(n)$. [[@goldberg91]]

Selección de ruleta
  ~ En esta selección los mejores individuos tienen mayor probabilidad de ser elegidos, pero al mismo tiempo no descarta a los peores individuos ser elegidos, por lo que permite que haya diversidad. El mayor problema de este método es que si hay un grupo de individuos o uno solo con una aptitud mucho mayor que la del resto, se provoca un sesgo en la probabilidad de la selección, que se traduce en una pérdida de diversidad, que a su vez puede llevar a una convergencia prematura.

    El funcionamiento de este método consiste en que, dado un conjunto de individuos diferentes y el valor de la función objetivo para cada uno, la probabilidad de cada uno de ser escogido sea:

    $$P(\textrm{ind}_i) = \frac{\textrm{obj}(\textrm{ind}_i)}{\sum_{j=1}^{n_\textrm{ind}} \textrm{obj}(\textrm{ind}_j})$$

    Esto se puede conseguir de diferentes formas. Para el caso en que la función objetivo es fácilmente integrable, basta sustituir la sumatoria por una integral y proveer así de una aproximación contínua.

    En caso contrario, se deben evaluar todos los individuos y, en la implementación típica, construir un arreglo de la sumatoria de los valores resultantes ordenados de forma ascendente. Entonces, dado un valor aleatorio dentro de los límites de la suma, para elegir un individuo se requiere buscar la posición en el arreglo en que se insertaría conservando el orden. El individuo en esa posición sería el elegido.

    El tiempo de _takeover_ para este caso también varía según la forma de la función objetivo, pero es de orden $O(n \log n)$. La complejidad en tiempo de la implementación discreta con búsqueda binaria es $O(n \log_2 n)$. [[@goldberg91]]

#### Cruza
Una vez seleccionados los padres se procede a hacer la cruza de estos, esto consiste en el intercambio de material genético entre 2 cromosomas, esperando que el descendiente mejore la aptitud de sus padres. [[@arranz07]]

Cruza en un punto
  ~ Los 2 cromosomas se cortan en un punto (como se puede ver en la figura \ref{cruza1}) y se copia la información genética de uno de los padres desde el inicio hasta el punto de cruce y el resto se copia del otro progenitor.

![Cruza en un punto [[@arranz07]]. \label{cruza1}](img/cruza1.PNG)

Cruza en 2 puntos
  ~ En este caso los padres se cortan en dos puntos. Como se muestra en la figura \ref{cruza2} se copiará al descendiente los genes de un cromosoma progenitor desde el principio hasta el primer punto de cruce, los genes del otro padre desde el primer punto de cruce hasta el segundo y del segundo punto de cruce hasta el final se copiará del primer progenitor.

![Cruza en dos puntos [[@arranz07]]. \label{cruza2} ](img/cruza2.PNG)

Cruza uniforme
  ~ Cada gen descendiente se obtiene de cualquiera de los padres de forma aleatoria (figura \ref{cruzauni}). Una opción es generar un número aleatorio. Si este número supera cierto umbral se elegirá un padre determinado y si no lo supera se elige a otro. Otra opción es seleccionar una máscara. En caso de que el bit correspondiente a la máscara esté en uno, se copia el gen de un progenitor y en caso de que esté en cero se copia el gen de otro progenitor.

![Cruza uniforme [[@arranz07]]. \label{cruzauni} ](img/cruzauni.PNG)

#### Mutación
Tras el cruce, tiene lugar la mutación, esto previene a las soluciones de la población verse limitadas a un óptimo local. Consiste en modificar genes de manera aleatoria atendiendo a una probabilidad de mutación establecida anteriormente. Es necesaria para mantener la búsqueda de diversidad incluso cuando la población ya haya convergido a un óptimo. Sin embardo debe tenerse cuidado al eligir la probabilidad de mutación ya que si es demasiado alta se puede caer en el uso del algoritmo como una mera búsqueda aleatoria. [[@arranz07]]

#### Reemplazo
En esta etapa se construye una nueva población a partir de una combinación de la población de donde provienen los padres y la que recién se generó. Suele aplicarse alguna forma de elitismo para asegurar que los mejores individuos se copien integramente a la siguiente generación. Existen dos principales esquemas de elitismo, variando en la fuente de donde se toman los individuos.

Se siguen las siguientes convenciones. $\lambda$ es el número de individuos generados en la cruza y mutación. $\mu$ es el número de individuos en la población original. A continuación se detallan dichos esquemas además de uno propuesto por el equipo de trabajo.

$\lambda + \mu$
  ~ Selecciona los mejores $\mu$ individuos de la unión de la población original con la recién creada en tiempo $O((\lambda+\mu) \log(\lambda+\mu))$. Esta estrategia es inherentemente elitista, ya que se garantiza que el mejor individuo se conserve, a costa de permitir la posibilidad que la nueva población sea igual a la original.

$\lambda, \mu$
  ~ Selecciona los mejores $\mu$ individuos de la población recién creada en tiempo $O(\lambda \log \lambda)$. Con esta estrategia es posible perder al mejor individuo si es que sólo existía en la población original, con la ventaja de asegurar un cambio en la población.

$\lambda + q \mu$
  ~ Selecciona una fracción $q \mu$ (con $0 < q < 1$) de los mejores individuos de la población original y el resto $(1-q) \mu$ de los mejores individuos de la población recién creada en tiempo $O(\lambda \log \lambda + \mu \log \mu)$. Esta estrategia propuesta conjunta las ventajas de las anteriores.

### Algoritmos genéticos Lamarckianos
Se llama así en honor a Jean-Baptiste de Lamarck y define que las características fenotípicas que se adquieren en la vida de un individuo pueden ser hereditarias. En términos de la implementación esto se traduce en introducir un método adicional de búsqueda local. En la vida de un individuo en la población puede haber movimientos que pueden ser transmitidos a sus descendientes; esta búsqueda local altera la codificación fenotípica del individuo.

### Marco de trabajo de competición jerárquica justa (HFC)
Es un marco de trabajo utilizado en algoritmos genéticos, programación genética y otras formas de cómputo evolutivo, fue inspirado en principios de competición justa tomando en cuenta la organización jerárquica de la competición con diferentes niveles en sistemas biológicos y sociales, este modelo está compuesto por tres diferentes componentes interdependientes:

1. La organización jerárquica de individuos en relación a valores de aptitud establecidos, esto quiere decir que se establecen niveles de jerarquía acordes al valor de aptitud (fitness), en cada nivel de aptitudes puede haber una o más sub-poblaciones y estos niveles pueden forzar la migración entre individuos de las poblaciones dependiendo de su nivel de aptitud.
2. Fuente de material genético. En el nivel de aptitud menor se generará aleatoriamente nuevo material genético aleatoriamente.
3. Política de migración entre poblaciones. Este modelo requiere un flujo continuo del material genético entre los diferentes niveles de aptitud en la población, para eso hay que establecer métodos para poder migrar individuos a niveles superiores acorde a su nivel de aptitud.

### Estructura de población en capas según edad (ALPS)
Los algoritmos genéticos con estructura de población en capas según edad (ALPS) son una mejoría de algoritmos evolutivos sostenibles enfocada a la robustez. Es decir, propone un mecanismo de garantizar mejores resultados a costa de menor rapidez. Una aproximación para mejorar la robustez consiste en la ejecución con diferentes valores iniciales, ignorando los óptimos locales donde hayan quedado las corridas menos valiosas. ALPS, en su lugar, ejecuta varias instancias del algoritmo, fragmentando la población en rangos de edad, y sólo reinicia una de ellas. Una de las características  mas llamativas en este algoritmo es que se pueden correr varias instancias del algoritmo de búsqueda en paralelo, ya que se dividen las poblaciones en capas acorde a su edad, podemos considerar cada capa como una instancia diferente para poder ejecutarlo en paralelo [[@hornby09]]. Podemos ver el esquema en la figura \ref{alps_1}. Cada capa de población tiene una edad máxima y no puede contener material genético que sea más viejo que la edad máxima, otra característica que podemos resaltar es que el algoritmo de búsqueda en una capa en específico puede utilizar materia genético de su población y de poblaciones más jóvenes, pero solamente puede reemplazar individuos de su propia población.

El algoritmo ALPS puede evitar el problema de convergencia en óptimos locales, comúnmente observado en muchos algoritmos genéticos, y realizar una convergencia en un óptimo global, esto debido a que se incrementa el número de mutaciones en la población total, ya que cada ciertos intervalos de tiempo, se proponen nuevas poblaciones en la primera capa de edad del algoritmo. La edad en el algoritmo se mide con qué tanto tiempo a estado la familia de material genotípico de un individuo en la población. Para calcular la edad de los descendientes que se generan en el proceso de mutación y cruzamiento, se toma la edad del pariente más viejo y se le suma 1. Con base en esto se van acomodando en las diferentes capas de edad los individuos. La diferencia crucial de este algoritmo con HFC es que ALPS utiliza la edad como atributo para competir y generar descendientes y HFC utiliza valores de aptitud, de esta manera en ALPS un individuo no se puede quedar en la población para siempre, a menos de que sea el óptimo global.

En la figura \ref{alps_plot} se aprecia una gráfica del rendimiento del algoritmo ALPS en comparación con un algoritmo evolutivo canónico y uno aplicando el modelo HFC, en el cual los niveles de aptitud se ajustan cada cierto número de generaciones. Se realizaron 15 pruebas, en cada prueba se evaluó 2 millones de veces. En la gráfica se muestra el promedio de las evaluaciones acorde al mejor individuo de la población de cada algoritmo.

![Esquema de un sistema utilizando ALPS, con $n$ capas y $m$ individuos en cada población \label{alps_1} [[@hornby09]].](img/alps.PNG)

![Gráfica de comparación entre el algoritmo ALPS, algoritmo evolutivo estándar y HFC \label{alps_plot} [[@hornby09]].](img/alps_plot.PNG)



## Trabajo previo
### AutoDock
El sistema AutoDock es uno de los más usados en el campo de acoplamiento molecular, ya que predice como las moléculas pequeñas se unen a otra molécula que tenga estructura tridimensional conocida [[@morris98]]. Este sistema utiliza tres diferentes algoritmos de búsqueda: simulated annealing (SA), algoritmo genético (GA) y algoritmo genético Lamarckiano (LGA). La desventaja con estos algoritmos es que están sujetos al problema de optimización local y debido a la naturaleza estocástica  de los algoritmos, para obtener resultados razonables en el sistema hay que correrlo múltiples veces. Esto aumenta significativamente el tiempo computacional necesario 
para el acoplamiento.

<!-- Es por ello que se han propuesto algoritmos evolutivos sostenibles, que tienen una mayor capacidad de atacar el problema de convergencia prematura del que sufren los algoritmos evolutivos tradicionales. De esta manera se propone en AutoDockX un nuevo tipo de algoritmo genético, el algoritmo de Age-Layered Population Structure (ALPS) ya que con este algoritmo se puede medir el tiempo que ha estado el material genético evolucionando en alguna generación, de esta manera evitamos que el algoritmo se quede atorado una solución óptima local y pueda llegar o acercarse más a una solución óptima global [[@hornby09]], así como mejorar significativamente el tiempo computacional que toma en resolver el problema. -->


### FRODOCK
La herramienta FRODOCK (_Fast Rotational DOCKing_) es un software de acoplamiento desarrollado en Chancon lab, parte del Instituto de Química Física "Rocasolano" de España. Considera macromoléculas y ligandos rígidos. Su enfoque al problema es una búsqueda exhaustiva en seis dimensiones: tres de traslación y tres de rotación emplea proyecciones sobre una cuadrícula tridimensional y aproximaciones harmónicas esféricas del potencial electrostático, ofreciendo resultados en minutos, donde otras técnicas requieren varias horas. [[@garzon09]]

