# Bioinformática
La bioinformática es una rama interdisciplinaria que nació como respuesta a la necesidad de interpretar y almacenar la enorme cantidad de información obtenida por los biólogos. Se ha notado por su uso generalizado de la web. Actualmente se encuentran disponibles en el intenet tanto inmensas bases de datos de secuencias y estructuras de péptidos como aplicaciónes de distintos ámbitos, algunos de estos programas con años de trabajo y refinamiento. [[@cohen04]]

El enfoque principal que se ha tenido es sobre la forma, composición e interacciones entre biomoléculas.

## Gestión de la información
Un reto importante para la comunidad de la bioinformática ha sido la adquisición, mantenimiento y actualización de bases de datos de información biofísica esencial para el avance de la rama.

### Estructuras tridimensionales
En bioinformática es común que se requiera ubicar precisamente la posición de cada uno de los átomos de las biomoléculas estudiadas. Esta información es usualmente la que determina la función de la proteína, lo que implica que comprende la mayor parte del conocimiento que se tiene sobre una molécula. Existen dos principales maneras de realizar esto:

1. Coordenadas cartesianas $(x, y, z)$: Definir las coordenadas cartesianas de todos los átomos presentes.

2. Coordenadas internas: En estas la posición del átomo es descrita de manera relativa en cómo está posicionada a los demás átomos. Dichas coordenadas usualmente son escritas como una matriz-Z (_Z-matrix_). La matriz-Z contiene una línea por cada átomo en el sistema.

![Conformación alternada del etano.](img/etano.png)

Las coordenadas internas quedarían de la siguiente manera.

![Matriz-Z para la molécula de etano.](img/matriz.png)

En la primera línea de la matriz-Z se define el átomo 1, que es un átomo de carbono. El átomo número 2 es también un átomo de carbono, el cual se encuentra a $1.54 \dot{A}$, donde $1 \dot{A} = 10^{-10} m = 100 pm$ (ésta unidad es muy conveniente ya que la mayoría de los enlaces son de orden $1-2 \dot{A}$), del primer átomo (esto se puede ver en las columnas 3 y 4). El tercer átomo es un átomo de hidrógeno que está unido al primer átomo con una distancia de enlace de $1 \dot{A}$. El ángulo formado por los átomos 2-1-3 es de $109.5º$, esta información se puede ver en la quinta y sexta columna. El cuarto átomo es uno de hidrógeno y está a una distancia de $1 \dot{A}$ del segundo átomo, el ángulo que se forma entre los átomos 4-2-1-3 es de $180º$. Todos los átomos en este caso, excepto por los primeros 3 tienen 3 coordenadas internas, las cuales son:

+ La distancia del átomo a alguno de los átomos previamente definidos.
+ El ángulo formado por el átomo con los dos átomos anteriores.
+ El ángulo de torsión definido entre el átomo con los tres átomos anteriores.

En la figura se puede observar cómo se define el ángulo de torsión para 4 moléculas A, B, C y D, que es el que ángulo formado entre los planos A-B-C y B-C-D.

![Estructura y plegamiento de proteínas](img/folding.png)

#### PDB
El archivo del Banco de Datos de Proteínas (PDB) es el único repositorio mundial de información acerca de la estructura tridimensional de macromoléculas biológicas, incluyendo proteínas y ácidos nucléicos. Las estructuras en el archivo varían de proteínas diminutas y segmentos de ADN a complejas máquinas moleculares como el ribosoma. Se encuentra disponible sin costo a los usuarios y se actualiza semanalmente. [[@berman00]]

Almacena la información de la estructura molecular en archivos independientes de texto plano, con extensión `.pdb`. En ellos se describen las posiciones de cada átomo de forma similar a como se analizó anteriormente, además de anotaciones respecto al residuo del que forma parte y la estructura secundaria que presenta.


### Secuencias de aminoácidos
Las proteínas pertenecen al tipo de moléculas llamadas "polímeros" es decir, están compuestas de una sucesión de "ladrillos" menores. Mas específicamente son polímeros lineales es decir, se componen de una secuencia lineal de "ladrillos" que son, en el caso de las proteínas, los aminoácidos. Los aminoácidos son pequeñas moléculas que comparten algunas características y que pueden unirse entre sí para formar largas cadenas, las proteínas. Como existen veinte aminoácidos distintos, y una proteína puede tener fácilmente varios cientos de aminoácidos, resulta que la forma en que se ordenan los aminoácidos en una proteína es única para ella y determina las características de esta. A este ordenamiento de aminoácidos se le llama secuencia aminoacídica de una proteína. Las proteínas, pese a ser cadenas lineales, no se mantienen como un hilo estirado; sino que se pliegan sobre si mismas para adquirir una estructura tridimencional que condiciona su estructura y función (estructura secundaria y terciaria) la forma de plegarse de cada proteína; también depende de la secuencia aminoacídica que tenga, llamandose también a esta secuencia "estructura primaria" de la proteína. Aunque hasta ahora actualmente no se ha logrado, debiera ser posible predecir la estructura tridimencional de una proteína conociendo su estructura primaria (salvo en algunos casios especiales). La secuencia de aminoácidos de una proteína viene determinada por la secuencia de nucleótidos del ADN del gen que la codifica.

