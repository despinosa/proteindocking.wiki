# Delimitación del proyecto
En la actualidad los software de docking requieren que el usuario ingrese las moléculas a acoplar y espere su turno para que su petición sea atendida por un CPU remoto; esta petición puede tardar horas e incluso días en ser respondida. La propuesta actual es desarrollar un algoritmo genético que se use como un módulo del software especializado PyMOL. El algoritmo a desarrollar será un algoritmo de tipo genético con un paradigma llamado Age-Layered Population Structure (ALPS), éste previene que la población converja en un óptimo local (el pricipal problema de los algoritmos genéticos). El usuario ingresará tres archivos en formato `*.pdb`: el del ligando, el de la proteína y el que describe las cavidades de la proteína. Este último puede ser obtenido mediante el programa LISE, con la libertad de cambiar los parámetros que se requieran para el problema específico. Además se requiere el archivo descriptor de la topología del ligando en formato `*.itp`.

Una vez hecho esto, el algoritmo genético evaluará, con la ayuda de la herramienta externa GROMACS, diversas opciones en que las moléculas podrían acoplarse siendo califcada cada opción con una función de _scoring_ y el algoritmo devolverá la opción óptima que haya encontrado.

## Requerimientos del sistema
### Requerimientos funcionales
#### Primarios
Acoplamiento
  ~ El usuario podrá realizar el acoplamiento de las moléculas. Una vez cargado el par proteina, ligando se podrá solicitar la mejor predicción del acoplamiento del complejo desde el entorno de PyMOL.

Visualización
  ~ El usuario podrá visualizar el complejo acoplado resultante dentro del entorno de PyMOL. Tras terminada la predicción de acoplamiento, se mostrará una representación del complejo acoplado personalizable bajo las opciones de PyMOL.

Almacenamiento
  ~ El usuario podrá guardar el archivo de estructura del complejo acoplado resultante. Tras terminada la predicción de acoplamiento, se habilitará la opción de guardar en disco el archivo formato PDB del complejo para trabajo posterior.

#### Secundarios
<!--REVISAR
Carga desde PDB
  ~ El usuario podrá cargar las moléculas a acoplar usando su identificador del PDB.
-->
Carga <!--desde archivo-->
  ~ El usuario podrá cargar las moléculas a acoplar a partir del archivo de estructura en formato PDB. 

Vista de progreso
  ~ El usuario podrá visualizar el progreso del acoplamiento.


### Requerimientos no funcionales
#### Requerimientos técnicos
Eficiencia
  ~ El algoritmo deberá correr en un tiempo computacional aceptable. Debido a la naturaleza NP del problema, una solución trivial sería $O(n!)$. Se sabe, por otro lado, que los algoritmos genéticos tienen un tiempo computacional polinomial. El proceso de acoplamiento, iniciando desde el análisis de los archivos PDB de estructura  molecular y hasta la devolución de la mejor predicción, cumplirá la restricción de tiempo $O(n^a)$.

Robustez
  ~ El algoritmo, a pesar de incluir un factor estocástico, deberá arrojar resultados similares para un mismo caso de prueba.

Integración con PyMOL
  ~ La interacción con el usuario se hará, dentro de lo que permitan las restricciones técnicas, en la aplicación PyMOL.

Compatibilidad con PDB
  ~ Configuración de moléculas se cargará mediante archivos estándar PDB.

#### Requerimientos de políticas
Uso de software con licencia gratuita
  ~ Al ser un proyecto académico no existe un presupuesto para adquirir licencias de software. Se optará por software libre, dentro de lo posible.

Universalidad
  ~ Será accesible al mayor público posible, dentro de las ramas de la bioinformática, biofísica, bioquímica, química computacional, etc. Se publicará el software bajo una licencia libre a definir. Además se solicitará la publicación del proyecto en los medios dispuestos por los directores.

#### Requerimientos de usabilidad
Portabilidad
  ~ Funcionará íntegramente en cualquier plataforma que soporte la aplicación PyMOL.

Consistencia
  ~ Donde aplique, se adoptarán las convenciones ya esperadas de interfaz de usuario para mejorar la experiencia de uso. Por ejemplo, el ícono de diskette sirve para guardar, y otros íconos con los que el usuario ya está familiarizado.



## Restricciones del proyecto
### Restricciones de tiempo
El proyecto, comprendiendo el software funcional, las pruebas que se realicen sobre él y la documentación correspondiente debe de ser desarrollado en su totalidad para una entrega final en mayo de 2016. En diciembre de 2015 se realiza una entrega parcial que abarca los avances realizados hasta el momento, de acuerdo al cronograma planteado y el desempeño del equipo


### Restricciones de costo
Los recursos disponibles para el desarrollo del proyecto consisten en el tiempo designado del equipo de trabajo para él, así como los servicios, alojamiento y capital intelectual dispuesto por el instituto. No se cuenta con presupuesto para software de licencia, por lo que sólo se usará software gratuito o libre.


### Restricciones de alcance
El alcance del proyecto se limita a las etapas del proceso de software de análisis, diseño, implementación y pruebas. Debido a que el sistema es una aplicación de escritorio, la instalación queda en manos del usuario final. No se planea dar un mantenimiento continuado.


### Restricciones técnicas
El proyecto se desarrolla como una extensión al software PyMOL. Por ello, la elección de plataforma a emplear y recursos disponibles para el desarrollo del sistema se limita al lenguaje Python y la plataforma que provea PyMOL. Esto además garantiza una compatibilidad del sistema igual a la que ya ofrece PyMOL.

Además, al ser una aplicación de usuario final, se tiene como objetivo de implantación hardware de escritorio común, sin componenetes especializados. Esto se tendrá en cuenta para cualquier optimización que se decida realizar.


## Reglas de negocio
Archivos PDB
  ~ Los archivos que se cargarán en el sistema únicamente pueden ser de tipo PDB, uno con la información de una proteína y otro con la información de un ligando. Archivos con más de una cadena de estructura serán descartados como inválidos. Se validarán en base a la especificación indicada por el Worldwide Protein Data Bank [[@wwpdbesp]], donde se encuentra el formato y campos requeridos que tienen que tener dichos archivos PDB.

Complejo acoplado
  ~ Para iniciar el acoplamiento el usuario deberá de especificar una ruta donde guardar el archivo del par acoplado.

Archivo PDB de cavidades
  ~ El archivo de las cavidades de la proteína deberá tener el mismo formato que los archivos de cavidades del software LISE \ref{Herramientas-auxiliares}

Archivo ITP
  ~ Se necesitará el archivo de topología del ligando.

Archivo PDB de la proteína
  ~ El archivo PDB de la proteína deberá contener únicamente la información de la proteína.

