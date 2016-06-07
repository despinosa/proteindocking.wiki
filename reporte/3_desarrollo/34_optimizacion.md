# Iteración 2: Valoración y optimización de soluciones
## Backlog
1. Diseño del cromosoma a utilizar en el algoritmo genético con estructura de población en capas según edad.
2. Modelado de diseño: Actualización del diagrama de clases.
3. Modelado de diseño: Actualización del diagrama de componentes.
4. Modelado de diseño: Actualización del diagrama de secuencias.
5. Modelado de diseño: Actualización del diagrama de actividades.
6. Actualización de las reglas de negocio.
7. Pruebas de funcionamiento del algoritmo genético ALPS.
8. Integración con BioPython

## Modelos de diseño
### Diagrama de clases
Figura \ref{clases_it2}.

#### Módulo `Bio`
Biopython es un módulo que usamos para acceder a métodos ya desarrollados por expertos usados en el tratamiento y procesamiento de informacíón especializada obtenida en los archivos PDB. 

#### Clase `Structure`
Clase implementada que modela a la estructura de una molécula, compuesta por la clase Model.

#### Clase `Model`
Compuesta que modela un modelo, compuesto por Chain.

#### Clase `Chain`
Clase que modela las cadenas de una molécula, compuesta por Residue.

#### Clase `Residue`
Clase que modela los residuos de una molécula, compuesta por atom.

#### Clase `Atom`
Unidad mínima que modela los átomos en una molécula.

#### Clase `PDBparser`
Produce un objeto Structure, que puede ser usado para acceder a la información atómica del archivo PDB de manera conveniente.

#### Clase `DockingProblem`
Es una clase abstracta que define el problema de acoplamiento y, tras la ejecución del algoritmo de predicción, su solución.

##### Atributo `ligand_model`
Modelo del ligando.

##### Atributo `ligand_chain`
Contiene la cadena del ligando.

##### Atributo `protein_struct`
Contiene la estructura de la proteína.

##### Atributo `cavities_chain`
Contiene las cadenas de las cavidades.

##### Método  `load_ligand`
Carga el ligando.

##### Método `load_protein` 
Carga la proteína. 

##### Método `load_cavities` 
Carga las cavidades. 

##### Método `encode` 
Codifica el problema en un arreglo de longitud 6, se construye una _ruleta_ de selección para determinar la cavidad a probar en una solución propuesta. También se definen los límites superior e inferior de cada posición del arreglo.

##### Método `fitness`
Se encarga de calificar al complejo acoplado en función de cuánta energía libre resulte. 

##### Método `estimate_progress` 
Devuelve el ratio del avance de la solución al problema de acoplamiento. 

##### Método `solve` 
Inicia la solución del problema.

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

#### Clase `ALPSDocking`
Implementación de la clase ALPS para el problema de acoplamiento.

##### Método `estimate_progress` 
Estima el ratio del avance de la solución. 

##### Método `solve` 
Inicia el proceso de solución.

##### Método `ALPS.setup`
Constructor de la clase ALPS, configura los parámetros con los que correrá el algoritmo, y con los que se iniciará cada capa.

#### Clase `Chromosome`
Los objetos `Chromosome` son los individuos solución; es la abstracción en un arreglo de las propuestas de solución al problema. 

##### Atributo `birth` 
Define en cuándo se creó el individuo. 

##### Atributo `score` 
Es la calificación otorgada al individuo. 

##### Método `fitness` 
Define la función con la cual asigna el score.

##### Método `mutate` 
Define como muta el individuo.

#### Clase `ALPS`
ALPS es una clase abstracta. ALPS es el algoritmo genético que se dedicará a explorar el espacio de soluciones en busca de la mejor.

##### Atributo `pop_size` 
Es el tamaño de la población.

##### Atributo `tourn_size` 
Es el tamaño del torneo.

##### Atributo `mutate_cycles` 
Es el número de ciclos de mutación.

##### Atributo `preservar` 
Son los individuos que se preservan en el elitismo (cuando aplica).

##### Atributo `reprod_cycles` 
Son los ciclos de reproducción.

##### Atributo `n_parents` 
Es el número de padres requerido para el método de cruza.

##### Atributo `max_generations` 
Es el límite de generaciones.

##### Atributo `generation` 
Es el número de generación actual.

##### Atributo  `limits` 
Son los límites superior e inferior para los individuos.

##### Atributo `layers` 
Son las capas del algoritmo.

##### Método `stop_condition` 
Describe la condición de paro para el algoritmo.

##### Método `crossover` 
Define la cruza para dar a luz a un nuevo individuo.

