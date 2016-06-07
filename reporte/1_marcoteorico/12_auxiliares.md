# Herramientas auxiliares
Existen importantes proyectos con años de presencia en el campo de la Bioinformática que resultan útiles para el desarrollo de este trabajo. Con base en la investigación documental previa, se seleccionaron siguientes sistemas para integrarse en el proyecto como módulos externos o etapas previas de preprocesamiento. Cada uno de ellos fue probado a fin de asegurar el 
correcto funcionamiento y comprensión de los mismos. 

## Actores secundarios
### PyMOL
PyMOL es un visor molecular de código abierto y auspiciado por usuarios, creado por Warren Lyford Delano y comercializado por Delano Scientific LLC, una compañía dedicada a la creación de herramientas accesibles universalmente para las comunidades científicas y educacionales. PyMOL es apropiado para producir imágenes 3D de alta calidad de moléculas pequeñas y de macromoléculas biológicas, como las proteínas.

PyMOL cuenta con una licencia libre y gratuita para estudiantes y maestros.

PyMOL es una de las pocas herramientas de visualización de fuente abierta disponibles para biología estructural. La parte Py de su nombre alude al hecho de que extiende a, y es extensible mediante el lenguaje de programación Python, debido a lo cual puede ser extendido para realizar análisis complejos de estructuras moleculares utilizando bibliotecas disponibles para Python como NumPy o pylab. PyMOL es un software ampliamente usado y difundido en el ámbito científico y es facilmente escalable. [[@pymol16]]

Se usará como _front end_ del sistema de predicción de acoplamiento debido a su accesibilidad, tanto para el usuario final, como para el equipo de desarrollo, al ser software libre.

#### Pruebas
La utilidad de PyMOL es muy amplia. Su principal aplicación es la visualización de una biomolécula en 3D (figura \ref{pymol1}).

![Visualización simple de una proteina. \label{pymol1}](img/PyMOL1.png)

Como se puede ver en la figura \ref{pymol2} e puede resaltar por colores el inicio y fin de una cadena.

![Inicio y fin de una cadena. \label{pymol2} ](img/PyMOL2.png)

O ver cada cadena de un diferente color, como se ve en la figura \ref{pymol3} .

![Resaltar por color las cadenas. \label{pymol3} ](img/PyMOL3.png)

También existe una opción para tomar una imagen de una molécula de alta resolución (figura \ref{pymol4}).

![Molécula en alta resolución. \label{pymol4} ](img/PyMOL4.png)

Es fácil añadir aminoácidos para su visualización, como en el caso del ejemplo se añadieron la Isoleucina (`ile`) y el triptófano (`trp`) (figura  \ref{pymol5}) .

![Aminoacidos. \label{pymol5} ](img/PyMOL5.png)


### GROMACS
GROMACS simula dinámica molecular y ecuaciones Newtonianas para sistemas de cientos de millones de partículas. Está diseñado principalmente para moléculas como proteínas, lípidos y ácidos nucléicos que tienen muchas interacciones de uniones. 

GROMACS tiene un rendimiento extremadamente alto comparado con otros programas gracias a las muchas optimizaciones que se han agregado al código, incluyendo la aceleración por hardware mediante OpenCL. [[@szilard15]]

Este sistema se empleará para las simulaciones de dinámica molecular que se requieran en el desarrollo del proyecto. Será útil, una vez obtenida una propuesta de solución, para conocer la energía libre del complejo acoplado.

#### Flujo de trabajo
Como se ha mencionado previamente, el formato estándar para estructuras moleculares en tres dimensiones es PDB. GROMACS maneja diversos tipos de información en formatos tanto propios como comunes. El primer paso entonces en el flujo de trabajo es extraer la topología de la molécula de un archivo PDB mediante la herramienta `pdb2gmx`.

Posteriormente se pasa a una etapa de preprocesado con `grompp`, donde se obtiene la representación interna de GROMACS a partir de la descripción de estructura y topología, además de una serie criterios como los límites geométricos, el esquema de corte y el tipo de campos de fuerza a manejar. Todas estas características se eligen caso a caso, ya que cada opción tiene sus ventajas y desventajas.

Partiendo de esta representación, es posible realizar diversas simulaciones de dinámica molecular. Para el presente trabajo es de paricular interés la simulación de minimización de energía.

##### ITP
_Include Topology_ es un archivo de descripción de topología usado por GROMACS. Este archivo incluye una completa descripción de las interacciones internas de la proteína y es requerido para realizar simulaciones de dinámica molecular. [[@itp15]]


### Biopython
Biopython es un conjunto de herramientas para Bioinformática escritas en Python por un grupo internacional de desarrolladores.

