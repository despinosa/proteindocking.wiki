# Iteración 3: Integración con PyMOL e interfaz de usuario
## Backlog
1. Diseño de la arquitectura con la interfaz gráfica de usuario.
2. Modelado de diseño: Actualización del diagrama de componentes.
3. Modelado de diseño: Actualización del diagrama de secuencias.
4. Actualización de las reglas de negocio.
5. Desarrollo de interfaz gráfica de usuario.
6. Integración con PyMOL como plugin.
7. Pruebas con casos de estudio.

## Modelos de diseño
### Diagrama de clases
Figura \ref{clases-it3}.

#### Módulo `Bio`
Biopython (apartado \ref{biopython}) es un módulo de Python empleado en el tratamiento y procesamiento de informacíón especializada contenida en los archivos PDB.

#### Clase `Structure`
Clase que modela a la estructura de una molécula, compuesta por `Model`.

#### Clase `Model`
Clase que modela un modelo, compuesto por `Chain`.

#### Clase `Chain`
Clase que modela las cadenas de una molécula, compuesta por `Residue`.

#### Clase `Residue`
Clase que modela los residuos de una molécula, compuesta por `Atom`.

#### Clase `Atom`
Unidad mínima que modela los átomos en una molécula.

#### Clase `PDBparser`
Produce un objeto Structure, que puede ser usado para acceder a la información atómica del archivo PDB de manera conveniente.

#### Clase `DockingProblem`
Es una clase abstracta que define el problema de acoplamiento y, tras la ejecución del algoritmo de predicción, su solución.

Atributo `ligand_model`
  ~ Modelo del ligando.

Atributo `ligand_chain`
  ~ Contiene la cadena del ligando.

Atributo `protein_struct`
  ~ Contiene la estructura de la proteína.

Atributo `cavities_chain`
  ~ Contiene las cadenas de las cavidades.

Método  `load_ligand`
  ~ Carga el ligando.

Método `load_protein` 
  ~ Carga la proteína. 

Método `load_cavities` 
  ~ Carga las cavidades. 

Método `encode` 
  ~ Codifica el problema en un arreglo de longitud 6, se construye una _ruleta_ de selección para determinar la cavidad a probar en una solución propuesta. También se definen los límites superior e inferior de cada posición del arreglo.

Método `fitness`
  ~ Se encarga de calificar al complejo acoplado en función de cuánta energía libre resultante. 

Método `estimate_progress` 
  ~ Devuelve el ratio del avance de la solución al problema de acoplamiento. 

Método `solve` 
  ~ Inicia la solución del problema.

#### Clase `DockedPair`
Representa una posible solución al problema de acoplamiento. Contiene la información de un par acoplado.

Atributo `structure`
  ~ Estructura del complejo ligado.

Atributo `ligand`
  ~ Cadena del ligando.

Atributo `protein`
  ~ Cadena de la proteina.

Atributo `cavities`
  ~ Cadena de las cavidades de la proteína.

Método `decode`
  ~ Transforma el objeto `DockedPair` a la solución correspondiente al arreglo de 6 numeros reales dado.

Método `free_energy`
  ~ Devuelve la energía libre del complejo acoplado.

#### Clase `ALPSDocking`
Implementación de la clase ALPS para el problema de acoplamiento.

Método `estimate_progress` 
  ~ Estima el avance del algoritmo. 

Método `solve` 
  ~ Inicia el proceso de solución.

Método `ALPS.setup`
  ~ Constructor de la clase ALPS, configura los parámetros con los que correrá el algoritmo, y con los que se iniciará cada capa.

#### Clase `Chromosome`
Los objetos `Chromosome` son los individuos solución; es la abstracción en un arreglo de las propuestas de solución al problema. 

Atributo `birth` 
  ~ Define en cuándo se creó el individuo. 

Atributo `score` 
  ~ Es la calificación otorgada al individuo. 

Método `fitness` 
  ~ Define la función con la cual asigna el score.

Método `mutate` 
  ~ Define como muta el individuo.

#### Clase `ALPS`
ALPS es una clase abstracta. ALPS es el algoritmo genético que se dedicará a explorar el espacio de soluciones en busca de la mejor.

Atributo `pop_size` 
  ~ Es el tamaño de la población.

