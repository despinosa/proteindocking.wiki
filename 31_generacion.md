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
![Diagrama de actividades general del sistema.](img/DiagramasUML/ActivityDiagram/ActivityDiagram_general.png) \ 

#### Carga de moléculas

![Diagrama de actividades para el caso de uso de carga de moléculas.](img/DiagramasUML/ActivityDiagram/ActivityDiagram_1.png) \ 

#### Acoplamiento

![Diagrama de actividades para el caso de uso de acoplamiento.](img/DiagramasUML/ActivityDiagram/ActivityDiagram_2.png) \ 

#### Visualización

![Diagrama de actividades para el caso de uso de visualización.](img/DiagramasUML/ActivityDiagram/ActivityDiagram_3.png) \ 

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
![Diagrama de componentes del sistema.](img/DiagramasUML/ComponentDiagram/ComponentDiagram_v1.png) \ 

