# Bioinformática
La bioinformática es una rama interdisciplinaria que nació como respuesta a la necesidad de interpretar y almacenar la enorme cantidad de información obtenida por los biólogos. El enfoque principal que se ha tenido es sobre la forma, composición e interacciones entre biomoléculas. [[@cohen04]]

La bioinformática se ha notado por su uso generalizado de la web. Actualmente se encuentran disponibles en el intenet tanto inmensas bases de datos de secuencias y estructuras de péptidos como aplicaciónes de distintos ámbitos, algunos de estos programas con años de trabajo y refinamiento. [[@cohen04]]

## Gestión de la información
Un reto importante para la comunidad de la bioinformática ha sido la adquisición, mantenimiento y actualización de bases de datos de información biofísica esencial para el avance de la rama.

### Estructuras tridimensionales
En bioinformática es común que se requiera ubicar precisamente la posición de cada uno de los átomos de las biomoléculas estudiadas. Esta información es usualmente la que determina la función de la proteína, lo que implica que comprende la mayor parte del conocimiento que se tiene sobre una molécula. Existen dos principales maneras de realizar esto:

1. Coordenadas cartesianas $(x, y, z)$: Definir las coordenadas cartesianas de todos los átomos presentes.

2. Coordenadas internas: En estas la posición del átomo es descrita de manera relativa en cómo está posicionada a los demás átomos. Dichas coordenadas usualmente son escritas como una matriz-Z (_Z-matrix_). La matriz-Z contiene una línea por cada átomo en el sistema.

![Conformación alternada del etano [[@leach01]].](img/etano.png)

Las coordenadas internas quedarían de la siguiente manera.

![Matriz-Z para la molécula de etano [[@leach01]].](img/matriz.png)

En la primera línea de la matriz-Z se define el átomo 1, que es un átomo de carbono. El átomo número 2 es también un átomo de carbono, el cual se encuentra a $1.54 \dot{A}$, donde $1 \dot{A} = 10^{-10} m = 100 pm$ (ésta unidad es muy conveniente ya que la mayoría de los enlaces son de orden $1-2 \dot{A}$), del primer átomo (esto se puede ver en las columnas 3 y 4). El tercer átomo es un átomo de hidrógeno que está unido al primer átomo con una distancia de enlace de $1 \dot{A}$. El ángulo formado por los átomos 2-1-3 es de $109.5º$, esta información se puede ver en la quinta y sexta columna. El cuarto átomo es uno de hidrógeno y está a una distancia de $1 \dot{A}$ del segundo átomo, el ángulo que se forma entre los átomos 4-2-1-3 es de $180º$. Todos los átomos en este caso, excepto por los primeros 3 tienen 3 coordenadas internas, las cuales son:

+ La distancia del átomo a alguno de los átomos previamente definidos.
+ El ángulo formado por el átomo con los dos átomos anteriores.
+ El ángulo de torsión definido entre el átomo con los tres átomos anteriores.

En la figura se puede observar cómo se define el ángulo de torsión para 4 moléculas A, B, C y D, que es el que ángulo formado entre los planos A-B-C y B-C-D.

![Estructura y plegamiento de proteínas [[@leach01]].](img/folding.png)

#### PDB
El archivo del Banco de Datos de Proteínas (PDB) es el único repositorio mundial de información acerca de la estructura tridimensional de macromoléculas biológicas, incluyendo proteínas y ácidos nucléicos. Las estructuras en el archivo varían de proteínas diminutas y segmentos de ADN a complejas máquinas moleculares como el ribosoma. Se encuentra disponible sin costo a los usuarios y se actualiza semanalmente. [[@berman00]]

Almacena la información de la estructura molecular en archivos independientes de texto plano, con extensión `.pdb`. En ellos se describen las posiciones de cada átomo de forma similar a como se analizó anteriormente, además de anotaciones respecto al residuo del que forma parte y la estructura secundaria que presenta.

#### ITP
Include Topology file es un archivo de descripción de topología usado por GROMACS. Este archivo incluye una completa descripción de las interacciones internas de la proteína. [[@itp15]]


### Secuencias de aminoácidos
Las proteínas pertenecen al tipo de moléculas llamadas "polímeros" es decir, están compuestas de una sucesión de "ladrillos" menores. Mas específicamente son polímeros lineales es decir, se componen de una secuencia lineal de "ladrillos" que son, en el caso de las proteínas, los aminoácidos. Los aminoácidos son pequeñas moléculas que comparten algunas características y que pueden unirse entre sí para formar largas cadenas, las proteínas. Como existen veinte aminoácidos distintos, y una proteína puede tener fácilmente varios cientos de aminoácidos, resulta que la forma en que se ordenan los aminoácidos en una proteína es única para ella y determina las características de esta. A este ordenamiento de aminoácidos se le llama secuencia aminoacídica de una proteína. Las proteínas, pese a ser cadenas lineales, no se mantienen como un hilo estirado; sino que se pliegan sobre si mismas para adquirir una estructura tridimencional que condiciona su estructura y función (estructura secundaria y terciaria) la forma de plegarse de cada proteína; también depende de la secuencia aminoacídica que tenga, llamandose también a esta secuencia "estructura primaria" de la proteína. Aunque hasta ahora actualmente no se ha logrado, debiera ser posible predecir la estructura tridimencional de una proteína conociendo su estructura primaria (salvo en algunos casios especiales). La secuencia de aminoácidos de una proteína viene determinada por la secuencia de nucleótidos del ADN del gen que la codifica.

#### FASTA
En el mundo de la bioinformática las secuencias de aminoácidos pueden ser representadas para su manejo con un formato llamado FASTA. 

El formato FASTA es un formato de fichero informático basado en texto, utilizado para representar secuencias bien de ácidos nucleicos, bien de péptido, y en el que los pares de bases o los aminoácidos se representan usando códigos de una única letra. El formato también permite incluir nombres de secuencias y comentarios que preceden a las secuencias en sí.

La simplicidad del formato FASTA hace fácil el manipular y analizar secuencias usando herramientas de procesado de textos y lenguajes de guion como Python y PERL.

Una secuencia bajo formato FASTA comienza con una descripción en una única línea (línea de cabecera), seguida por líneas de datos de secuencia. La línea de descripción se distingue de los datos de secuencia por un símbolo `>` (mayor que) en la primera columna. La palabra siguiente a este símbolo es el identificador de la secuencia, y el resto de la línea es la descripción (ambos son opcionales). No debería existir espacio entre el `>` y la primera letra del identificador. Se recomienda que todas las líneas de texto sean menores de 80 caracteres. La secuencia termina si aparece otra línea comenzando con el símbolo `>`; esto indica el comienzo de otra secuencia.



## Recepción
La bioinformática ha sido bien recibida en la comunidad científica dedicada al estudio de moléculas biológicamente relevantes. Esta comunidad comprende diversas disciplinas, desde las ciencias de la computación hasta ramas de la física, química y biología.

Los investigadores interesados no siempre tienen conocimiento del uso de software especializado. Para este público son particularmente útiles herramientas con interfaz de usuario intuitiva y usable.

