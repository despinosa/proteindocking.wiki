# Integración con PyMOL e interfaz de usuario
## Backlog
1. Diseño del cromosoma a utilizar en el algoritmo genético con estructura de población en capas según edad.
2. Modelado de diseño: Actualización del diagrama de componentes.
3. Modelado de diseño: Actualización del diagrama de secuencias.
4. Actualización de las reglas de negocio.
5. Desarrollo de plugin con PyMOL.

## Modelos de diseño
### Diagrama de clases
`Biopython`
  ~ Biopython es un módulo que usamos para acceder a métodos ya desarrollados por expertos usados en el tratamiento y procesamiento de informacíón especializada obtenida en los archivos PDB. Se usa la clase `Structure` que está compuesta por la clase `models` que se compone de `chains` que se compone de `residues` que a su vez está formada de `atoms`. Se usa la clase PDBparser que produce un objeto `Structure`, que puede ser usado para acceder a la información atómica del archivo PDB de manera conveniente.

`DockingProblem`
  ~ Clase abstracta. Define el problema de acoplamiento y, tras la ejecución del algoritmo de predicción, su solución. Cuando recibe la señal correspondiente, carga el ligando con `load_ligand`, carga la proteína con `load_protein` y carga las cavidades con `load_cavities`. `encode` Codifica el problema en un arreglo de longitud 6, se construye una _ruleta_ de selección para determinar la cavidad a probar en una solución propuesta. También se definen los límites superior e inferior de cada posición del arreglo. La función `fitness` ae encarga de calificar el complejo acoplado en función de cuánta energía libre resultante. `stimate_progress` devuelve el ratio del avance de la solución al problema de acoplamiento. `solve` inicia la solución del problema.

`DockedPair`
  ~ `structure` es la estructura del complejo ligado, `ligand` es la cadena del ligando, `protein` contiene la cadena de la proteina y `cavities` la cadena de las cavidades de la proteína. `decode` es la decodificación de arreglo de 6 números en un complejo acoplado y `free_energy` devuelve la energía libre del complejo acoplado.

`ALPSDocking`
  ~ Implementación de la clase APLS para el problema de acoplamiento `estimate_progres` estima el ratio del avance de la solución. `solve` inicia el proceso de solución.

`Chromosome`
  ~ Chromosome son los individuos solución, es la abstracción en un arreglo de las propuestas de solución al problema. `birth` define en cuándo se creó el individuo. `score` es la calificación otorgada al individuo. `fitness` define la función con la asigna al score y `mutate` define como muta el individuo.

`ALPS`
  ~ ALPS es una clase abstracta. ALPS es el algoritmo genético que se dedicará a explorar el espacio de soluciones en busca de la mejor. `pop_size` es el tamaño de la población, `tourn_size` es el tamaño del torneo, `mutate_cycles` es el número de ciclos de mutación, `preservar` son los individuos que se preservan en el elitismo (cuando aplica), `reprod_cycles` son los ciclos de reproducción, `n_parents` es en número de padres requerido para el método de cruza, `max_generations` es el límite de generaciones,`generation` es el número de generación actual,  `limits` son los límites superior e inferior para los individuos, `layers` son las capas del algoritmo.
  `stop_condition` describe la condición de paro para el algoritmo, `crossover` define la cruza para dar a luz a un nuevo individuo, `elitismo` es el método de selección del elitismo, `fitness` es el método que califica al individuo, `start_layers` inicializa las capas, `join_layers` envía la señal de join actual a los hilos.

`ALPStest`
  ~ Es una clase que implementa ALPS para una función de prueba. `limits` son los límites inferioir y superior del cromosoma. `setup` método que se espera que se invoque en el constructos. Las funciones objetivo que se implementaron son `levi`, `easom` y `rastrigin`.

`ALPSLayer`
  ~ Es una capa de ALPS. `name` en el nombre del hilo sobre el que se ejecuta la capa. `max_age` él límite superior de edad que puede tener un individuo en esa capa, `prev_layer` es la capa anteriro, `next_layer` es la capa siguiente, `´population` es la población de la capa. `rand_pop` genera población aleatoriamente y sólo se ocupa para la capa 0, `redistribute` redistribuye la población en las capas según su edad, `iterate` corre una iteración del algoritmo genético, `reproduce` hace que reproduzca la población, `mutate` hace que la población mute, `run` inicia la ejecución del hilo de la capa.

`Thread`
  ~ Función de librería, es la implementación de un hilo en python.

