# Análisis
## Requerimientos del sistema
### Requerimientos funcionales
#### Primarios
Acoplamiento
  ~ El usuario podrá realizar el acoplamiento de las moléculas. Una vez cargado los archivos se podrá solicitar la mejor predicción del acoplamiento del complejo desde el entorno de PyMOL.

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
  ~ El usuario podrá cargar las moléculas a acoplar a partir de los archivos de estructura en formato PDB e ITP. 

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

Compatibilidad con PDB e ITP
  ~ La configuración de moléculas se cargará mediante archivos estándar PDB e ITP.

#### Requerimientos de políticas
Uso de software con licencia gratuita
  ~ Al ser un proyecto académico no existe un presupuesto para adquirir licencias de software. Se optará por software libre, dentro de lo posible.

Universalidad
  ~ Será accesible al mayor público posible, dentro de las ramas de la Bioinformática, Biofísica, Bioquímica, Química Computacional, etc. Se publicará el software bajo una licencia libre a definir. Además se solicitará la publicación del proyecto en los medios dispuestos por los directores.

#### Requerimientos de usabilidad
Portabilidad
  ~ Funcionará íntegramente en cualquier plataforma que soporte en su totalidad a las dependencias, particularmente Python y GROMACS.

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
Al ser una aplicación de usuario final, se tiene como objetivo de implantación el hardware de escritorio común, sin componenetes especializados. Esto se tendrá en cuenta para cualquier optimización que se decida realizar.


## Reglas de negocio
### Archivos PDB e ITP
Los archivos que se cargarán en el sistema únicamente pueden ser de tipo PDB e ITP. El archivo PDB del ligando sólo contendrá una cadena, al igual que el archivo de las cavidades, el archivo de la proteína puede contener n cadenas y el archivo ITP será validado por GROMACS. Se validarán los archivos PDB en base a la especificación indicada por el Worldwide Protein Data Bank [[@wwpdbesp]].

### Complejo acoplado
Para iniciar el acoplamiento el usuario deberá de especificar una ruta donde guardar el archivo del par acoplado.

### Archivo PDB de cavidades
El archivo de las cavidades de la proteína deberá tener el mismo formato que los archivos de cavidades del software LISE, como se especifica en el apartado \vref{lise}.

### Archivo ITP
Se necesitará el archivo de topología del ligando en formato ITP (apartado \vref{itp}), como lo acepte la herramienta auxiliar GROMACS.

### Archivo PDB de la proteína
El archivo PDB de la proteína deberá contener únicamente la información de la proteína.

## Casos de uso
Con base en los requerimientos funcionales, se identifican tres diferentes casos de uso principales para el sistema. En la figura \ref{cu-general} se muestran dichos casos de uso englobados en un diagrama general. Posteriormente se describe cada caso de uso más a detalle.

![Casos de uso generales del proyecto.\label{cu-general}](img/DiagramasUML/UseCases/usecase_general.png)

### Caso de uso: Carga de moléculas
Figura \ref{cu-carga}.

![Carga de moléculas.\label{cu-carga}](img/DiagramasUML/UseCases/usecase_1.png)

#### Iteración
Primera iteración.

#### Actor principal
Usuario.

#### Objetivo en contexto
Utilizando la interfaz gráfica del sistema, cargar archivos PDB e ITP con las configuraciones de la proteína y el ligando para ser validados por el sistema y así poder empezar el proceso de acoplamiento de moléculas.

#### Precondiciones
Iniciar el sistema y tener los archivos PDB e ITP correspondientes en una ruta válida de la computadora del usuario, es decir que tenga los suficientes priviligios de acceso para lectura y escritura.

#### Disparador
El usuario decide realizar el acoplamiento de dos moléculas.

#### Escenario
1. El usuario inicia la aplicación de escritorio.

2. El usuario da click en el botón de cargar proteína.

3. El usuario escoge la ruta donde se encuentra el archivo PDB de la proteína.

4. El sistema indica si el archivo PDB de la proteína es válido.

5. El usuario da click en el botón de cargar ligando.

6. El usuario escoge la ruta donde se encuentra el archivo PDB del ligando a acoplar.

7. El sistema indica si el archivo PDB del ligando es válido.

8. El usuario da click en el botón de cargar el archivo que describe los huecos de la proteína.

9. El usuario escoge la ruta donde se encuentra el archivo PDB que describe los huecos de la proteína.

10. El sistema indica si el archivo PDB de los huecos de la proteína es válido.

