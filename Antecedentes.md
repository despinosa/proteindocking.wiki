# Biomoléculas
El presente trabajo se enfoca en el análisis de algunas moléculas esenciales y características para la vida.

En bioinformática comunmente se requiere ubicar precisamente la posición de cada uno de los átomos de las biomoléculas estudiadas. Existen dos principales maneras de realizar esto:

1. Coordenadas cartesianas $(x, y, z)$: Definir las coordenadas cartesianas de todos los átomos presentes.
2. Coordenadas internas: En estas la posición del átomo es descrita de manera relativa en cómo está posicionada a los demás átomos. Dichas coordenadas usualmente son escritas como una matriz-Z (_Z-matrix_). La matriz-Z contiene una línea por cada átomo en el sistema.

![Conformación alternada del etano.](img/etano.png)

Las coordenadas internas quedarían de la siguiente manera.

![Matriz-Z para la molécula de etano.](img/matriz.png)

En la primera línea de la matriz-Z definimos el átomo 1, que es un átomo de carbono. El átomo número 2 es también un átomo de carbono, el cual se encuentra a $1.54 Ȧ$, donde $1 Ȧ = 10^{-10} m = 100 pm$ (ésta unidad es muy conveniente ya que la mayoría de los enlaces son de orden $1-2 Ȧ$), del primer átomo (esto se puede ver en las columnas 3 y 4). El tercer átomo es un átomo de hidrógeno que está unido al primer átomo con una distancia de enlace de $1 Ȧ$. El ángulo formado por los átomos 2-1-3 es de $109.5º$, esta información se puede ver en la quinta y sexta columna. El cuarto átomo es uno de hidrógeno y está a una distancia de $1 Ȧ$ del segundo átomo, el ángulo que se forma entre los átomos 4-2-1-3 es de $180º$. Todos los átomos en este caso, excepto por los primeros 3 tienen 3 coordenadas internas, las cuales son:

+ La distancia del átomo a alguno de los átomos previamente definidos.
+ El ángulo formado por el átomo con los dos átomos anteriores.
+ El ángulo de torsión definido entre el átomo con los tres átomos anteriores.

En la [figura 2](img/folding.jpg) podemos observar cómo se define el ángulo de torsión para 4 moléculas A, B, C y D, ya que es el que ángulo que se forma entre los planos A-B-C y B-C-D.

![Predicción de estructura y plegamiento de proteínas](img/folding.jpg)

La función biológica de las proteínas o péptidos es normalmente dependiente de la o las conformaciones que la molécula puede tomar. Estos estados nativos son encontrados en condiciones que se encuentran en células vivientes, por ejemplo en disolventes acuosos.

Las proteínas pueden ser desplegadas utilizando altas temperaturas, pH ácido o básico, y con algunos disolventes no-acuosos. Este des plegamiento normalmente es reversible. Para obtener información detallada acerca de la estructura de las proteínas se utilizan comúnmente métodos como cristalografía de rayos X y la resonancia magnética nuclear (NMR por sus siglas en inglés), Desafortunadamente estos métodos son un tanto lentos y muy costosos; es mayor el número de secuencias de proteínas que se descubren a las que se pueden ir analizando mediante dichos experimentos [?].

Los resultados de la secuencia de análisis o predicción de estructura son referidos como anotaciones. El cual es un término genérico utilizado para describir información adicional que está contenida en la secuencia o estructura de la proteína. La estructura primaria de las proteínas consiste en la secuencia de amino ácidos, la estructura secundaria son las alpha-helices y las hebras-beta (α-helix y β-strands).

![α-helix (izquierda), β-strands (derecha)](img/primary.png)

Conforme se han investigado las proteínas se ha observado que algunas contiene más de una región distinta, cada región teniendo una función diferente, llamadas dominio, este dominio se puede definir como una cadena de polipéptidos que puede plegarse independientemente en una estructura tridimensional.

## Amino ácido
Un aminoácido es una molécula orgánica con un grupo amino (-NH2) y un grupo carboxilo (-COOH).  Dos aminoácidos se combinan en una reacción de condensación entre el grupo amino de uno y el carboxilo del otro, liberándose una molécula de agua y formando un enlace amida que se denomina enlace peptídico; estos dos "residuos" de aminoácido forman un dipéptido. Si se une un tercer aminoácido se forma un tripéptido y así, sucesivamente, hasta formar un polipéptido. Esta reacción tiene lugar de manera natural dentro de las células, en los ribosomas.