Es un esfuerzo de colaboración para desarrollar librerías para el lenguaje Python que se enfoca en las necesidades actuales y futuras de la Bioinformática. Contiene clases que representan secuencias biológicas y secuencias de anotaciones. Es capaz de leer y escribir varios formatos. [[@cock09]]




## Externos
### LISE
LISE es un servidor web y aplicación de escritorio con un nuevo método para la predicción de sitios de unión en proteínas. Se diferencia de un número de servidores disponibles actualmente para tales predicciones en dos aspectos. En primer lugar, en lugar de basarse en el conocimiento de estructuras de proteínas similares, la identificación de cavidades superficiales o estimación de la energía de enlace, LISE calcula una puntuación contando motivos geométricos extraídos de subestructuras de las redes de interacción de conexión átomos de la proteína y el ligando. Estos motivos de la red tienen en cuenta  propiedades espaciales y fisicoquímicas de los átomos de la proteína de la superficie a interactuar con el ligando. En segundo lugar, LISE ha sido probado más a fondo, con una base de datos no redundante con más de 2000 proteinas. [[@xie12]]

La eficacia de LISE fue comparada como parte de su presentación con varios otros métodos de predicción de sitios de acoplamiento. Sus resultados se encontraron siempre arriba en la puntuación asignada, particularmente en la predicción del mejor sitio. [[@xie12]]

Este software se ejecutará como una etapa previa al acoplamiento para determinar los puntos más probables de unión en la macromolécula y obtener el archivo PDB que los describa.

#### Pruebas
En su versión de aplicación web, LISE recibe la molécula a analizar ya sea como un archivo de estructura en formato PDB o mediante una búsqueda usando el identificador de la molécula. Los resultados los devuelve en dos versiones: en tres cavidades como conjuntos de puntos y como una serie de 10 puntos representativos de las cavidades. Tras realizar el análisis, se muestran ambas representaciones en 3D en un applet JMol. Se ofrece también la opción de descargar el archivo PDB con los resultados añadidos como pseudoátomos

En la figura \ref{liseimg}) se muestra a la izquierda el resultado como tres clústeres. A la derecha se limita a 10 puntos representativos. El coloreado de los resultados está en función de una valoración de cada posible cavidad.

![Visualización de las cavidades predecidas. \label{liseimg}](img/lise.png)

Para verificar el funcionamiento y la utilidad de la herramienta, se probó con la molécula de la ubiquitina, identificador '1UBQ'. Debido a que la intención es automatizar la prueba de sitios de unión, se considera más útil la representación como 10 puntos representativos, ya que evita la necesidad de un algoritmo de agrupación para delimitar cada cavidad o la exhaustiva tarea de probar cada punto de los clústeres como sitio posible de unión. Para el caso de esta proteína, la sección de anotaciones aportada por la herramienta queda como sigue.

~~~
HETATM    0  R   ClA     0      34.000  26.000  26.000 99.99 14.64
HETATM    0  R   ClB     1      22.000  36.000  20.000 99.99 14.02
HETATM    0  R   ClC     2      35.000  27.000   4.000 99.99 14.01
HETATM    0  R   ClD     3      42.000  32.000  27.000 99.99 13.97
HETATM    0  R   ClE     4      24.000  19.000  23.000 99.99 13.93
HETATM    0  R   ClF     5      18.000  30.000  14.000 99.99 13.91
HETATM    0  R   ClG     6      41.000  24.000  22.000 99.99 13.91
HETATM    0  R   ClH     7      34.000  33.000  31.000 99.99 13.86
HETATM    0  R   ClI     8      21.000  20.000   5.000 99.99 13.65
HETATM    0  R   ClJ     9      33.000  18.000  23.000 99.99 13.46
~~~

La designación `HETATM` corresponde una categoría de coordenadas químicas no estándar de acuerdo a la especificación del formato PDB. La segunda columna indica si se encuentra a hasta $4 \dot{A}$ del átomo más cercano de la molécula. La cuarta columna corresponde al clúster al que pertenece el punto característico. En la quinta columna se define un identificador para cada predicción. Las siguientes tres columnas son las coordenadas X, Y y Z, respectivamente, del punto. La novena columna es la distacia al átomo más cercano de la molécula. La última columna es la valoración de la predicción, siendo mejor valorada a mayor valor.



### ATB
Automated Topolody Builder (ATB) es un software web que facilita la construcción de archivos que describen la topología de una biomolécula. Las aplicaciones pueden ser el estudio de ligandos y el cálculo de energía libre en complejos. Genera un archivo de topología ITP que es compatible con GROMACS, razón por la cuál se eligió.

Requiere como entrada un archivo PDB que incluya todos los hidrógenos. [[@atb16]]
