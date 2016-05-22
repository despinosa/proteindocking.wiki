# Valoración y optimización de soluciones
## Backlog
1. Diseño del cromosoma a utilizar en el algoritmo genético con estructura de población en capas según edad.
2. Modelado de diseño: Actualización del diagrama de clases.
3. Modelado de diseño: Actualización del diagrama de componentes.
4. Modelado de diseño: Actualización del diagrama de secuencias.
5. Actualización de las reglas de negocio.


## Modelos de diseño
### Diagrama de clases
#### Módulo `Bio`
Biopython es un módulo que usamos para acceder a métodos ya desarrollados por expertos usados en el tratamiento y procesamiento de informacíón especializada obtenida en los archivos PDB. Se usa la clase `Structure` que está compuesta por la clase `Model` que se compone de `Chain` que se compone de `Residue` que a su vez está formada de `Atom`. Se usa la clase `PDBparser` que produce un objeto `Structure`, que puede ser usado para acceder a la información atómica del archivo PDB de manera conveniente.

#### Clase _`DockingProblem`_
Es una clase abstracta que define el problema de acoplamiento y, tras la ejecución del algoritmo de predicción, su solución. Cuando recibe la señal correspondiente, carga el ligando con `load_ligand`, carga la proteína con `load_protein` y carga las cavidades con `load_cavities`. `encode` Codifica el problema en un arreglo de longitud 6, se construye una _ruleta_ de selección para determinar la cavidad a probar en una solución propuesta. También se definen los límites superior e inferior de cada posición del arreglo. La función `fitness` ae encarga de calificar el complejo acoplado en función de cuánta energía libre resultante. `estimate_progress` devuelve el ratio del avance de la solución al problema de acoplamiento. `solve` inicia la solución del problema.

#### Clase `DockedPair`
Representa una posible solución al problema de acoplamiento. Contiene la información de un par acoplado.

##### Atributo `structure`
Estructura del complejo ligado.

##### Atributo `ligand`
Cadena del ligando.

##### Atributo `protein`
Cadena de la proteina.

##### Atributo `cavities`
Cadena de las cavidades de la proteína.

##### Método `decode`
Transforma el objeto `DockedPair` a la solución correspondiente al arreglo de 6 numeros reales dado.

##### Método `free_energy`
Devuelve la energía libre del complejo acoplado.

#### `ALPSDocking`
Implementación de la clase ALPS para el problema de acoplamiento.
`estimate_progress` estima el ratio del avance de la solución. `solve` inicia el proceso de solución.

#### `Chromosome`
Chromosome son los individuos solución, es la abstracción en un arreglo de las propuestas de solución al problema. `birth` define en cuándo se creó el individuo. `score` es la calificación otorgada al individuo. `fitness` define la función con la asigna al score y `mutate` define como muta el individuo.

#### `ALPS`
ALPS es una clase abstracta contiene toda la lógica del algoritmo genético que se dedicará a explorar el espacio de soluciones en busca de la mejor. `pop_size` es el tamaño de la población, `tourn_size` es el tamaño del torneo, `mutate_cycles` es el número de ciclos de mutación, `preservar` son los individuos que se preservan en el elitismo (cuando aplica), `reprod_cycles` son los ciclos de reproducción, `n_parents` es en número de padres requerido para el método de cruza, `max_generations` es el límite de generaciones,`generation` es el número de generación actual,  `limits` son los límites superior e inferior para los individuos, `layers` son las capas del algoritmo.
`stop_condition` describe la condición de paro para el algoritmo, `crossover` define la cruza para dar a luz a un nuevo individuo, `elitismo` es el método de selección del elitismo, `fitness` es el método que califica al individuo, `start_layers` inicializa las capas, `join_layers` envía la señal de join actual a los hilos.

#### `ALPStest`
Es una clase que implementa ALPS para una función de prueba. Las funciones objetivo que se implementaron son `levi`, `easom` y `rastrigin`.

#### `ALPSLayer`
Es una capa de ALPS. `name` en el nombre del hilo sobre el que se ejecuta la capa. `max_age` él límite superior de edad que puede tener un individuo en esa capa, `prev_layer` es la capa anteriro, `next_layer` es la capa siguiente, `´population` es la población de la capa. `rand_pop` genera población aleatoriamente y sólo se ocupa para la capa 0, `redistribute` redistribuye la población en las capas según su edad, `iterate` corre una iteración del algoritmo genético, `reproduce` hace que reproduzca la población, `mutate` hace que la población mute, `run` inicia la ejecución del hilo de la capa.

#### `Thread`
Función de librería, es la implementación de un hilo en python.