##### Método `elitismo` 
Es el método de selección del elitismo

##### Método `fitness` 
Es el método que califica al individuo.

##### Método `start_layers` 
Inicializa las capas.

##### Método `join_layers` 
Envía la señal de join actual a los hilos.

##### Método `setup`
Establece los valores para el algoritmo genético.

#### Clase `ALPSTest`
Es una clase que implementa ALPS para una función de prueba.

##### Atributo `lower`
Límite inferior.

##### Atributo `upper`
Límite superior.

##### Método ``decode`
Decodifica el cromosoma

##### Método `levi`
Establece como función fitness a la funcion Levi.

##### Método `easom`
Estabelce como función de fitness a la función Easom.

##### Método `rastrigin`
Establece como función fitness a la función Rastrigin.

##### Método `random_fitness`
Le otorga un número random al fitness.

##### Método `run`
Método run de la clase.

##### Método `fitnesss`
Calcula el fitness del individuo.

#### Clase `ALPSLayer`
##### Atributo `name` 
En el nombre del hilo sobre el que se ejecuta la capa.

##### Atributo `max_age` 
El límite superior de edad que puede tener un individuo en esa capa

##### Atributo `prev_layer`
Es la capa anterior a la capa en la que se está trabajando.

##### Atributo `next_layer` 
Es la capa siguiente en la que se está trabajando.

##### Atributo `population` 
Es la población de la capa. 

##### Método `rand_pop` 
Genera población aleatoriamente y sólo se ocupa para la capa 0.

##### Método `redistribute` 
Redistribuye la población en las capas según su edad.

##### Método `iterate` 
Corre una iteración del algoritmo genético.

##### Método `reproduce` 
Hace que reproduzca la población.

##### Método `mutate` 
Hace que la población mute.

##### Atributo `run` 
Inicia la ejecución del hilo de la capa.

#### Clase `Thread`
Función de librería, es la implementación de un hilo en python.

#### Clase `gmx`
Es una interfaz a la herramienta auxiliar GROMACS.

##### Atributo `protein_file` 
Es el archivo de la proteína.

##### Atributo `forcefield` 
Es el campo de fuerza.

##### Atributo `ligand_name` 
El identificador del ligando. 

##### Atributo `protein_ligand_box_file` 
Es el archivo del par acoplado.
 
##### Atributo `em_file` 
Es un archivo de configuración.

##### Atributo `files_route` 
La raiz del directorio de trabajo.

##### Atributo `docked_files_route` 
La raiz de los archivos de acoplamiento.

##### Atributo `docked_pair`
El par acoplado.

##### Atributo `protein_topology` 
Archivo de topología que describe a la proteína.

##### Atributo `cmd_hydrogens` 
Comando que agrega los hidrógenos a una estructura PDB.

##### Atributo `cmd_fitness`
Comando que devuelve el fitness.

##### Método `nspaces` 
Función que agrega n espacios a una cadena.

##### Método `add_molecule` 
Agrega una molécula al sistema.

##### Método `generate_protein_topology` 
Genera la topología de la proteína.

##### Método `add_hydrogens`
Agrega hidrógenos a una estructura.

##### Método `calculate_fitness` 
Devuelve la energía libre del sistema.

![Diagrama de clases del sistema. \label{clases_it2} ](img/DiagramasUML2/Clases.png)

### Diagramas de actividades
#### Diagrama de actividades de la carga de los archivos
Figura \ref{act_diag_1_it2}.

Descripción:

1. El usuario selecciona los archivos PDB de la proteína, del ligando y de las cavidades de la proteína.
2. El usuario presiona el botón "Realizar acoplamiento".
3. La interfaz de PyMol crea un objeto ALPSmain.
4. ALPSDocking carga los archivos y los valida.
5. Si los archivos no son válidos, envía a la interfaz un mensaje de error indicando el archivo que no es válido.
6. Si los archivos son válidos se crea el hilo para iniciar la ejecución del algoritmo.

![Diagrama de actividades de la carga de archivos. \label{act_diag_1_it2} ](img/DiagramasUML2/ActivityDiagram1.png)

#### Diagrama de actividades del algoritmo genético
Figura \ref{act_diag_2_it2}.

Descripción:

1. ALPSLayer inicializa una población inicial.
2. Cada capa de ALPSLayer aplica elitismo a su población.
3. Cada capa de ALPSLayer aplica operadores de cruzamiento a su población.
4. La clase Chromosome muta al individuo respectivo, haciendo uso del factor de mutación.
5. La herramienta auxiliar GROMACS calcula el fitness del individuo.