Atributo `tourn_size` 
  ~ Es el tamaño del torneo.

Atributo `mutate_cycles` 
  ~ Es el número de ciclos de mutación.

Atributo `preservar` 
  ~ Son los individuos que se preservan en el elitismo (cuando aplica).

Atributo `reprod_cycles` 
  ~ Son los ciclos de reproducción.

Atributo `n_parents` 
  ~ Es en número de padres requerido para el método de cruza.

Atributo `max_generations` 
  ~ Es el límite de generaciones.

Atributo `generation` 
  ~ Es el número de generación actual.

Atributo  `limits` 
  ~ Son los límites superior e inferior para los individuos.

Atributo `layers` 
  ~ Son las capas del algoritmo.

Método `stop_condition` 
  ~ Describe la condición de paro para el algoritmo.

Método `crossover` 
  ~ Define la cruza para dar a luz a un nuevo individuo.

Método `elitismo` 
  ~ Es el método de selección del elitismo

Método `fitness` 
  ~ Es el método que califica al individuo.

Método `start_layers` 
  ~ Inicializa las capas.

Método `join_layers` 
  ~ Envía la señal de join actual a los hilos.

Método `setup`
  ~ Establece los valores para el algoritmo genético.

#### Clase `ALPSTest`
Es una clase que implementa ALPS para una función de prueba.

Atributo `lower`
  ~ Límite inferior.

Atributo `upper`
  ~ Límite superior.

Método `decode`
  ~ Decodifica el cromosoma

Método `levi`
  ~ Establece como función fitness a la funcion Levi.

Método `easom`
  ~ Estabelce como función de fitness a la función Easom.

Método `rastrigin`
  ~ Establece como función fitness a la función Rastrigin.

Método `random_fitness`
  ~ Le otorga un número random al fitness.

Método `run`
  ~ Método run de la clase.

Método `fitnesss`
  ~ Calcula el fitness del individuo.


#### Clase `ALPSLayer`
Atributo `name` 
  ~ En el nombre del hilo sobre el que se ejecuta la capa.

Atributo `max_age` 
  ~ El límite superior de edad que puede tener un individuo en esa capa

Atributo `prev_layer`
  ~ Es la capa anterior a la capa en la que se está trabajando.

Atributo `next_layer` 
  ~ Es la capa siguiente en la que se está trabajando.

Atributo `population` 
  ~ Es la población de la capa. 

Método `rand_pop` 
  ~ Genera población aleatoriamente y sólo se ocupa para la capa 0.

Método `redistribute` 
  ~ Redistribuye la población en las capas según su edad.

Método `iterate` 
  ~ Corre una iteración del algoritmo genético.

Método `reproduce` 
  ~ Hace que reproduzca la población.

Método `mutate` 
  ~ Hace que la población mute.

Atributo `run` 
  ~ Inicia la ejecución del hilo de la capa.

#### Clase `Thread`
Clase de la librería estándar, es la implementación de un hilo en Python.

#### Clase `gmx`
Es una interfaz a la herramienta auxiliar GROMACS.

Atributo `protein_file` 
  ~ Es el archivo de la proteína.

Atributo `forcefield` 
  ~ Es el campo de fuerza.

Atributo `ligand_name` 
  ~ El identificador del ligando. 

Atributo `protein_ligand_box_file` 
  ~ Es el archivo del par acoplado.
 
Atributo `em_file` 
  ~ Es un archivo de configuración.

Atributo `files_route` 
  ~ La raiz del directorio de trabajo.

Atributo `docked_files_route` 
  ~ La raiz de los archivos de acoplamiento.

Atributo `docked_pair`
  ~ El par acoplado

Atributo `protein_topology` 
  ~ Archivo de topología que describe a la proteína.

Atributo `cmd_hydrogens` 
  ~ Comando que agrega los hidrógenos a una estructura PDB.

Atributo `cmd_fitness`
  ~ Comando que devuelve el fitness.

Método `nspaces` 
  ~ Función que agrega n espacios a una cadena.

Método `add_molecule` 
  ~ Agrega una molécula al sistema.

Método `generate_protein_topology` 
  ~ Genera la topología de la proteína.

Método `add_hydrogens`
  ~ Agrega hidrógenos a una estructura.