#### FASTA
En el mundo de la bioinformática las secuencias de aminoácidos pueden ser representadas para su manejo con un formato llamado FASTA. 

El formato FASTA es un formato de fichero informático basado en texto, utilizado para representar secuencias bien de ácidos nucleicos, bien de péptido, y en el que los pares de bases o los aminoácidos se representan usando códigos de una única letra. El formato también permite incluir nombres de secuencias y comentarios que preceden a las secuencias en sí.

La simplicidad del formato FASTA hace fácil el manipular y analizar secuencias usando herramientas de procesado de textos y lenguajes de guion como Python y PERL.

Una secuencia bajo formato FASTA comienza con una descripción en una única línea (línea de cabecera), seguida por líneas de datos de secuencia. La línea de descripción se distingue de los datos de secuencia por un símbolo `>` (mayor que) en la primera columna. La palabra siguiente a este símbolo es el identificador de la secuencia, y el resto de la línea es la descripción (ambos son opcionales). No debería existir espacio entre el `>` y la primera letra del identificador. Se recomienda que todas las líneas de texto sean menores de 80 caracteres. La secuencia termina si aparece otra línea comenzando con el símbolo `>`; esto indica el comienzo de otra secuencia.

## Aplicaciones
Existen varias aplicaciones que modelan la dinámica molecular y ofrecen varias opciones para trabajar sobre el modelo de una proteína.

### PyMOL
PyMOL es un visor molecular de código abierto y auspiciado por usuarios creado por Warren Lyford Delano y comercializado por Delano Scientific LLC, una compañía dedicada a la creación de herramientas accesibles universalmente para las comunidades científicas y educacionales. PyMOL es apropiado para producir imágenes 3D de alta calidad de moléculas pequeñas y de macromoléculas biológicas, como las proteínas.

PyMOL es una de las pocas herramientas de visualización de fuente abierta disponibles para biología estructural. La parte Py de su nombre alude al hecho de que extiende a, y es extensible mediante el lenguaje de programación Python, debido a lo cual puede ser extendido para realizar análisis complejos de estructuras moleculares utilizando bibliotecas disponibles para Python como NumPy o pylab. PyMOL es un software ampliamente usado y difundido en el ámbito científico y es facilmente escalable.

#### Pruebas
La utilidad de PyMOL es muy amplia. Su principal aplicación es la visualización de una biomolécula en 3D.

![Visualización simple de una proteina](img/PyMOL1.png)

Se puede resaltar por colores el inicio y fin de una cadena.

![Inicio y fin de una cadena](img/PyMOL2.png)

O ver cada cadena de un diferente color.

![Resaltar por color las cadenas](img/PyMOL3.png)

También existe una opción para tomar una imagen de una molécula de alta resolución.

![Molécula en alta resolución](img/PyMOL4.png)

Es fácil añadir aminoácidos para su visualización, como en el caso del ejemplo se añadieron la Isoleucina (`ile`) y el triptófano (`trp`).

![Aminoacidos](img/PyMOL5.png)

### NAMD
NAMD es un código paralelo de dinámica molecular, orientado a objetos, diseñado para la simulación de grandes sistemas moleculares. Preparación y análisis de simulación se integra en el paquete de visualización VMD. 

### GROMACS
GROMACS simula dinámica molecular y ecuaciones Newtonianas para sistemas de cientos de millones de partículas.
Está diseñado principalmente para moléculas como proteínas, lípidos y ácidos nucléicos que tienen muchas interacciones de uniones. 
GROMACS tiene un rendimiento extremadamente alto comparado con otros programas gracias a las muchas optimizaciones que se han agregado al código.
http://www.gromacs.org/About_Gromacs

### LISE
LISE es un servidor web con un nuevo método para la predicción de sitios de unión en proteínas. Se diferencia de un número de servidores disponibles actualmente para tales predicciones en dos aspectos. En primer lugar, en lugar de basarse en el conocimiento de estructuras de proteínas similares, la identificación de cavidades superficiales o estimación de la energía de enlace, LISE calcula una puntuación contando motivos geométricos extraídos de sub-estructuras de las redes de interacción de conexión átomos de la proteína y el ligando. Estos motivos de la red tienen en cuenta  propiedades espaciales y fisicoquímicas de los átomos de la proteína de la superficie a interactuar con el ligando. En segundo lugar, LISE ha sido probado más a fondo, con una base de datos no redundante con más de 2000 proteinas.
http://www.ncbi.nlm.nih.gov/pmc/articles/PMC3692107/

### elNémo
elNémo es la Web de interfaz a la red Modelo elástico (ENM), una manera rápida y sencilla para el cálculo de los modos de baja frecuencia de una macromolécula. Gracias a la aproximación RTB este servidor puede realizar cálculos para los sistemas de todos los átomo.

## Recepción
La bioinformática ha sido bien recibida en la comunidad científica dedicada al estudio de moléculas biológicamente relevantes. Esta comunidad comprende diversas disciplinas, desde las ciencias de la computación hasta ramas de la física, química y biología.

Los investigadores interesados no siempre tienen conocimiento del uso de software especializado. Para este público son particularmente útiles herramientas con interfaz de usuario intuitiva y usable.