![Diagrama de actividades del algoritmo genético. \label{act_diag_2_it2} ](img/DiagramasUML2/ActivityDiagram2.png)

#### Diagrama de actividades general
Figura \ref{act_diag_3_it2}.

Descripción:

1. Una vez hecha la carga de los archivos PDB, ALPSDocking inicializa el hilo de la capa.
2. Se inicializa la capa.
3. Se revisa la condición de paro, y mientras esta no se cumpla:
4. Se ejecuta el algoritmo genético en ALPSLayer.
5. ALPSLayer redistribuye la población.
6. ALPSDocking hace el join de las capas.

![Diagrama de actividades general. \label{act_diag_3_it2} ](img/DiagramasUML2/ActivityDiagram3.png)


### Diagramas de secuencia

#### Carga de moléculas
Figura \ref{secdiag_carga_it2}.

Actores: Usuario, PyMOL

Descripción(Escenario):

1. El usuario carga la ruta de los archivos necesarios para iniciar el acoplamiento: archivo PDB de la proteína, archivo PDB del ligando, archivo ITP del ligando y archivo PDB con las cavidades de la proteína.
2. Al cargar los archivos se validarán y se habilitará el botón de iniciar acoplamiento en caso de que sean válidos.
3. En caso de que no lo sean, la interfaz gráfica de usuario, mediante PyMOL, mostrará un mensaje de error al usuario.

![Diagrama de secuencia para el caso de uso de carga de moléculas. \label{secdiag_carga_it2} ](img/DiagramasUML/SequenceDiagrams/Carga.png)

#### Acoplamiento
Figura \ref{secdiag_acop_it2}.

Actores: Usuario, GROMACS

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
17. Teniendo dicho archivo PDB, mediante la clase estática gmx se calculará la energía libre del complejo.
18. Esa energía se regresa a la función de score, la cual sumará la energía calculada con el factor de score de la cavidad.
19. Aquí termina el proceso de cruzamiento.
20. El siguiente paso de la iteración será aplicar mutación de acuerdo a un factor de probabilidad, el cual se especifica en el archivo config del sistema.
21. Se calculará el fitness de los individuos mutados.
22. Una vez aplicada la mutación se construirá la nueva generación de la capa en que esté corriendo dicho proceso.
23. Al tener los nuevos individuos se aplicará elitismo.
24. Se redistribuirá la población de acuerdo a su edad, los individuos que hayan pasado la edad máxima de alguna capa migrarán a la siguient capa, a menos que estén en la última capa.
25. Se repite el proceso hasta que se haya llegado al número máximo de generaciones.
26. Se asigna una propuesta de mejor individuo a la clase ALPS.
27. Al terminar el proceso se tendrá al mejor individuo en el atributo best de la clase ALPS

![Diagrama de secuencia del caso de uso de acoplamiento. \label{secdiag_acop_it2} ](img/DiagramasUML2/SequenceDiagram1.png)

#### Visualización
Figura \ref{secdiag_vis_it2}.

Actores: Usuario, PyMOL

Descripción(Escenario):

1. El usuario da click en el botón visualizar complejo.
2. PyMOL manda a llamar la instancia del complejo donde se encuentra el resultado del acoplamiento.
3. Se devuelve el archivo PDB del complejo a PyMOL, en caso de que no se encuentre PyMOL mandará un mensaje de error.
4. PyMOL muestra el complejo acoplado en su visualizador molecular utilizando el archivo PDB del complejo.
5. PyMOL muestra un mensaje al usuario preguntando si quiere guardar el archivo PDB del complejo acoplado en su computadora.
6. En caso de que el usuario quiera guardar el archivo, PyMOL guarda el archivo PDB en una ruta previamente especificada del sistema.

![Diagrama de secuencia para el caso de uso de visualización. \label{secdiag_vis_it2} ](img/DiagramasUML/SequenceDiagrams/Visualizacion.png)

### Diagrama de componentes
Figura \ref{compdiag_it2}.

Descripción:

1. Nombre del componente: DockingProblem
  - Descripción: Son las clases DockingProblem, DockedPair y gmx. Son la mayoría de clases que se encargan de la parte Bioinformática de la solución propuesta.
  - Puertos:
    * Entrada de usuario: Los archivos que fueron elegidos por el usuario.
    * Preprocesamiento de dinámica molecular: A partir de la información obtenida del procesamiento se obtendrá información adicional de dinámica molecular.
    * Entrada de dinámica molecular.
  - Interfaces:
    * Parseo de archivos de entrada: Se obtendrá la información más relevante de los archivos de entrada mediante un procesamiento usando PDBParser.
    * Agregar hidrógenos: Mediante el programa externo GROMACS se van a agregar hidrógenos que fueron pasados por alto en el archivo PDB.
    * Generación de topología: El programa GROMACS generará la topología necesaria para la solución.
    * Preprocesamiento de dinámica molecular.
    * Análisis de dinámica molecular.
    * ALPSDocking: Interfaz entre DockingProblem y ALPS.