Método `calculate_fitness` 
  ~ Devuelve la energía libre del sistema.

#### Clase `GUI`
Es la clase que instanciará el software PyMOL, la cual se encargará de mandar señales a algunos módulos del sistema para que se ejecuten. Contiene varios widgets como _labels_, _texts_, _buttons_ y _progress bar_ característicos de Tkinter, hereda de la clase `Toplevel`, y se le pasa un parámetro `master.root`, el cual será la ventana principal de PyMOL, contiene un método para sincronizar el módulo de acoplamiento con la barra de progreso del sistema, ya que se correran en diferentes hilos, de esta manera se muestra cuánto ha avanzado el proceso de acoplamiento. 

#### Clase `ALPSMain`
Es la clase que se correrá en un hilo por separado, al recibir la señal de la interfaz gráfica de usuario, únicamente se encargará de instanciar a la clase `ALPSDocking` y correr el método correspondiente para iniciar el acoplamiento, recibe la ruta absoluta de los archivos necesarios para acoplar, la ruta donde se escribirá el archivo de salida y el campo de fuerza que se emplea. También recibe la cola para sincronizar el proceso de acoplamiento con la barra de progreso de la interfaz gráfica.

![Diagrama de clases del sistema. \label{clases-it3}](img/DiagramasUML/ClassDiagram/clases_tercerait.png)

### Diagramas de secuencia

#### Carga de moléculas

Actores: Usuario, PyMOL

Descripción(Escenario):

1. El usuario carga la ruta de los archivos necesarios para iniciar el acoplamiento: archivo PDB de la proteína, archivo PDB del ligando, archivo de topología del ligando y archivo PDB con las cavidades de la proteína.
2. Al cargar los archivos se validarán y se habilitará el botón de iniciar acoplamiento en caso de que sean válidos.
3. En caso de que no lo sean, la interfaz gráfica de usuario, mediante PyMOL, mostrará un mensaje de error al usuario.

![Diagrama de secuencias para el caso de uso de carga de moléculas.](img/DiagramasUML2/SD_Carga_ITER2.png)

#### Acoplamiento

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

![Diagrama de secuencias del sistema.](img/DiagramasUML/SequenceDiagrams/SequenceDiagram_iteraciontres.png)

#### Visualización

Actores: Usuario, PyMOL

Descripción(Escenario):

1. El sistema devuelve el mensaje de que el acoplamiento fue exitoso.
2. El sistema devuelve la ruta del archivo PDB del par acoplado.
3. El usuario cierra el mensaje y puede visualizar el par acoplado utilizando el visor de moléculas PyMOL.

![Diagrama de secuencias para el caso de uso de visualización.](img/DiagramasUML3/SD_Vis.png)

### Diagrama de componentes
1. Nombre del componente: DockingProblem
  - Descripción: Son las clases DockingProblem, DockedPair y gmx. Son las clases que se encargan de la parte Bioinformática de la solución propuesta.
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
  - Descripción: Son las clases ALPS, chromosome y ALPSLayer. Son la parte de la solución que implementan el algoritmo ALPS.
  - Interfaces:
    * Se conecta mediante ALPSDocking al componenete DockingProblem.

3. Nombre del componente: PDBParser
  - Descripción: Función de la librería biopython que extrae información relevante de los archivos PDB de entrada.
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

6. Nombre del componente: PyMOL
  - Descripción: Es visor molecular de código abierto, desarrollado en pyton usada, en este caso, como interfaz gráfica para el usuario.

7. Nombre del componente: GUI
  - Descripción: Integrada por las clases GUI y ALPSMain, es el componente encargado de conectar el sistema con la interfaz gráfica para el usuario.

![Diagrama de componentes del sistema.](img/DiagramasUML3/ComponentDiagram1.png)

## Pruebas
Para probar la versión final del proyecto se utilizaron casos de estudio conocidos y publicados por expertos en el área. Se ejecutó el algoritmo 10 veces y se tomó el promedio de las ejecuciones para cada uno los casos con una misma configuración del algoritmo, como se especifica en el apartado \vref{notas-de-implementaciuxf3n-2}.