11. El usuario da click en el botón de cargar el archivo ITP del ligando.

12. El usuario escoge la ruta donde se encuentra el archivo ITP del ligando.

13. El sistema indica si el archivo ITP del ligando es válido.

14. Se habilita el botón de realizar acoplamiento.

#### Excepciones
1. Los archivos PDB y/o ITP cargados en el sistema no son válidos.

#### Prioridad
Alta, es necesaria para realizar el proceso de acoplamiento de moléculas.

#### Frecuencia de uso
Frecuencia alta.

#### Canal al actor
A través de la interfaz gráfica implementada por el software PyMOL.

#### Actores secundarios
PyMOL
  ~ Desde la intefaz de usuario de PyMOL se realiza la carga de archivos que se utilizarán en el sistema.


### Caso de uso: Acoplamiento
Figura \ref{cu-acoplamiento}.

![Realización de acoplamiento. \label{cu-acoplamiento}](img/DiagramasUML/UseCases/usecase_2.png)

#### Iteración
Primera iteración.

#### Actor principal
Usuario.

#### Objetivo en contexto
Realizar el acoplamiento entre dos moléculas, una proteína a elegir por el usuario y un ligando a elegir por el usuario y visualizar un porcentaje del progreso avanzado por el sistema.

#### Precondiciones
Previamente se debió de haber cargado un archivo PDB para la proteína, un archivo PDB para el ligando, un archivo PDB que describa las cavidades y un archivo ITP del ligando, todos estos validados por el sistema. Una vez hecho esto, el botón que ejecuta el proceso del acoplamiento de moléculas se activa.

#### Disparador
El usuario decide realizar el acoplamiento de las dos moléculas previamente cargadas, una vez que han pasado la validación del sistema.

#### Escenario
1. El usuario da click en el botón "realizar acoplamiento".

2. El usuario empieza a visualizar un porcentaje del progreso que ha avanzado el sistema.

3. El sistema presenta un aviso de que se ha terminado el acoplamiento de las moléculas.

#### Excepciones
1. El algoritmo de acoplamiento puede tardar un tiempo mayor al propuesto por el sistema.
2. El sistema mandará un aviso en caso de que ocurra un error interno.

#### Prioridad
Alta, el acoplamiento molecular es el objetivo principal del sistema.

#### Frecuencia de uso
Frecuencia alta.

#### Canal al actor
A través de la interfaz gráfica implementada por el software PyMOL.

#### Actores secundarios
GROMACS
  ~ La herramienta auxiliar GROMACS se utilizará para el cálculo de la energía entre una propuesta de complejo proteína-ligando, la herramienta auxiliar devolverá como salida la energía en KJ/mol

PyMOL
  ~ El acoplamiento se realiza desde la interfaz de usuario de PyMOL.


### Caso de uso: Visualización
Figura \ref{cu-visualizacion}.

![Visualización de complejo acoplado. \label{cu-visualizacion}](img/DiagramasUML/UseCases/usecase_3.png)

#### Iteración
Primera iteración.

#### Actor principal
Usuario.

#### Objetivo en contexto
Visualizar el complejo acoplado mediante funciones de modelado molecular propuestas en PyMOL y guardar la configuración del complejo acoplado.

#### Precondiciones
El sistema debió de haber terminado de realizar al 100% el acoplamiento molecular entre dos moléculas previamente cargadas.

#### Disparador
El sistema termina de realizar el acoplamiento de las moléculas previamente cargadas.

#### Escenario
1. El progreso del acoplamiento de las moléculas llega a un 100%.

2. El sistema da un aviso de que el acoplamiento ha sido satisfactorio.

3. El sistema abre un visor de modelado del complejo acoplado.

4. El sistema habilita un botón de guardar configuración del complejo.

5. El usuario puede o no guardar dicha configuración en su computadora.

#### Excepciones
1. El sistema mandará un aviso en caso de que el proceso de acoplamiento entre moléculas haya fallado.

#### Prioridad
Alta, una vez concluido el acoplamiento satisfactoriamente, el sistema mostrará el complejo acoplado en el visor molecular.

#### Frecuencia de uso
Frecuencia de uso alta.

#### Canal al actor
A través de la interfaz gráfica y el visor molecular implementado por el software PyMOL.

#### Actores secundarios
PyMOL
  ~ Se utiliza la interfaz de usuario de PyMOL para visualizar la propuesta de acoplamiento generada.