#### `gmx`
Es una interfaz a la herramienta auxiliar GROMACS. `protein_file` es el archivo de la proteína, `forcefield` es el campo de fuerza, `ligand_name` el identificador del ligando, `protein_ligand_box_file` es el archivo del par acoplado, `em_file` es un archivo de configuración, `files_route` la raiz del directorio de trabajo, `docked_files_route` la raiz de los archivos de acoplamiento, `docked_pair` el par acoplado, `protein_topology` archivo de topología que describe a la proteína, `cmd_hydrogens` comando que agrega los hidrógenos a una estructura PDB, `cmd_fitness` comando que devuelve el fitness. `nspaces` función que agrega n espacios a una cadea, `add_molecule` agrega una molécula al sistema, `generate_protein_topology` genera la topología de la proteína, `add_hydrogens` agrega hidrógenos a una estructura, `calculate_fitness` devuelve la energía libre del sistema.

![Diagrama de clases del sistema.](img/DiagramasUML2/Clases.png) \

### Diagramas de actividades
#### Diagrama de actividades de la carga de los archivos.

1. El usuario selecciona los archivos PDB de la proteína, del ligando y de las cavidades de la proteína.
2. El usuario presiona el botón "Realizar acoplamiento".
3. La interfaz de PyMol crea un objeto ALPSmain.
4. ALPSDocking carga los archivos y los valida.
5. Si los archivos no son válidos, envía a la interfaz un mensaje de error indicando el archivo que no es válido.
6. Si los archivos son válidos se crea el hilo para iniciar la ejecución del algoritmo.

![Diagrama de actividades de la carga de archivos.](img/DiagramasUML2/ActivityDiagram1.png) \

#### Diagrama de actividades del algoritmo genético.
1. ALPSLayer inicializa una población inicial.
2. ALPSLayer realiza el elitismo.
3. ALPSLAyer hace la reproducción.
4. Chromosome muta a los individuos.
5. gmx calcula el fitness del individuo.

![Diagrama de actividades del algoritmo genético.](img/DiagramasUML2/ActivityDiagram2.png) \

#### Diagrama de actividades general.
1. Una vez hecha la carga de los archivos PDB, ALPSDocking inicializa el hilo de la capa.
2. Se inicializa la capa.
3. se revisa la condición de paro, y mientras esta no se cumpla:
4. Se ejecuta el algoritmo genético en ALPSLayer.
5. ALPSLayer redistribuye la población.
6. ALPSDocking hace el join de las capas.

![Diagrama de actividades general.](img/DiagramasUML2/ActivityDiagram3.png) \



### Diagrama de componentes
1. Nombre del componente: DockingProblem
  - Descripción: Son las clases DockingProblem, DockedPair y gmx. Son la mayoría de clases que se encargan de la parte bioinformática de la solución propuesta.
  - Puertos:
    * Entrada de usuario: Los archivos que fueron elegidos por el usuario serán.
    * Preprocesamiento de dinámica molecular: A partir de la información obtenida del procesamiento se obtendrá información adicional de dinámica molecular.
    * Entrada de dinámica molecular.
  - Interfaces:
    * Parseo de archivos de entrada: Se obtendrá la información más relevante de los archivos de entrada mediante un procesamiento usando PDBParser.
    * Agregar hidrógenos: Mediante el programa externo gromacs se van a agregar hidrógenos que fueron pasados por alto en el archivo PDB.
    * Generación de topología: El programa gromacs generará la topología necesaria para la solución.
    * Preprocesamiento de dinámica molecular.
    * Análisis de dinámica molecular.
    * ALPSDocking: Interfaz entre DockingProblem y ALPS

2. Nombre del componente: ALPS
  - Descripción: Son las clases ALPS, chromosome y ALPSLayer. Son la parte de la solución que implementan el algoritmo ALPS.
  - Interfaces:
    * Se conecta mediante ALPSDocking al componenete DockingProblem.

3. Nombre del componente: PDBParser
  - Descripción: Función de la librería biopython que extrae información relevante de los archivos PDB de entrada.
  -Interfaces:
    * Parseo de archivos de entrada: Se obtendrá la información más relevante de los archivos de entrada mediante un procesamiento usando PDBParser.

4. Nombre del componente: Gromacs
  - Descripción: Programa externo usado para funciones de bioinformática.
  - Interfaces: 
    * Agregar hidrógenos: Mediante el programa externo gromacs se van a agregar hidrógenos que fueron pasados por alto en el archivo PDB.
    * Generación de topología: El programa gromacs generará la topología necesaria para la solución.
    * Preprocesamiento de dinámica molecular.
    * Análisis de dinámica molecular.

5. Nombre del componente: ALPSDocking
  - Descripción: Es el componente que une a DockingProblem con ALPS

![Diagrama de componentes del sistema.](img/DiagramasUML2/ComponentDiagram1.png) \

###Diagrama de secuencia