### Tripsina en complejo con inhibidor (3PTB)
Tripsina
  ~ La tripsina es una enzima peptidasa que rompe enlaces peptídicos de las proteínas mediante hidrólisis para formar péptidos de menor tamaño y aminoácidos. Se produce en el páncreas y se secreta en el duodeno, donde es esencial para la digestión. La activación excesiva de la tripsina puede dar lugar a una serie de acontencimientos que causan autodigestión pancreatíca, lo que resulta en pancreatitis.

Benzamidina
  ~ La benzamidina es un inhibidor reversible de la tripsina, y también es usado como ligando en la cristalografía de proteínas para evitar la degradación de la proteína de interés.

El par acoplado se puede observar en la figura \ref{rslt-3ptb}. Las líneas rosas son la proteína y también se puede observar dos estructuras con un anillo de benceno. La estructura de color violeta es el ligando del complejo 3PTB (identficador del PDB (apartado \vref{pdb}); la estructura de color verde es la posición de ligando propuesto por nuestro sistema. Al calcular el valor RMSD (raíz de la desviación media al cuadrado, métrica estadística de desviación) del par acoplado resultante con el complejo 3PTB se obtuvo un valor de 0.005, se puede ver en la figura \ref{rms-3ptb})); la estructura de color verde es la posición de ligando propuesto por nuestro sistema. Al calcular el valor RMSD (raíz de la desviación media al cuadrado, métrica estadística de desviación) del par acoplado resultante con el complejo 3PTB se obtuvo un valor de 0.005, se puede ver en la figura \ref{rms-3ptb}.

![Valor RMS calculado con PyMOL.\label{rms-3ptb}](img/casoestudio_3ptb_rmsd.png)

![Resultado del caso de prueba 3PTB.\label{rslt-3ptb}](img/casoestudio_3ptb.png)

En la figura \ref{plot-3ptb} se aprecia el resultado del promedio de 10 ejecuciones del algoritmo, con un máximo de 25 generaciones cada una. Se puede ver como va evolucionando el mejor individuo de la población, hasta converger en la generación 21, donde deja de evolucionar.

![Gráfica de convergencia para el caso de prueba 3PTB.\label{plot-3ptb}](img/grafica3ptb.png)

### Transferasa con riboflavina (1NB9)
Transferasa
  ~ Una transferasa es una enzima que cataliza la transferencia de un grupo funcional, por ejemplo un metilo o un grupo fosfato, de una molécula donadora a otra aceptora.

Riboflavina
  ~ La riboflavina es una vitamina B. Se puede encontrar en ciertos alimentos como la leche, la carne, los huevos, las nueces, la harina enriquecida y las verduras de color verde. La riboflavina es utilizada para la prevención de bajos niveles de riboflavina (deficiencia de riboflavina), para el cáncer cervical y los dolores de cabeza de migraña.

En la figura \ref{plot-1nb9} se puede ver la evolución del mejor individuo a lo largo de 20 generaciones, alrededor de la generación 13, se llega al resultado deseado, ya que converge llegando a la estructura que ocurre en la naturaleza.

![Gráfica de convergencia para el caso de prueba 1NB9.\label{plot-1nb9}](img/grafica1nb9.png)


### Ciclooxigenasa con ibuprofeno (4PH9)
Ciclooxigenasa
  ~ La Ciclooxigenasa (COX) o prostaglandina-endoperóxido sintasa, es una enzima que permite al organismo producir unas sustancias llamadas prostaglandinas a partir del ácido araquidónico. Tiene como función mediar en los procesos de inflamación y en la señalización por prostanoides. La COX-2 se expresa tras inducción inflamatoria, aunque es constitutiva en SNC y riñón.

Ibuprofeno
  ~ El ibuprofeno es un antiinflamatorio no esteroideo (AINE), utilizado frecuentemente como antipirético y para el alivio sintomático del dolor de cabeza (cefalea), dolor dental (odontalgia), dolor muscular o mialgia, molestias de la menstruación (dismenorrea), dolor neurológico de carácter leve y dolor postquirúrgico. También se usa para tratar cuadros inflamatorios, como los que se presentan en artritis, artritis reumatoide (AR) y artritis gotosa.

El algoritmo llegó al resultado deseado para este caso de prueba en ejecuciones de 25 generaciones, como se puede ver en la figura \ref{plot-4ph9}.

