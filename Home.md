El acoplamiento molecular de ligandos con estructuras de proteínas es un paso clave en el 
desarrollo de nuevos fármacos. Este problema de acoplamiento ha sido formulado en un 
problema de optimización de energía en las diferentes posibles uniones ligando con proteína.
Han surgido diversos sistemas que atacan dicho problema, por mencionar algunos tenemos los 
siguientes:

+ ClusPro
+ AutoDock 4
+ RosettaLigand

Los problemas clave que se atacan en el acoplamiento molecular son obtener la menor cantidad 
de energía posible entre las uniones del ligando con la proteína y realizarlo en un tiempo 
computacional razonable, es decir, el menor posible. Ya que al experimentar con proteínas hay 
millones de posibles ligandos que pueden ser acoplados.
Los primeros sistemas realizados para el docking utilizaban la transformada rápida de Fourier [1], 
para lograr un acercamiento eficiente a los posibles espacios acoplables. Otros tipos de sistemas 
explotaban el conocimiento bioquímico del proceso de acoplamiento, estos incluyen sistemas que 
implementaban algoritmos que utilizaban las formas de las moléculas e información fisicoquímica 
[2].

Se vio un avance significativo en sistemas más nuevos, ya utilizan algoritmos genéticos y 
algoritmos genéticos híbridos para atacar el problema.

El sistema AutoDock es uno de los más usados en el campo de acoplamiento molecular, ya que 
predice como las moléculas pequeñas se unen a otra molécula que tenga estructura tri-
dimensional conocida [3]. Este sistema utiliza tres diferentes algoritmos de búsqueda: simulated 
annealing (SA), algoritmo genético (GA) y algoritmo genético Lamarckiano (LGA). La desventaja 
con estos algoritmos es que están sujetos al problema de optimización local y debido a la 
naturaleza estocástica  de los algoritmos, para obtener resultados razonables en el sistema hay 
que correrlo múltiples veces, esto aumenta significativamente el tiempo computacional necesario 
para el acoplamiento. Es por eso que se han propuesto algoritmos evolutivos sostenibles, ya que 
tienen una mayor capacidad de atacar el problema de convergencia prematura que normalmente 
tiene los algoritmos genéticos tradicionales. De esta manera se propone un nuevo tipo de 
algoritmo genético, el algoritmo de Age-Layered Population Structure (ALPS) ya que con este 
algoritmo se puede medir el tiempo que ha estado el material genético evolucionando en alguna 
generación, de esta manera evitamos que el algoritmo se quede atorado una solución óptima local 
y pueda llegar o acercarse más a una solución óptima global [4], así como mejorar 
significativamente el tiempo computacional que toma en resolver el problema.