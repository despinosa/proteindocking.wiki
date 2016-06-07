\part{Desarrollo del proyecto}

# Vista general
Para obtener el mejor posible desempeño en el algoritmo se planteó utilizar el modelo de Desarrollo Rápido de Aplicaciones (RAD por sus siglas en inglés) ya que propone un desarrollo iterativo y flexible, enfocado en la implementación. Divide el proceso de desarrollo de software en una fase de planeación y obtención de requerimientos; una de desarrollo iterativo, llamada “taller de diseño RAD”; y finalmente la de instalación [[@kendall11]]. Debido a que ésta, como muchas otras metodologías modernas de desarrollo se centra en la importancia de la toma de requerimientos con un cliente, se le hicieron las adaptaciones convenientes para un proyecto enfocado a la funcionalidad de un módulo en particular.

El proyecto se divide en tres módulos principales.

Módulo de acoplamiento
  ~ Desarrollo de la representación interna del problema de acoplamiento, asñi como de una función heurística que evaúe una propuesta de solución.

Módulo de optimización
  ~ Desarrollo del algoritmo de optimización evolutivo.

Módulo de GUI
  ~ Diseño e implementación de una interfaz gráfica de usuario, con las consideraciones indicadas en la justificación del proyecto.

Las etapas que contempla el modelo de desarrollo se realizan de la forma siguiente: En la primera se hace el análisis y planeación de requerimientos de todo el proyecto. La segunda se realiza como se indica a continuación, iterando tres veces, una por cada módulo. Cabe mencionar que al final de cada fase, como el modelo de desarrollo propone, se tendrá una versión funcional de cada módulo del sistema.

1. Diseño en conjunto: Similar a la propuesta de diseño JAD del método RAD, se desarrolla en conjunto con los directores, expertos en el área, pero en este caso el enfoque es a la funcionalidad del sistema.

2. Fase de diseño: El cual se basa en los requerimientos obtenidos en el análisis, y en las iteraciones posteriores, se guia por los resultados de las pruebas realizadas en la iteración anterior.

3. Fase de generación de aplicación: Se realiza la implementación del código, junto con las pruebas de unidad correspondientes.

4. Revisión de usuario: Para los módulos del método de predicción se realizan pruebas del funcionamiento del algoritmo, comparando el resultado que arroje el sistema con un resultado conocido. Para el módulo de GUI, se sigue el modelo de desarrollo sin adaptaciones [[@kendall11]].

En la tercer etapa se realiza la integración del sistema, junto con las pruebas de integración correspondientes y, de ser requerido, la instalación del sistema. 

Además de las etapas indicadas por el modelo de desarrollo, se realizan algunas actividades previas o hasta paralelas al análisis de requerimientos. Debido a que el proyecto es un tanto ajeno al área de especialidad del equipo, se dará un tiempo para estudiar temas de biología molecular relacionados al proyecto y de Bioinformática, con particular interés en aproximaciones al problema que se hayan empleado en proyectos anteriores. Una vez con este respaldo, se tendrá una fase para analizar y decidir sobre las diferentes herramientas y plataformas en que se desarrollará el software.

<!-- En la actualidad los software de docking requieren que el usuario ingrese las moléculas a acoplar y espere su turno para que su petición sea atendida por un CPU remoto; esta petición puede tardar horas e incluso días en ser respondida. La propuesta actual es desarrollar un algoritmo genético que se use como un módulo del software especializado PyMOL. El algoritmo a desarrollar será un algoritmo de tipo genético con un paradigma llamado Age-Layered Population Structure (ALPS), éste previene que la población converja en un óptimo local (el pricipal problema de los algoritmos genéticos). El usuario ingresará tres archivos en formato PDB: el del ligando, el de la proteína y el que describe las cavidades de la proteína. Este último puede ser obtenido mediante el programa LISE, con la libertad de cambiar los parámetros que se requieran para el problema específico. Además se requiere el archivo descriptor de la topología del ligando en formato ITP que puede ser obtenido por el software ATB.

Una vez hecho esto, el algoritmo genético evaluará, con la ayuda de la herramienta externa GROMACS, diversas opciones en que las moléculas podrían acoplarse siendo califcada cada opción con una función de _scoring_ y el algoritmo devolverá la opción óptima que haya encontrado. -->
