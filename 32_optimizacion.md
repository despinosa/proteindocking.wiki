# Valoración y optimización de soluciones
## Backlog
1. Diseño del cromosoma a utilizar en el algoritmo genético con estructura de población en capas según edad.
2. Modelado de diseño: Actualización del diagrama de clases.
3. Modelado de diseño: Actualización del diagrama de componentes.
4. Modelado de diseño: Actualización del diagrama de secuencias.
5. Actualización de las reglas de negocio.


## Modelos de diseño
### Diagrama de clases
`Molecule`
  ~ Representación interna de una molécula. Corresponde a la estructura descrita en el archivo PDB `pdb_file`. Se compone de estructuras secundarias `SecStructure` organizadas en una colección por definir.

`Protein`
  ~ Molécula de tipo proteína. Es una especialización de `Molecule` que corresponde a la macromolécula a donde se acoplará el ligando. Añade una lista de sus cavidades en `cavities`.

`Ligand`
  ~ Molécula de tipo ligando. Es una especialización de `Molecule` que corresponde al ligando que se va a acoplar a la proteína. Añade una estructura alternativa `alternate_structure`, donde se guardaran las coordenadas del modo normal que se va a analizar.

`SecondaryStructure`
  ~ Estructura secundaria de las que se compone una molécula. Puede ser de los tipo `type`: 'Helix', 'Sheet' o 'Joint'. Tiene una lista de los residuos que la componen en `residue_chain` y unas coordenadas del punto donde termina `ending_point`. Además tiene una relación con las estructuras anterior en la cadena de la molécula en `prev_structure`.

`PDBParser`
  ~ Analizador de archivos PDB. Sirve para obtener el objeto `Molecule` descrito en el archivo de estructura PDB `pdb_file`; será `Protein` o `Ligand` de acuerdo al valor en `type`. Lanza una excepción `ValueError` si falla la verificación de la regla de negocio _Archivos PDB_.

`Complex`
  ~ Complejo proteína-ligando característico del acoplamiento a predecir. Define el problema de acoplamiento y, tras la ejecución del algoritmo de predicción, su solución. Cuando recibe la señal correspondiente, carga una molécula con `load_molecule`, empleando un analizador `PDBParser`. Realiza el análisis previo a la predicción en `analyze_molecules`, i.e. el análisis de cavidades para la proteína y de modos normales para el ligando. Tras la ejecución del algoritmo de acoplamiento, contiene el archivo PDB del complejo acoplado en `pdb_file`.

_`DockingAlgorithm`_
  ~ Algoritmo abstracto de predicción de acoplamiento. Define las características esperadas del método de predicción de acoplamiento, consiguiendo una abstracción de la implementación del algoritmo de optimización. Contiene la definición de la codificación `encoding` a utilizar en el algoritmo de optimización y la función objetivo `scoring`. Es una especialización de `Thread`, de modo que el algoritmo de optimización se ejecute como hilo. Estima el progreso de la optimización en `estimate_progress`. Recibe las señales para iniciar el acoplamiento y mostrar el progreso y envía la señal de acoplamiento terminado.

`ALPS`
  ~ Implementación del algoritmo de predicción usando un algoritmo genético con población separada en capas de edad. Se compone de una serie de capas de edad `layers`, donde se ejecutan las rutinas del algoritmo genético. Genera las capas de edad en `generate_layers` y las redistribuye en `distribute_layers`.

`ALPSLayer`
  ~ Capa de edad de ALPS. Se compone de una colección `population` de cromosomas con un rango de edad limitado por `max_age`. Crea una nueva generación del algoritmo genético con `new_generation` para después seleccionar los más aptos con `perform_selection`. Se relaciona con la siguiente capa de edad `next_layer` para distribuir los individuos que excedan la edad límite en con `distribute_population`.

`Chromosome`
  ~ Cromosoma del algoritmo genético. Es una especialización de `numpy.array`, añadiendo una puntuación de la solución `score`, así como el método de obtenerla en `scoring`. Puede mutar con `mutate` durante la ejecución del algoritmo genético y su edad `age` requerida para el algoritmo ALPS.

![Diagrama de clases del sistema.](img/DiagramasUML2/Clases.png) \ 


### Diagrama de componentes
1. Nombre del componente: PyMOL
  - Descripción: En el software libre PyMOL implementaremos los métodos necesarios para integrar nuestro sistema.
  - Puertos:
    * GUI: El componente estará integrado al software libre PyMOL.
  - Interfaces:
    * Load molecules: Se implementarán los métodos que crearán la instancia de complex, en el cual se cargarán las biomoléculas.
    * Run docking algorithm: Se implementarán los métodos que den la señal para empezar la ejecución del algoritmo.

2. Nombre del componente: Complex
  * Descripción: Este componente dependerá de la interfaz analizador de moléculas, la cual creará la instancia de las biomoléculas a utilizar.
  * Interfaces:
    + Molecule analyzer: Implementará los métodos con los cuales se crearan las instancias de las biomoléculas.

3. Nombre del componente: DockingAlgorithm
  * Descripción: En este componente crearemos la instancia de nuestro algoritmo evolutivo a utilizar.
  * Puertos:
    + Thread: Se implementará la clase Thread para realizar la paralelización del algoritmo.
  * Interfaces:
    + EA implementation: Se implementará los métodos para poder instanciar y utilizar el algoritmo evolutivo ALPS.

4. Nombre del componente: Molecule
  * Descripción: Este componente implementará el analizador de cavidades y el analizador de flexibilidad, también aquí se cargará la información de las biomoléculas.  
  * Interfaces:
    + Analizador de cavidades: Se implementarán funciones para cargar el archivo con las coordenadas de las posibles cavidades de la proteína.
    + Analizador de flexibilidad: Se implementarán funciones para cargar el archivo con las coordenadas de los frames del modo normal.

5. Nombre del componente: ALPS
  * Descripción: En este componente se crearán todos los atributos y métodos necesarios para ejecutar el algoritmo de acoplamiento molecular.
  * Puertos:
    + numpy: Utilizaremos un paquete de Python comúnmente usado en cómputo científico llamado numpy. El cual ofrece un gran número de funciones matemáticas y mayor soporte para arreglos multi-dimensionales.

![Diagrama de componentes del sistema.](img/DiagramasUML2/ComponentDiagram1.png) \ 

