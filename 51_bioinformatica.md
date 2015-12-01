# Bioinformática (alternativas descartadas)
## Gestión de la información
### Secuencias de aminoácidos
#### FASTA
En el mundo de la bioinformática las secuencias de aminoácidos pueden ser representadas para su manejo con un formato llamado FASTA. 

El formato FASTA es un formato de fichero informático basado en texto, utilizado para representar secuencias bien de ácidos nucleicos, bien de péptido, y en el que los pares de bases o los aminoácidos se representan usando códigos de una única letra. El formato también permite incluir nombres de secuencias y comentarios que preceden a las secuencias en sí.

La simplicidad del formato FASTA hace fácil el manipular y analizar secuencias usando herramientas de procesado de textos y lenguajes de guion como Python y PERL.

Una secuencia bajo formato FASTA comienza con una descripción en una única línea (línea de cabecera), seguida por líneas de datos de secuencia. La línea de descripción se distingue de los datos de secuencia por un símbolo `>` (mayor que) en la primera columna. La palabra siguiente a este símbolo es el identificador de la secuencia, y el resto de la línea es la descripción (ambos son opcionales). No debería existir espacio entre el `>` y la primera letra del identificador. Se recomienda que todas las líneas de texto sean menores de 80 caracteres. La secuencia termina si aparece otra línea comenzando con el símbolo `>`; esto indica el comienzo de otra secuencia.



## Aplicaciones
### NAMD
NAMD es un código paralelo de dinámica molecular, orientado a objetos, diseñado para la simulación de grandes sistemas moleculares. Preparación y análisis de simulación se integra en el paquete de visualización VMD. 


### elNémo
elNémo es la Web de interfaz a la red Modelo elástico (ENM), una manera rápida y sencilla para el cálculo de los modos de baja frecuencia de una macromolécula. Gracias a la aproximación RTB este servidor puede realizar cálculos para los sistemas de todos los átomo.
