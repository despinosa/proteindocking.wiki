# Iteración 1: Generación de predicciones de acoplamiento
## Backlog
1. Definición del algoritmo de búsqueda de cavidades posibles de la proteína.
2. Definición y diseño del cromosoma a utilizar en el algoritmo genético con estructura de población en capas según edad.
3. Desarrollo de analizador de archivos PDB.
4. Modelado de diseño: Diagrama de clases.
5. Modelado de diseño: Diagrama de actividades.
6. Modelado de diseño: Diagrama de secuencias.
7. Modelado de diseño: Diagrama de componentes.
8. Definición de analizador de cavidades.
9. Definición de analizador de flexibilidad.


## Modelos de diseño
### Diagrama de clases
Figura \ref{clases_it1}.

#### Clase `Molecule`
Representación interna de una molécula. Corresponde a la estructura descrita en el archivo PDB `pdb_file`. Se compone de estructuras secundarias `SecStructure` organizadas en una colección por definir.

#### Clase `Protein`
Molécula de tipo proteína. Es una especialización de `Molecule` que corresponde a la macromolécula a donde se acoplará el ligando. Añade una lista de sus cavidades en `cavities`.

#### Clase `Ligand`
Molécula de tipo ligando. Es una especialización de `Molecule` que corresponde al ligando que se va a acoplar a la proteína. Añade una estructura alternativa `alternate_structure`, donde se guardarán las coordenadas del modo normal que se va a analizar.

#### Clase `SecondaryStructure`
Estructura secundaria de las que se compone una molécula. Puede ser de los tipo `type`: 'Helix', 'Sheet' o 'Joint'. Tiene una lista de los residuos que la componen en `residue_chain` y unas coordenadas del punto donde termina `ending_point`. Además tiene una relación con las estructuras anterior en la cadena de la molécula en `prev_structure`.

#### Clase `PDBParser`
Analizador de archivos PDB. Sirve para obtener el objeto `Molecule` descrito en el archivo de estructura PDB `pdb_file`; será `Protein` o `Ligand` de acuerdo al valor en `type`. Lanza una excepción `ValueError` si falla la verificación de la regla de negocio _Archivos PDB_.

#### Clase `Complex`
Complejo proteína-ligando característico del acoplamiento a predecir. Define el problema de acoplamiento y, tras la ejecución del algoritmo de predicción, su solución. Cuando recibe la señal correspondiente, carga una molécula con `load_molecule`, empleando un analizador `PDBParser`. Realiza el análisis previo a la predicción en `analyze_molecules`, i.e. el análisis de cavidades para la proteína y de modos normales para el ligando. Tras la ejecución del algoritmo de acoplamiento, contiene el archivo PDB del complejo acoplado en `pdb_file`.

#### Clase _`DockingAlgorithm`_
Algoritmo abstracto de predicción de acoplamiento. Define las características esperadas del método de predicción de acoplamiento, consiguiendo una abstracción de la implementación del algoritmo de optimización. Contiene la definición de la codificación `encoding` a utilizar en el algoritmo de optimización y la función objetivo `scoring`. Es una especialización de `Thread`, de modo que el algoritmo de optimización se ejecute como hilo. Estima el progreso de la optimización en `estimate_progress`. Recibe las señales para iniciar el acoplamiento y mostrar el progreso y envía la señal de acoplamiento terminado.

#### Clase `ALPS`
Implementación del algoritmo de predicción usando un algoritmo genético con población separada en capas de edad. Se compone de una serie de capas de edad `layers`, donde se ejecutan las rutinas del algoritmo genético. Genera las capas de edad en `generate_layers` y las redistribuye en `distribute_layers`.

#### Clase `ALPSLayer`
Capa de edad de ALPS. Se compone de una colección `population` de cromosomas con un rango de edad limitado por `max_age`. Crea una nueva generación del algoritmo genético con `new_generation` para después seleccionar los más aptos con `perform_selection`. Se relaciona con la siguiente capa de edad `next_layer` para distribuir los individuos que excedan la edad límite en con `distribute_population`.

#### Clase `Chromosome`
Cromosoma del algoritmo genético. Es una especialización de `numpy.array`, añadiendo una puntuación de la solución `score`, así como el método de obtenerla en `scoring`. Puede mutar con `mutate` durante la ejecución del algoritmo genético y su edad `age` requerida para el algoritmo ALPS.

![Diagrama de clases del sistema. \label{clases_it1}](img/DiagramasUML/ClassDiagram/clases.png)


### Diagramas de actividades
Figura \ref{ac_diag_gral_it1}.

Descripción:

1. El usuario tiene que cargar, mediante la interfaz gráfica integrada a PyMOL un archivo PDB del ligando y de la proteína a acoplar.
2. La interfaz mandará a llamar al PDBParser, el cual validará los archivos PDB y cargará la información del ligando y la proteína necesaria para realizar el acoplamiento.
3. En caso de que alguno de los archivos PDB sea inválido, la interfaz gráfica avisará al usuario.
4. Si son válidos los archivos, la interfaz habilitará el botón de realizar acoplamiento, el cual será presionado por el usuario.
5. Al empezar el acoplamiento se creará una instancia del algoritmo de acoplamiento, en este caso ALPS.
6. Durante el proceso se mandarán señales asíncronas a la interfaz gráfica de manera que se pueda visualizar el progreso del algoritmo.
7. Una vez terminado el proceso la interfaz gráfica mostrará los resultados utilizando el visor molecular de PyMOL.
8. La interfaz le dará la opción al usuario de guardar o no la configuración del complejo acoplado.

![Diagrama de actividades general del sistema. \label{ac_diag_gral_it1} ](img/DiagramasUML/ActivityDiagram/ActivityDiagram_general.png)