`gmx`
  ~ Es una interfaz a la aplicación gromacs. `protein_file` es el archivo de la proteína, `forcefield` es el campo de fuerza, `ligand_name` el identificador del ligando, `protein_ligand_box_file` es el archivo del par acoplado, `em_file` es un archivo de configuración, `files_route` la raiz del directorio de trabajo, `docked_files_route` la raiz de los archivos de acoplamiento, `docked_pair` el par acoplado, `protein_topology` archivo de topología que describe a la proteína, `cmd_hydrogens` comando que agrega los hidrógenos a una estructura PDB, `cmd_fitness` comando que devuelve el fitness. `nspaces` función que agrega n espacios a una cadea, `add_molecule` agrega una molécula al sistema, `generate_protein_topology` genera la topología de la proteína, `add_hydrogens` agrega hidrógenos a una estructura, `calculate_fitness` devuelve la energía libre del sistema.

`GUI`
  ~ Es la clase que instanciará el software PyMOL, la cual se encargará de mandar señales a algunos módulos del sistema para que se ejecuten. Contiene varios widgets como Labels, Texts, Buttons y Progress bar característicos de Tkinter, hereda de la clase Toplevel, y se le pasa un parámetro master.root, el cual será la ventana principal de PyMOL, contiene un método para sincronizar el módulo de acoplamiento con la barra de progreso del sistema, ya que se correran en diferentes hilos, de esta manera mostramos cuánto a avanzado el proceso de acoplamiento. 
`ALPSMain`
  ~ Es la clase que se correrá en un hilo por separado, al recibir la señal de la interfaz gráfica de usuario, únicamente se encargará de instanciar a la clase ALPSDocking y correr el método correspondiente para iniciar el acoplamiento, recibirá la ruta absoluta de los archivos necesarios para acoplar, la ruta donde se escribirá el archivo de salida y el campo de fuerza que se utilizará. También recibirá la cola para sincronizar el proceso de acoplamiento con la barra de progreso de la interfaz gráfica.

![Diagrama de clases del sistema.](img/DiagramasUML/ClassDiagram/clases_tercerait.png)

### Diagramas de actividades
#### Diagrama de actividades de la carga de los archivos.

Descripción:

1. El usuario selecciona los archivos PDB de la proteína, del ligando y de las cavidades de la proteína.
2. El usuario presiona el botón "Realizar acoplamiento".
3. La interfaz de PyMol crea un objeto ALPSmain.
4. ALPSDocking carga los archivos y los valida.
5. Si los archivos no son válidos, envía a la interfaz un mensaje de error indicando el archivo que no es válido.
6. Si los archivos son válidos se crea el hilo para iniciar la ejecución del algoritmo.

![Diagrama de actividades de la carga de archivos.](img/DiagramasUML2/ActivityDiagram1.png)

#### Diagrama de actividades del algoritmo genético.

Descripción:

1. ALPSLayer inicializa una población inicial.
2. Cada capa de ALPSLayer aplica elitismo a su población.
3. Cada capa de ALPSLayer aplica operadores de cruzamiento a su población.
4. La clase Chromosome muta al individuo respectivo, haciendo uso del factor de mutación.
5. La herramienta auxiliar GROMACS calcula el fitness del individuo.

![Diagrama de actividades del algoritmo genético.](img/DiagramasUML2/ActivityDiagram2.png)

#### Diagrama de actividades general.

Descripción:

1. Una vez hecha la carga de los archivos PDB, ALPSDocking inicializa el hilo de la capa.
2. Se inicializa la capa.
3. se revisa la condición de paro, y mientras esta no se cumpla:
4. Se ejecuta el algoritmo genético en ALPSLayer.
5. ALPSLayer redistribuye la población.
6. ALPSDocking hace el join de las capas.

![Diagrama de actividades general.](img/DiagramasUML2/ActivityDiagram3.png)

### Diagramas de secuencia

#### Carga de moléculas.

Actores: Usuario, PyMOL

Descripción(Escenario):

1. El usuario carga la ruta de los archivos necesarios para iniciar el acoplamiento: archivo PDB de la proteína, archivo PDB del ligando, archivo de topología del ligando y archivo PDB con las cavidades de la proteína.
2. Al cargar los archivos se validarán y se habilitará el botón de iniciar acoplamiento en caso de que sean válidos.
3. En caso de que no lo sean, la interfaz gráfica de usuario, mediante PyMOL, mostrará un mensaje de error al usuario.

![Diagrama de secuencia para el caso de uso de carga de moléculas.](img/DiagramasUML2/SD_Carga_ITER2.png)

#### Acoplamiento.

Actores: Usuario, Gromacs

Descripción (Escenario):

