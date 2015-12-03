# Generación de predicciones de acoplamiento
## Backlog
1. Definición del algoritmo de búsqueda de cavidades posibles de la proteína.
2. Definición y diseño del cromosoma a utilizar en el algoritmo genético con estructura de población en capas según edad.
3. Desarrollo de analizador de archivos PDB.
3. Modelado de diseño: Diagrama de clases.
4. Modelado de diseño: Diagrama de actividades.
5. Modelado de diseño: Diagrama de secuencias.
6. Modelado de diseño: Diagrama de componentes.
7. Definición de analizador de cavidades.
8. Definición de analizador de flexibilidad.


## Modelos de diseño
### Diagrama de clases
![Diagrama de clases del sistema.](img/DiagramasUML/ClassDiagram/clases.png) \ 


### Diagramas de actividades

* Descripción:
1. El usuario tiene que cargar, mediante la interfaz gráfica integrada a PyMOL un archivo PDB del ligando y de la proteína a acoplar.
2. La interfaz mandará a llamar al PDBParser, el cual validará los archivos PDB y cargará la información del ligando y la proteína necesaria para realizar el acoplamiento.
3. En caso de que alguno de los archivos PDB sea inválido, la interfaz gráfica avisará al usuario.
4. Si son válidos los archivos, la interfaz habilitará el botón de realizar acoplamiento, el cual será presionado por el usuario.
5. Al empezar el acoplamiento se creará una instancia del algoritmo de acoplamiento, en este caso ALPS.
6. Durante el proceso se mandarán señales asíncronas a la interfaz gráfica de manera que se pueda visualizar el progreso del algoritmo.
7. Una vez terminado el proceso la interfaz gráfica mostrará los resultados utilizando el visor molecular de PyMOL.
8. La interfaz le dará la opción al usuario de guardar o no la configuración del complejo acoplado.

![Diagrama de actividades general del sistema.](img/DiagramasUML/ActivityDiagram/ActivityDiagram_general.png) \ 

<!-- #### Carga de moléculas

1. El usuario carga el archivo PDB de la proteína, después la interfaz manda una señal para crear la instancia de un complejo.
2. El complejo crea la instancia de una proteína, valida el archivo PDB cargado y si es válido guarda la información necesaria de la proteína en su instancia.
3. Si el archivo no es válido manda un mensaje al usuario.
4. Si el archivo es válido
![Diagrama de actividades para el caso de uso de carga de moléculas.](img/DiagramasUML/ActivityDiagram/ActivityDiagram_1.png) \ 

#### Acoplamiento

![Diagrama de actividades para el caso de uso de acoplamiento.](img/DiagramasUML/ActivityDiagram/ActivityDiagram_2.png) \ 

#### Visualización

![Diagrama de actividades para el caso de uso de visualización.](img/DiagramasUML/ActivityDiagram/ActivityDiagram_3.png) \  -->

### Diagramas de secuencias
#### Carga de moléculas

* Actores: Usuario, PyMOL
* Descripción(Escenario):
1. El usuario da click en el botón de cargar molécula, ya sea proteína o ligando.
2. PyMOL ejecuta el evento y abre un selector de archivos.
3. El usuario escoge el archivo PDB a cargar.
4. PyMOL manda a llamar el evento cargar molécula, en el cual se instanciará la clase Complex, el cual instanciará una proteína o ligando, según sea el caso.
5. Al instanciar una proteína o ligando, el constructor validará la estructura del archivo PDB y guardará los datos necesarios utilizando la clase PDBParser.
6. PyMOL mandará un mensaje al usuario una vez validados los archivos.

![Diagrama de secuencia para el caso de uso de carga de moléculas.](img/DiagramasUML/SequenceDiagrams/Carga.png) \ 

#### Acoplamiento

* Actores: Usuario, PyMOL
* Descripción(Escenario):
1. El usuario da click en el botón de realizar acoplamiento.
2. PyMOL manda la señal de empezar el acoplamiento y crea la instancia del algoritmo de acoplamiento.
3. El algoritmo de acoplamiento crea la instancia del algoritmo ALPS.
4. Se obtiene la instancia de la proteína y se checan las cavidades donde se puede acoplar el ligando.
5. Se obtiene la instancia del ligando y se realiza el análisis de flexibilidad del ligando.
6. El algoritmo ALPS genera las capas necesarias para ejecutar los algoritmos genéticos necesarios.
7. PyMOL muestra el progreso del algoritmo al usuario.
8. Cuando haya terminado de ejecutarse el algoritmo, PyMOL manda un mensaje al usuario de dicho evento.

![Diagrama de secuencia para el caso de uso de acoplamiento.](img/DiagramasUML/SequenceDiagrams/Acoplamiento.png) \ 

#### Visualización

* Actores: Usuario, PyMOL
* Descripción(Escenario):

1. El usuario da click en el botón visualizar complejo.
2. PyMOL manda a llamar la instancia del complejo donde se encuentra el resultado del acoplamiento.
3. Se devuelve el archivo PDB del complejo a PyMOL, en caso de que no se encuentre PyMOL mandará un mensaje de error.
4. PyMOL muestra el complejo acoplado en su visualizador molecular utilizando el archivo PDB del complejo.
5. PyMOL muestra un mensaje al usuario preguntando si quiere guardar el archivo PDB del complejo acoplado en su computadora.
6. En caso de que el usuario quiera guardar el archivo, PyMOL guarda el archivo PDB en una ruta previamente especificada del sistema.

![Diagrama de secuencia para el caso de uso de visualización.](img/DiagramasUML/SequenceDiagrams/Visualizacion.png) \ 


### Diagrama de componentes

1. Nombre del componente: PyMOL
* Descripción: En el software libre PyMOL implementaremos los métodos necesarios para integrar nuestro sistema.
* Puertos:
	+ GUI: El componente estará integrado al software libre PyMOL.
* Interfaces:
	+ Load molecules: Se implementarán los métodos que crearán la instancia de complex, en el cual se cargarán las biomoléculas.
	+ Run docking algorithm: Se implementarán los métodos que den la señal para empezar la ejecución del algoritmo.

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
* Puertos:
	+ LISE: Se implementarán funciones que llamen al software libre LISE para analizar las cavidades de la proteína.
	+ GROMACS: Se implementarán funciones que llamen al software libre GROMACS para analizar la flexibilidad del ligando.
* Interfaces:
	+ Analizador de cavidades: Se implementarán funciones para llamar al software analizador de cavidades LISE e integrar el resultado a la biomolécula correspondiente.
	+ Analizador de flexibilidad: Se implementarán funciones para llamar al software analizador de flexibilidad GROMACS e integrar el resultado a la biomolécula correspondiente.

5. Nombre del componente: LISE
* Descripción: Software libre utilizado para predecir posibles cavidades de una proteína.
6. Nombre del componente: GROMACS
* Descripción: Software libre utilizado para calcular los modos normales de una molécula utilizando dinámica molecular.
7. Nombre del componente: ALPS
* Descripción: En este componente se crearán todos los atributos y métodos necesarios para ejecutar el algoritmo de acoplamiento molecular.
* Puertos:
	+ numpy: Utilizaremos un paquete de Python comúnmente usado en cómputo científico llamado numpy. El cual ofrece un gran número de funciones matemáticas y mayor soporte para arreglos multi-dimensionales.
![Diagrama de componentes del sistema.](img/DiagramasUML/ComponentDiagram/ComponentDiagram_v1.png) \ 

