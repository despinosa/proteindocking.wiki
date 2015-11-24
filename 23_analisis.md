# Análisis
Con base en los requerimientos funcionales, se identifican tres diferentes casos de uso principales para el sistema. En la siguiente figura se muestran dichos casos de uso englobados en un diagrama general. Posteriormente se describe cada caso de uso más a detalle.

![Casos de uso generales del proyecto.](img/DiagramasUML/UseCases/usecase_general.png)

## Caso de uso: Carga de moléculas
![Carga de moléculas.](img/DiagramasUML/UseCases/usecase_1.png)

### Iteración
Primera iteración, última modificación realizada el 26 de Octubre del 2015 por Jesús Fernández

### Actor principal
Usuario.

### Objetivo en contexto
Utilizando la interfaz gráfica del sistema, cargar archivos PDB con la configuración de una proteína y un archivo PDB con la configuración de un ligando para ser validados por el sistema y así poder empezar el proceso de acoplamiento de moléculas.

### Precondiciones
Iniciar el sistema y tener los archivos PDB correspondientes en una ruta válida del ordenador del usuario, es decir que tenga los suficientes priviligios de acceso para lectura y escritura.

### Disparador
El usuario decide realizar el acoplamiento de dos moléculas.

### Escenario
1. El usuario inicia la aplicación de escritorio.

2. El usuario da click en el botón de cargar proteína.

3. El usuario escoge la ruta donde se encuentra el archivo PDB de la proteína.

4. El sistema indica si el archivo PDB de la proteína es válido.

5. El usuario da click en el botón de cargar ligando.

6. El usuario escoge la ruta donde se encuentra el archivo PDB del ligando a acoplar.

7. El sistema indica si el archivo PDB del ligando es válido.

8. Se habilita el botón de realizar acoplamiento.

### Excepciones
1. Los archivos PDB cargados en el sistema no son válidos.

### Prioridad
Alta, es necesaria para realizar el proceso de acoplamiento de moléculas.

### Frecuencia de uso
Frecuencia alta.

### Canal al actor
A través de la interfaz gráfica implementada por el software PyMOL.

### Actores secundarios
PyMOL
  ~ Desde la intefaz de usuario de PyMOL se realiza la carga de archivos que se utilizarán en el sistema.


## Caso de uso: Acoplamiento
![Realización de acoplamiento.](img/DiagramasUML/UseCases/usecase_2.png)

### Iteración
Primera iteración, última modificación realizada el 26 de Octubre del 2015 por Jesús Fernández

### Actor principal
Usuario.

### Objetivo en contexto
Realizar el acoplamiento entre dos moléculas, una proteína a elegir por el usuario y un ligando a elegir por el usuario y visualizar un porcentaje del progreso avanzado por el sistema.

### Precondiciones
Previamente se debió de haber cargado un archivo PDB para la proteína, validado por el sistema y un archivo PDB para el ligando, también validado por el sistema. Una vez hecho esto, el botón que ejecuta el proceso del acoplamiento de moléculas se activa.

### Disparador
El usuario decide realizar el acoplamiento de las dos moléculas previamente cargadas, una vez que han pasado la validación del sistema.

### Escenario
1. El usuario da click en el botón "realizar acoplamiento".

2. El usuario empieza a visualizar un porcentaje del progreso que ha avanzado el sistema.

3. El sistema presenta un aviso de que se ha terminado el acoplamiento de las moléculas.

### Excepciones
1. El algoritmo de acoplamiento puede tardar un tiempo mayor al propuesto por el sistema.
2. El sistema mandará un aviso en caso de que ocurra un error interno.

### Prioridad
Alta, el acoplamiento molecular es el objetivo principal del sistema.

### Frecuencia de uso
Frecuencia alta.

### Canal al actor
A través de la interfaz gráfica implementada por el software PyMOL.

### Actores secundarios
GROMACS
  ~ La primer etapa del acoplamiento para el ligando es el análisis de sus modos normales. Se realizará por medio del software GROMACS. El archivo de estructura molecular correspondiente se carga en este programa y se realiza el análisis de modos normales a fin de identificar los puntos flexibles de la molécula.

LISE
  ~ La primer etapa del acoplamiento para la proteína es el análisis de cavidades en su superficie, donde se puede acoplar el ligando. Se realizará mediante el software LISE. El archivo de estructura molecular correspondiente se carga en este programa y se realiza el análisis a fin de identificar los posibles sitios de unión con el ligando.

