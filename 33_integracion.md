# Integración con PyMOL e interfaz de usuario
## Backlog
1. Diseño del cromosoma a utilizar en el algoritmo genético con estructura de población en capas según edad.
2. Modelado de diseño: Actualización del diagrama de componentes.
3. Modelado de diseño: Actualización del diagrama de secuencias.
4. Actualización de las reglas de negocio.
5. Desarrollo de plugin con PyMOL.


## Modelos de diseño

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


