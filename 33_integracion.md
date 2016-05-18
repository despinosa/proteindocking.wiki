# Integración con PyMOL e interfaz de usuario
## Backlog
1. Diseño del cromosoma a utilizar en el algoritmo genético con estructura de población en capas según edad.
2. Modelado de diseño: Actualización del diagrama de componentes.
3. Modelado de diseño: Actualización del diagrama de secuencias.
4. Actualización de las reglas de negocio.
5. Desarrollo de plugin con PyMOL.


## Modelos de diseño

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

6. Nombre del componente: PyMOL
  - Descripción: Es visor molecular de código abierto, desarrollado en pyton 

![Diagrama de componentes del sistema.](img/DiagramasUML3/ComponentDiagram1.png) \ 


