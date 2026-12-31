# Guía de insumos

Esta carpeta conserva los archivos de entrada del proyecto. Los CSV de impacto y contraste son compilaciones propias a partir de fuentes publicadas. No contienen microdatos ni registros internos de las plataformas. Los CSV del grafo describen una estructura construida por la autora.

## Descripción de los archivos de entrada

- `impacto_desigual_plataformas.csv` reúne puntajes Fairwork de Argentina y Colombia de 2025 e indicadores ocupacionales de DISORLAB a partir de la GEIH. Las filas de cada fuente conservan su alcance. Los valores faltantes (`NA`) indican datos ausentes.
- `comparacion_relato_vs_evidencia.csv` registra afirmaciones de prensa atribuidas a PedidosYa y un contraste documental con OIT, DISORLAB y Fairwork. Sus cinco dimensiones tienen baja comparabilidad estadística.
- `grafo_nodos.csv` y `grafo_aristas.csv` codifican 14 nodos y 15 relaciones con sus fuentes y niveles de evidencia. El grafo es una construcción analítica y no demuestra causalidad.
- `argentina_oit_2026_indicadores.csv` es una extracción de cuatro porcentajes del gráfico 7 del informe de la OIT de 2026, basado en la encuesta Argentina 2025. Distingue ingresos brutos semanales y netos mensuales. La referencia de la Canasta Básica Total (CBT) corresponde a un hogar tipo de dos personas adultas y dos niñas o niños, con valores de junio de 2025 y una proyección de inflación para julio. No contiene microdatos.

## Fuente y atribución de la extracción OIT

Organización Internacional del Trabajo (2026). *Plataformas digitales de reparto y transporte. Condiciones laborales, percepciones y desafíos para la representación colectiva en Argentina* (gráfico 7 y nota 9, p. 24). Oficina Internacional del Trabajo. [Informe](https://doi.org/10.54394/00034520).

Esta tabla es una adaptación realizada por la autora a partir de una publicación bajo licencia [Creative Commons Atribución 4.0 Internacional (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/). La OIT no realizó, revisó ni aprobó esta adaptación y no debe considerarse una versión oficial. La OIT declina toda responsabilidad por su contenido o exactitud.