2. Nombre del componente: ALPS
  - Descripción: Son las clases ALPS, Chromosome y ALPSLayer. Son la parte de la solución que implementan el algoritmo ALPS.
  - Interfaces:
    * Se conecta mediante ALPSDocking al componente DockingProblem.

3. Nombre del componente: PDBParser
  - Descripción: Función de la librería Biopython que extrae información relevante de los archivos PDB de entrada.
  -Interfaces:
    * Parseo de archivos de entrada: Se obtendrá la información más relevante de los archivos de entrada mediante un procesamiento usando PDBParser.

4. Nombre del componente: GROMACS
  - Descripción: Programa externo usado para funciones de Bioinformática.
  - Interfaces: 
    * Agregar hidrógenos: Mediante el programa externo GROMACS se van a agregar hidrógenos que fueron pasados por alto en el archivo PDB.
    * Generación de topología: El programa GROMACS generará la topología necesaria para la solución.
    * Preprocesamiento de dinámica molecular.
    * Análisis de dinámica molecular.

5. Nombre del componente: ALPSDocking
  - Descripción: Es el componente que une a DockingProblem con ALPS.

![Diagrama de componentes del sistema. \label{compdiag_it2} ](img/DiagramasUML2/ComponentDiagram1.png)

## Pruebas
La implementación del algoritmo genético con ALPS se probó con un par de funciones de optimización considerardas difíciles de minimizar. Son, además, similares al problema de acoplamiento en cuanto al tamaño del espacio de búsqueda y interés de encontrar un punto en particular con valor óptimo.

En ambos casos se usó un factor de esquema de envejecimiento de 3, las poblaciones eran de 35 individuos, con una taza de mutación de 0.1 y 7 capas.

Se observa que el algoritmo genético con ALPS es, en realidad, una gran herramienta de exploración de soluciones óptimas en espacios de búsqueda muy grandes, pues con las relativamente pocas iteraciones se llegó a una muy buena aproximación al óptimo global. Se concluye, también, que mantiene su utilidad al enfrentarse a casos extremos como la falta de variedad en los valores de la función objetivo en el caso de la de Easom o como la abundancia de mínimos locales en la de Rastregin.

### Easom
La función de Easom es comunmente usada para probar algoritmos de optimización. Es constante en casi todo el plano y el mínimo global tiene un área pequeña en relación al espacio de búsqueda. [[@easom15]]

El problema de minimización está dado por:
$$f(x) = -cos(x_1)cos(x_2) exp(-(x_1 - \pi)^2 - (x_2 - \pi)^2)$$
$$\text{mínimo en} f(\pi, \pi) = -1$$

Y en la figura \ref{graf_easom} se grafica la función.

![Gráfica de la función de Easom [[@easom15]] \label{graf_easom} .](img/easom.png)

En la figura \ref{easom_prueba} se muestran los mejores individuos obtenidos por capa y al final el mejor individuo tiene una aptitud de -0.98. Se nota claramente cómo las soluciones van convergiendo hacia el óptimo global a pesar de que el espacio de búsqueda es amplio.

![Gráfica de los mejores individuos por iteración de la ejecución del algoritmo para la función de Easom \label{easom_prueba}.](img/pruebas/easom.jpg)

### Rastrigin
La función de Rastrigin es una función descrita por el matemático del mismo nombre que es usada comunmente para probar algoritmos de optimización debido a que tiene varios mínimos locales. Es altamente multimodal pero los mínimos están distribuidos regularmente. [[@rastrigin15]]

Esta función es destacable en su similitud al problema de acoplamiento molecular, central en este trabajo, tanto en la dimensionalidad del problema, como en el carácter multimodal del espacio de soluciones.

El problema es de minimización dado por la función:

$$f(x_1 \cdots x_n) = 10n + \sum_{i=1}^n (x_i^2 -10cos(2\pi x_i))$$
$$-5.12 \leq x_i \leq 5.12$$
$$\text{mínimo en }f(0, \cdots, 0) = 0$$ 

Y en la figura \ref{graf_rastr} se grafica la función.

![Gráfica de la función de Rastrigin para dos variables [[@rastrigin15]]. \label{graf_rastr} ](img/rastrigin.png) 