1. ALPSDocking crea un ALPS.
2. ALPSDockign crea ALPSLayers.
3. ALPSDocking crea un DockingPRoblem.
4. ALPSDocking crea un PDBparser.
5. ALPSDocking envía un mensaje a GMX para iniciarlo.
6. GMX envía una señal a ALPSDoking.
7. ALPSDocking crea un folder.
8. ALPSDocking inicia un hilo.
9. ALPSDocking inicia un hilo para una capa.
10. ALPSLayer revisa la condición de paro.
11. ALPSLAyer hace un iterate.
12. ALPSLayer hace un ciclo para las cruzas.
13. ALPSLayer crea la cruza para Chromosome.
14. Chromosome ejecuta fitness.
15. Chromosome envía fitness a ALPSDocking.
16. ALPSDocking pide a DockedPair que se decodifique el cromosoma.
17. DockedPair decodifica el cromosoma.
18. DockedPair transforma el ligando.
19. ALPSDocking pide calcular la energía libre.
20. DockedPair ejecuta free_energy.
21. DockedPair crea un PDBOut. 
22. PDBOut prepara la estructura.
23. PDBOut guarda la estructura.
24. DockedPair pide a GMX que calcule la energía libre.
25. GMX envía la energía a DockedPair.
26. DockedPair envía la energía a ALPSDocking.
27. ALPSDocking envía el score a chromosome.
28. Chromosome envía la cruza a ALPSLayer.
29. ALPSLayer ejecuta el elitismo.
30. ALPSLayer inicia un ciclo para cada ciclo de mutación.
31. ALPSLayer inicia la mutación.
32. Chromosome hace la mutación.
32.1. Se recalcula el score de la misma manera que arriba.
33. Chromosome envía el individuo mutado a ALPSLayer.
34. ALPSLayer ejecuta la función de redistribución.
35. ALPSDocking hace join a las capas de ALPSLayer.
36. ALPSLayer envía a ALPSDocking el mejor individuo.

![Diagrama de secuencia del sistema.](img/DiagramasUML2/SequenceDiagram1.png) \

## Pruebas
La implementación del algoritmo genético con ALPS se probó con un par de funciones de optimización considerardas difíciles de minimizar. Son, además, similares al problema de acoplamiento en cuanto al tamaño del espacio de búsqueda y interés de encontrar un punto en particular con valor óptimo.

En ambos casos se usó un factor de esquema de envejecimiento de 3, las poblaciones eran de 35 individuos, con una taza de mutación de 0.1 y 7 capas.

Se observa que el algoritmo genético con ALPS es, en realidad, una gran herramienta de exploración de soluciones óptimas en espacios de búsqueda muy grandes, pues con las relativamente pocas iteraciones se llegó a una muy buena aproximación al óptimo global. Se concluye, también, que mantiene su utilidad al enfrentarse a casos extremos como la falta de variedad en los valores de la función objetivo en el caso de la de Easom o como la abundancia de mínimos locales en la de Rastregin.

### Easom
La función de Easom es comunmente usada para probar algoritmos de optimización. Es constante en casi todo el plano y el mínimo global tiene un área pequeña en relación al espacio de búsqueda. [[@easom15]]

El problema de minimización está dado por:
$$f(x) = -cos(x_1)cos(x_2) exp(-(x_1 - \pi)^2 - (x_2 - \pi)^2)$$
$$\text{mínimo en} f(\pi, \pi) = -1$$

![Gráfica de la función de Easom.](img/easom.png) [[@easom15]] \

En la imagen \ref{easom_prueba} se muestran los mejores individuos obtenidos por capa y al final el mejor individuo tiene una aptitud de -0.98. Se nota claramente cómo las soluciones van convergiendo hacia el óptimo global a pesar de que el espacio de búsqueda es amplio.

![Gráfica de los mejores individuos por iteración de la ejecución del algoritmo para la función de Easom.\label{easom_prueba}](img/pruebas/easom.jpg) \


### Rastrigin
La función de Rastrigin es una función descrita por el matemático del mismo nombre que es usada comunmente para probar algoritmos de optimización debido a que tiene varios mínimos locales. Es altamente multimodal pero los mínimos están distribuidos regularmente. [[@rastrigin15]]

Esta función es destacable en su similitud al problema de acoplamiento molecular, central en este trabajo, tanto en la dimensionalidad del problema, como en el carácter multimodal del espacio de soluciones.

El problema es de minimización dado por la función:

$$f(x_1 \cdots x_n) = 10n + \sum_{i=1}^n (x_i^2 -10cos(2\pi x_i))$$
$$-5.12 \leq x_i \leq 5.12$$
$$\text{mínimo en }f(0, \cdots, 0) = 0$$ 

![Gráfica de la función de Rastrigin para dos variables](img/rastrigin.png) [[@rastrigin15]] \

En la imagen \ref{rastrigin_prueba} se aprecian los mejores individuos de cada iteración. Se aprecia claramente cómo las soluciones van convergiendo rapidamente hacia el óptimo global y al final de la ejecución el mejor individuo tiene una aptitud de 0.79.

![Gráfica de los mejores individuos por iteración de la ejecución del algoritmo para la función de Rastrigin.\label{rastrigin_prueba}](img/pruebas/rastrigin.jpg) \