Todos los aminoácidos componentes de las proteínas son L-alfa-aminoácidos. Esto significa que el grupo amino está unido al carbono contiguo al grupo carboxilo (carbono alfa) o, dicho de otro modo, que tanto el carboxilo como el amino están unidos al mismo carbono; además, a este carbono alfa se unen un hidrógeno y una cadena (habitualmente denominada cadena lateral o radical R) de estructura variable, que determina la identidad y las propiedades de cada uno de los diferentes aminoácidos. Existen cientos de radicales por lo que se conocen cientos de aminoácidos diferentes, pero sólo 22 forman parte de las proteínas y tienen codones específicos en el código genético.

La unión de varios aminoácidos da lugar a cadenas llamadas péptidos o polipéptidos, que se denominan proteínas cuando la cadena polipeptídica supera una cierta longitud (entre 50 y 100 residuos aminoácidos, dependiendo de los autores) o la masa molecular total supera las 5000 uma y, especialmente, cuando tienen una estructura tridimensional estable definida.

![Estructura básica de un aminoácido.](img/aminoacido.jpg)

## Proteína
## Ligando


# Acoplamiento molecular



# Solución con algoritmos de optimización
El acoplamiento de biomoleculas se suele atacar como un problema de optimización. Se tienen dos estructuras, proteína y ligando, de las que busca la conformación más estable. Esto implica que su energía libre sea mínima. Así, se tiene una heurística intuitiva para

## Simulated Annealing
Es un método probabilístico utilizado para problemas de optimización global. Annealing es el proceso en el que la temperatura de una substancia fundida es reducida lentamente hasta que dicha substancia se cristaliza para convertirse en un solo cristal más grande. Una parte clave del proceso es la utilización de temperatura en la transición de líquido a sólido. El cristal perfecto que se obtiene al final corresponde al mínimo global de la energía libre. Annealing simulado es el proceso computacional que realiza lo mencionada para encontrar la óptima solución en problemas que tienen un número vasto de soluciones posibles. En este método el costo de la función es el de la energía libre y un parámetro de control corresponde a la temperatura. 

En el problema del docking el algoritmo empieza desde un estado aleatorio con una temperatura inicial, en cada paso el ligando explora el espacio a conformar y se agrega un desplazamiento aleatorio pequeño en cada ángulo que puede conformar y se evalúa la energía, que está compuesta por la energía intermolecular entre la proteína y el ligando. Para garantizar la solución mínima global, necesitaríamos un número infinito de variar la temperatura. [5]

Varias ejecuciones de dicho método pueden darnos conformaciones de energía baja de una molécula. [5]

## Algoritmo genético
Estos algoritmos utilizan ideas basadas en el lenguaje de los genéticos en la naturaleza y evolución biológica. En el caso del problema del docking los cromosomas se definen con el comportamiento que puede tener un ligando con una proteína, basados en su traslación, orientación y conformación del ligando con respecto a la proteína [6]. El estado del ligando corresponde con su genotipo, sus coordenadas atómicas corresponden con el fenotipo. Los valores de adaptación son las interacciones totales de las energías del ligando con la proteína, y esto es evaluado utilizando una función de energía.

Se realizan también funciones de evolución, como lo son el cruzamiento (crossover), la mutación y la selección, para poder dar a luz a la siguiente generación. Para mejorar la eficiencia de algunos algoritmos de este tipo se han empleado cruzamientos binarios y mutación binaria. También se han implementado áreas de búsqueda local para mejorar estos algoritmos.

### Genotipo y fenotipo
El genotipo se refiere a la información genética que posee un organismo en particular, en forma de ADN [1]. Normalmente el genoma de una especie incluye numerosas variaciones o polimorfismos en muchos de sus genes. El genotipado se usa para determinar qué variaciones específicas existen en el individuo. El genotipo, junto con factores ambientales que actúan sobre el ADN, determina las características del organismo, es decir, su fenotipo. De otro modo, el genotipo puede definirse como el conjunto de genes de un organismo y el fenotipo como el conjunto de rasgos de un organismo.

El espacio genotípico está definido por los operadores genéticos vistos (mutación y cruzamiento). El espacio fenotípico está definido directamente por el problema; en el caso del presente trabajo, por la función de energía que se busca minimizar.

### Algoritmos genéticos Lamarckianos
Se llama así en honor a Jean-Baptiste de Lamarck y define que las características fenotípicas que se adquieren en la vida de un individuo pueden ser hereditarias. Así, 

### Estructura de población en capas según edad (ALPS)