![Gráfica de convergencia para el caso de prueba 4PH9.\label{plot-4ph9}](img/grafica4ph9.png)


### Proteasa del VIH en complejo con inhibidor (1EC3)
Proteasa
  ~ Una proteasa es cualquier enzima que comienza el catabolismo por hidrólisis de los enlaces péptidos que unen a los aminoácidos en una cadena. Algunos viruses expresan su genoma completo en una proteína y usan una proteasa para unirla a unidades funcionales del huésped.

Inhibidor
  ~ Un inhibidor de enzimas es una molécula que se une a una enzima y decrementa su actividad. Como esta acción puede matar un patógeno o corregir un desequilibrio metabólico, muchas drogas son inhibidores.

El par acoplado devuelto por el sistema se observa en color verde en la figura \ref{rslt-1ec3}, junto con el resultado esperado del complejo 1EC3, en color morado. Es claro que el sistema para este caso no arrojó el resultado ideal. Esto se puede atribuir al hecho de que el ligando es muy largo y ocupa el espacio de dos cavidades. Aunque es un caso previsible, el sistema no considera esta posibilidad y requiere un análisis manual previo de las cavidades proveidas.

![Resultado del caso de prueba 1EC3.\label{rslt-1ec3}](img/casoestudio_1ec3.png)



## Notas de implementación
### Adecuación del algoritmo al problema
De acuerdo a la aproximación dada al problema de acoplamiento (apartado apartado \vref{notas-de-implementaciuxf3n}), se fijaron los parámetros del algoritmo genético (apartado \vref{notas-de-implementaciuxf3n-1}) de la manera que se encontró óptima durante las pruebas. Los valores de cada parámetro modificado son como sigue.

$\mu$
  ~ 35.

$\mathrm{tasa}_\mathrm{muta}$
  ~ 0.1.

$\mathrm{tasa}_\mathrm{cruza}$
  ~ 0.8.

$\mathrm{reemp}$
  ~ $\lambda + \mu$.

$\mathrm{cruza}$
  ~ Cruza en un punto (apartado \vref{cruza}).

$\mathrm{gen}_\mathrm{max}$
  ~ 25.

$n_\mathrm{capas}$
  ~ 4.

$\mathrm{esq}_\mathrm{edad}$
  ~ Fibonacci.


### Detalles técnicos
Como se ha mencionado desde el apartado \vref{vista-general}, el sistema realiza la evaluación de propuestas de solución a través de la herramienta auxiliar GROMACS. Por ello se hace uso intensivo de operaciones de entrada y salida para comunicarse con dicha herramienta. Se trabaja en el directorio temporal del sistema operativo, que puede ser modificado facilmente por el usuario. Se recomienda encarecidamente considerar el uso de un disco virtual en memoria RAM, como `tmpfs` en Linux/GNU o su equivalente; se aseguró que existen y funcionan alternativas para plataformas Windows y OS X.

El sistema se distribuirá como un archivo _zip_, el cual contiene los archivos de código fuente, así como ciertos archivos necesarios para el correcto funcionamiento del mismo. Dicho archivo se instalará como un plugin, haciendo uso de la herramienta auxiliar PyMOL. Los archivos necesarios son los siguientes:

1. Archivo `em.mdp`: Archivo de configuración que utilizará la herramienta auxiliar GROMACS, necesario para el cálculo de la energía libre.

2. Carpeta `gromos54a7_atb_pd`: Carpeta que contiene los archivos necesarios para hacer uso del campo de fuerza `gromos54a7` modificado que se necesita para calcular la energía al hacer uso de ligandos obtenidos de la herramienta auxiliar ATB (apartado \vref{atb}). <!-- https://atb.uq.edu.au/ -->

3. Archivo `elements.dat`: Archivo necesario para hacer uso del campo de fuerza `gromos54a7_atb_pd`.

4. Archivo `residuetypes.dat`: Archivo necesario para hacer uso del campo de fuerza `gromos54a7_atb_pd`.

5. Archivo `specbond.dat`: Archivo necesario para hacer uso del campo de fuerza `gromos54a7_atb_pd`.

6. Archivo `xlateat.dat`: Archivo necesario para hacer uso del campo de fuerza `gromos54a7_atb_pd`.