PyMOL
  ~ El acoplamiento se realiza desde la interfaz de usuario de PyMOL.


## Caso de uso: Visualización
![Visualización de complejo acoplado.](img/DiagramasUML/UseCases/usecase_3.png)

### Iteración
Primera iteración, última modificación realizada el 26 de Octubre del 2015 por Jesús Fernández

### Actor principal
Usuario.

### Objetivo en contexto
Visualizar el complejo acoplado mediante funciones de modelado molecular propuestas en PyMOL y guardar la configuración del complejo acoplado.

### Precondiciones
El sistema debió de haber terminado de realizar al 100% el acoplamiento molecular entre dos moléculas previamente cargadas.

### Disparador
El sistema termina de realizar el acoplamiento de las moléculas previamente cargadas.

### Escenario
1. El progreso del acoplamiento de las moléculas llega a un 100%.

2. El sistema da un aviso de que el acoplamiento ha sido satisfactorio.

3. El sistema abre un visor de modelado del complejo acoplado.

4. El sistema habilita un botón de guardar configuración del complejo.

5. El usuario puede o no guardar dicha configuración en su ordenador.

### Excepciones
1. El sistema mandará un aviso en caso de que el proceso de acoplamiento entre moléculas haya fallado.

### Prioridad
Alta, una vez concluido el acoplamiento satisfactoriamente, el sistema mostrará el complejo acoplado en el visor molecular.

### Frecuencia de uso
Frecuencia de uso alta.

### Canal al actor
A través de la interfaz gráfica y el visor molecular implementado por el software PyMOL.

### Actores secundarios
PyMOL
  ~ Se utiliza la interfaz de usuario de PyMOL para visualizar la propuesta de acoplamiento generada.

<!--
## Caso de uso: Carga de moléculas
![Carga de moléculas.](img/DiagramasUML/UseCases/usecase_1.png)

------------------ ------------------------------------------------------------
Sistema            Sistema de acoplamiento molecular.

Caso de uso        Carga de moléculas.

Actores            Usuario, sistema de acoplamiento molecular.

Datos              El sistema tiene la opción de especificar la ruta de donde se encuentra el archivo PDB de las moléculas que el usuario desea acoplar, los cuales serán validados por el sistema. Si la validación fue satisfactoria, el usuario podrá empezar a realizar el acoplamiento de las moléculas.

Estímulo           Mediante un botón que se encuentra en la interfaz gráfica del sistema de acoplamiento se podrá abrir un asistente donde se podrá escoger el archivo PDB a procesar.

Respuesta          Validación de los archivos PDB

Comentarios        Inicialmente se podrán cargar dos archivos PDB, el de la enzima y el de ligando a acoplar.
------------------ ------------------------------------------------------------


## Caso de uso: Acoplamiento

![Realización de acoplamiento.](img/usecase_2.png)

------------------ ------------------------------------------------------------
Sistema            Sistema de acoplamiento molecular.

Caso de uso        Acoplamiento de moléculas.

Actores            Usuario, sistema de acoplamiento molecular.

Datos              Una vez cargado la configuración de las moléculas el sistema iniciará la ejecución del algoritmo propuesto para encontrar el mejor espacio conformacional entre las moléculas en un tiempo computacional aceptable, se podrá visualizar el progreso del algoritmo.

Estímulo           Los archivos PDB de las moléculas a acoplar y el evento de botón para iniciar el proceso.

Respuesta          Visualización del progreso del algoritmo y un modelado final del complejo acoplado.

Comentarios        El usuario podrá visualizar el porcentaje del progreso realizado.
------------------ ------------------------------------------------------------


## Caso de uso: Visualización

![Visualización de complejo acoplado.](img/usecase_3.png)

------------------ ------------------------------------------------------------
Sistema            Sistema de acoplamiento molecular.

Caso de uso        Visualización de complejo acoplado.

Actores            Usuario, sistema de acoplamiento molecular.

Datos              Una vez terminado el proceso de acoplamiento, el usuario podrá visualizar el complejo acoplado, simulado en PyMOL y tendrá la opción de guardar la configuración de las moléculas acopladas y podrá ver la energía óptima calculada.
Estímulo           Proceso del algoritmo de acoplamiento.
Respuesta          Modelado gráfico de el complejo acoplado, haciendo uso de la interfaz de PyMOL.
Comentarios        Para visualizar el complejo acoplado, se utilizará el sistema de visualización molecular de código abierto PyMOL.
------------------ ------------------------------------------------------------
-->