#### Carga de moléculas
Figura \ref{ac_diag_1_it1}.

Descripción:

1. El usuario carga el archivo PDB de la proteína, después la interfaz manda una señal para crear la instancia de un complejo.
2. El complejo crea la instancia de una proteína, valida el archivo PDB cargado y si es válido guarda la información necesaria de la proteína en su instancia.
3. Si el archivo no es válido manda un mensaje al usuario.
4. Si el archivo es válido se termina el flujo.

![Diagrama de actividades para el caso de uso de carga de moléculas. \label{ac_diag_1_it1} ](img/DiagramasUML/ActivityDiagram/ActivityDiagram_1.png)

#### Acoplamiento
Figura \ref{ac_diag_2_it1}.

Descripción:

1. La interfaz gráfica de usuario manda la señal al algoritmo ALPS.
2. El algoritmo ALPS crea la instancia de la proteína.
3. El algoritmo ALPS crea la instancia del ligando.
4. Una vez obtenido los puntos flexibles del ligando y las cavidades de la proteína se codifica el cromosoma.
5. Al hacer dicho procesamiento se inicia el algoritmo de acoplamiento ALPS.
6. Asíncronamente se manda la señal a la interfaz gráfica de usuario el progreso del algoritmo.
7. La interfaz gráfica muestra el progreso al usuario.
8. Una vez terminado el proceso de acoplamiento se manda un mensaje a la interfaz gráfica de que se ha terminado la ejecución del algoritmo.

![Diagrama de actividades para el caso de uso de acoplamiento. \label{ac_diag_2_it1} ](img/DiagramasUML/ActivityDiagram/ActivityDiagram_2.png)

#### Visualización
Figura \ref{ac_diag_3_it1}.

Descripción:

1. El usuario visualiza el complejo acoplado.
2. El usuario decide si guardará el archivo PDB del complejo acoplado.
3. En caso de que decida guardar el complejo, la interfaz gráfica mandará un mensaje donde se podrá escoger la ruta donde se guardará el archivo PDB.
4. Se guardará el archivo PDB.
5. En caso de que no decida guardarlo se termina el flujo.

![Diagrama de actividades para el caso de uso de visualización. \label{ac_diag_3_it1} ](img/DiagramasUML/ActivityDiagram/ActivityDiagram_3.png)

### Diagramas de secuencias
#### Carga de moléculas
Figura \ref{sec_carga_it1}.

Actores: Usuario, PyMOL

Descripción(Escenario):

1. El usuario da click en el botón de cargar molécula, ya sea proteína o ligando.
2. PyMOL ejecuta el evento y abre un selector de archivos.
3. El usuario escoge el archivo PDB a cargar.
4. PyMOL manda a llamar el evento cargar molécula, en el cual se instanciará la clase Complex, el cual instanciará una proteína o ligando, según sea el caso.
5. Al instanciar una proteína o ligando, el constructor validará la estructura del archivo PDB y guardará los datos necesarios utilizando la clase PDBParser.
6. PyMOL mandará un mensaje al usuario una vez validados los archivos.

![Diagrama de secuencia para el caso de uso de carga de moléculas. \label{sec_carga_it1} ](img/DiagramasUML/SequenceDiagrams/Carga.png)

#### Acoplamiento
Figura \ref{sec_acoplamiento_it1}.

Actores: Usuario, PyMOL

Descripción(Escenario):

1. El usuario da click en el botón de realizar acoplamiento.
2. PyMOL manda la señal de empezar el acoplamiento y crea la instancia del algoritmo de acoplamiento.
3. El algoritmo de acoplamiento crea la instancia del algoritmo ALPS.
4. Se obtiene la instancia de la proteína y se checan las cavidades donde se puede acoplar el ligando.
5. Se obtiene la instancia del ligando y se realiza el análisis de flexibilidad del ligando.
6. El algoritmo ALPS genera las capas necesarias para ejecutar los algoritmos genéticos necesarios.
7. PyMOL muestra el progreso del algoritmo al usuario.
8. Cuando haya terminado de ejecutarse el algoritmo, PyMOL manda un mensaje al usuario de dicho evento.

![Diagrama de secuencia para el caso de uso de acoplamiento. \label{sec_acoplamiento_it1} ](img/DiagramasUML/SequenceDiagrams/Acoplamiento.png)

#### Visualización
Figura \ref{sec_visualizacion_it1}

Actores: Usuario, PyMOL

Descripción(Escenario):

1. El usuario da click en el botón visualizar complejo.
2. PyMOL manda a llamar la instancia del complejo donde se encuentra el resultado del acoplamiento.
3. Se devuelve el archivo PDB del complejo a PyMOL, en caso de que no se encuentre PyMOL mandará un mensaje de error.
4. PyMOL muestra el complejo acoplado en su visualizador molecular utilizando el archivo PDB del complejo.
5. PyMOL muestra un mensaje al usuario preguntando si quiere guardar el archivo PDB del complejo acoplado en su computadora.
6. En caso de que el usuario quiera guardar el archivo, PyMOL guarda el archivo PDB en una ruta previamente especificada del sistema.

![Diagrama de secuencia para el caso de uso de visualización. \label{sec_visualizacion_it1} ](img/DiagramasUML/SequenceDiagrams/Visualizacion.png)


### Diagrama de componentes
Figura \ref{componentes_it1}.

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
    + `numpy`: Se empleará un paquete de Python comúnmente usado en cómputo científico llamado `numpy`. El cual ofrece un gran número de funciones matemáticas y mayor soporte para arreglos multi-dimensionales.

![Diagrama de componentes del sistema. \label{componentes_it1}](img/DiagramasUML/ComponentDiagram/ComponentDiagram_v1.png)



## Notas de implementación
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
