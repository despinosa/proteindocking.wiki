\part{Planteamiento del problema}

# Definición
El acoplamiento molecular de estructuras de ligandos con proteínas es un paso clave en el desarrollo de nuevos fármacos, ya que al unir una molécula, comunmente un ligando pequeño, a otra más grande se realizan cambios fisiológicos, las uniones conformadas muestran una complementaridad en energía y geometría [[@teodoro01]]. Este problema se define como el proceso de buscar ligandos que se unan a una proteína de manera geométrica y energética aceptable para las dos moléculas. Ha sido formulado en un problema de optimización de energía en las diferentes posibles uniones ligando con proteína.

Esto se puede atacar utilizando algoritmos de acoplamiento. Los problemas clave que se atacan en dichos algoritmos son obtener la menor energía libre posible entre las uniones del ligando con la proteína y realizarlo en un tiempo computacional razonable, es decir, el menor posible. Esto último es relevante porque al experimentar con la conformación de las dos moléculas resulta una infinidad de posibilidades de acoplamientos resultantes.

Entonces se necesita por un lado una función de valoración que pueda distinguir con alta selectividad y eficiencia entre estructuras acopladas correctamente e incorrectamente, según su energía total. Por otro lado, se requiere un algoritmo de búsqueda que pueda realizar robusta y eficientemente la minimización global de dicha función de valoración. Es importante destacar que para este problema es particularmente importante encontrar la conformación óptima global y no localmente.

<!-- Se han identificado tres clasificaciones de los complejos proteína-ligando de acuerdo a su acomodación conformacional. Esto viene de mano con la flexibilidad de las moléculas. En el primer caso (A en la figura) la proteína se deforma para dar espacio al ligando; esto es típico en interacciones sirviendo de regulación. En el segundo caso (B) el cambio de conformación se da en el ligando; esto es característico de transformaciones enzimaticas. El tercer caso (C) ocurre una acomodación mutua entre las moléculas; esto ocurre en interacciones para el transporte del ligando. [[@klotz74]] -->

El presente trabajo se enfoca a dar una solución aproximada al acoplamiento en el caso en que ni la proteína ni el ligando son flexibles. Este caso se da, por ejemplo, cuando se acoplan neurotransmisores o proteínas de transporte vitales.

## Objetivo del proyecto
Desarrollar un sistema computacional para simular el acoplamiento molecular de un ligando a una proteína considerando restricciones geométricas y energéticas usando técnicas evolutivas.