En la figura \ref{rastrigin_prueba} se aprecian los mejores individuos de cada iteración. Se aprecia claramente cómo las soluciones van convergiendo rapidamente hacia el óptimo global y al final de la ejecución el mejor individuo tiene una aptitud de 0.79.

![Gráfica de los mejores individuos por iteración de la ejecución del algoritmo para la función de Rastrigin.\label{rastrigin_prueba}](img/pruebas/rastrigin.jpg)



## Notas de implementación
El algoritmo genético se implementó en un módulo totalmente independiente `alps`. Contiene toda la lógica del algoritmo, pero sin función objetivo a evaluar. Esta parte del proyecto es multihilos; como se observó en el apartado \vref{iteraciuxf3n-2-valoraciuxf3n-y-optimizaciuxf3n-de-soluciones-1}, cada capa de población ejecuta el algoritmo genético en un hilo sincronizado con los demás.

Como se revisó en el apartado \vref{algoritmo-genuxe9tico}, en la ejecución del algoritmo genético existen diversos parámetros que deben ser variados según el problema para la obtención eficiente de los resultados deseados. Los parámetros principales considerados en la implementación son los siguientes.

$\mu$
  ~ Número de individuos en la población.

$\mathrm{tasa}_\mathrm{muta}$
  ~ Tasa con la que se presentan mutaciones en la creación de una población nueva.

$\mathrm{tasa}_\mathrm{cruza}$
  ~ Proporción de la población que se genera a partir de la cruza de individuos.

$\mathrm{cond}_\mathrm{paro}$
  ~ Condición de paro del sistema.

$\mathrm{reemp}$
  ~ Función de reemplazo de la población al final de una iteración.

$\mathrm{cruza}$
  ~ Función de cruza.

$\mathrm{gen}_\mathrm{max}$
  ~ Límite de generaciones del algoritmo.

$n_\mathrm{capas}$
  ~ Numero de capas ALPS a ejecutar.

De los anteriores, a continuación se explican a mayor detalle los que, al parecer del equipo, constituyen una aportación más importante a la resolución del problema y la innovación en el ámbito de algoritmos evolutivos.

### Esquemas de edad
Se proponen, de acuerdo a la literatura [[@hornby09]], diversos esquemas para los límites de edad en cada capa. La importancia de estos es doble: según el esquema indicado se darán las migraciones entre capas; además, el valor del límite de cada capa se emplea para calcular el tamaño del torneo en cada capa y así, tener una presión variante como se menciona en el apartado \vref{selecciuxf3n-1}. Las siguientes funciones se implementaron como generadores de Python; todas reciben un factor que multiplica a cada término de la sucesión.

+ Fibonacci
+ Lineal
+ Polinomial
+ Exponencial


### Selección
El método de selección implementado es el de torneo. Se eligió este métdodo por ser el de menor costo computacional y por la facilidad de ajustar la presión con sólo variar el tamaño del torneo.

Se optó por una presión diferente en cada capa, para generar mayor variedad en las primeras capas y una selección más elitista conforme se acerca a la útlima. Esto se consigue proponiendo un tiempo de _takeover_ (apartado \vref{selecciuxf3n-por-torneo}) deseado en cada capa de edad de acuerdo a:

$$t_\mathit{takeover} = (\frac{\mathrm{gen}_\mathrm{max}}{\mathrm{edad}_\mathrm{max}})^2$$

Donde:

$t_\mathit{takeover}$
  ~ Tiempo deseado de _takeover_.

$\mathrm{edad}_\mathrm{max}$
  ~ Límite de edad en la capa.

Se propone el cociente para causar que haya una selección más elitista tanto en las capas con límites de edad altos, como para ejecuciones del algoritmo con pocas generaciones. El exponente al cuadrado busca conseguir una diferencia más marcada en la presión entre diferentes capas.

Y, a partir de esto, se obtiene el tamaño del torneo necesario como:

$$\mathrm{n}_\mathrm{torneo} = \mu \ln \mu \cdot \exp{t_\mathit{takeover}^{-1}}$$

Con:

$n_\mathrm{torneo}$
  ~ Número de individos a seleccionar en cada torneo.


### Reemplazo
De los métodos de reemplazo definidos en el apartado \vref{reemplazo}, se optó por el propuesto, $\lambda + q \mu$. Se ocupa el parámetro del algoritmo genético $\mathrm{taza}_\mathrm{cruza}$, que define la taza de cruza al crear una población nueva. Se toma que $q = 1 - \mathrm{taza}_\mathrm{cruza}$.