1. El usuario inicia el acoplamiento.
2. ALPSDocking instancía un objeto ALPS.
3. El objeto ALPS crea un número n de instancias del objeto ALPSLayer, el número de instancias se obtiene del archivo config.
4. ALPSDocking instancia un objeto DockingProblem, el objeto ALPSDocking hereda de ALPS y DockingProblem.
5. En el objeto DockingProblem se instanciará una clase PDBParser, la cual se encuentra en BioPython.
6. El objeto DockingProblem inicia el preprocesamiento llamando a la herramienta auxiliar GROMACS.
7. Para empezar el preprocesamiento, GROMACS crea una carpeta temporal donde copiará todos los archivos precargados en el sistema, necesarios para iniciar el algoritmo.
8. Una vez realizado el preprocesamiento se manda la señal a DockingProblem, el cual se correrá en un hilo.
9. Al iniciar ALPSDocking, empezará a correr ALPS.
10. ALPS corre cada objeto ALPSLayer en un hilo.
11. Cada capa de ALPSLayer empieza el ciclo iterate.
12. En cada iteración corrida se realizará el proceso de cruzamiento, el cual escogerá un número n de padres de la población existente.
13. Con los padres escogidos se tomarán parejas y se generarán dos hijos por cada pareja.
14. Se empezará el calculo del fitness.
15. Para dicho proceso primero se tendrá que decodificar el cromosoma.
16. Para decodificarlo se creará una instancia de DockedPair, el cual realizará la decodificación y guardará el resultado en un archivo PDB.
17. Teniendo dicho archivo PDB, mediante la clase estática GMX se calculará la energía libre del complejo.
18. Esa energía se regresa a la función de score, la cual sumará la energía calculada con el factor de score de la cavidad.
19. Aquí termina el proceso de cruzamiento.
20. El siguiente paso de la iteración será aplicar elitismo a la población.
21. Una vez aplicado el elitismo se construirá la nueva generación de la capa en que esté corriendo dicho proceso.
22. Al tener los nuevos individuos se mutarán de acuerdo a un factor de probabilidad, el cual se especifica en el archivo config del sistema.
23. Se calculará el fitness de los individuos mutados.
24. Se redistribuirá la población de acuerdo a su edad, los individuos que hayan pasado la edad máxima de alguna capa migrarán a la siguient capa, a menos que estén en la última capa.
25. Se repite el proceso hasta que se haya llegado al número máximo de generaciones.
26. Se asigna una propuesta de mejor individuo a la clase ALPS.
27. Al terminar el proceso se tendrá al mejor individuo en el atributo best de la clase ALPS.

![Diagrama de secuencia del sistema.](img/DiagramasUML/SequenceDiagrams/SequenceDiagram_iteraciontres.png)

#### Visualización.

Actores: Usuario, PyMOL

Descripción(Escenario):

1. El sistema devuelve el mensaje de que el acoplamiento fue exitoso.
2. El sistema devuelve la ruta del archivo PDB del par acoplado.
3. El usuario cierra el mensaje y puede visualizar el par acoplado utilizando el visor de moléculas PyMOL.

![Diagrama de secuencia para el caso de uso de visualización.](img/DiagramasUML3/SD_Vis.png)

### Diagrama de componentes
1. Nombre del componente: DockingProblem
  - Descripción: Son las clases DockingProblem, DockedPair y gmx. Son las clases que se encargan de la parte bioinformática de la solución propuesta.
  - Puertos:
    * Entrada de usuario: Los archivos que fueron elegidos por el usuario.
    * Preprocesamiento de dinámica molecular: A partir de la información obtenida del procesamiento se obtendrá información adicional de dinámica molecular.
    * Entrada de dinámica molecular.
  - Interfaces:
    * Parseo de archivos de entrada: Se obtendrá la información más relevante de los archivos de entrada mediante un procesamiento usando PDBParser.
    * Agregar hidrógenos: Mediante el programa externo gromacs se van a agregar hidrógenos que fueron pasados por alto en el archivo PDB.
    * Generación de topología: El programa gromacs generará la topología necesaria para la solución.
    * Preprocesamiento de dinámica molecular.
    * Análisis de dinámica molecular.
    * ALPSDocking: Interfaz entre DockingProblem y ALPS.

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
  - Descripción: Es el componente que une a DockingProblem con ALPS.

6. Nombre del componente: PyMOL
  - Descripción: Es visor molecular de código abierto, desarrollado en pyton usada, en este caso, como interfaz gráfica para el usuario.

7. Nombre del componente: GUI
  - Descripción: Integrada por las clases GUI y ALPSMain, es el componente encargado de conectar el sistema con la interfaz gráfica para el usuario.

![Diagrama de componentes del sistema.](img/DiagramasUML3/ComponentDiagram1.png)

## Pruebas
### 3ptb

#### Tripsina
La tripsina es una enzima peptidasa que rompe enlaces peptídicos de las proteínas mediante hidrólisis para formar péptidos de menor tamaño y aminoácidos. Se produce en el páncreas y se secreta en el duodeno, donde es esencial para la digestión. La activación de la tripsina puede dar lugar a una serie de acontencimientos que causan pancreatíca auto-digestión, lo que resulta en pancreatitis.

#### Benzamidina
La Benzamidina es un inhibidor reversible de la tripsina, y también es usado como ligando en la cristalografía de proteínas para evitar la degradación de la proteína de interés.

### 5byy
