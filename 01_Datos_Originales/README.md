# Guía de insumos

Esta carpeta conserva los archivos de entrada del proyecto. Los CSV de impacto y contraste son compilaciones del equipo a partir de fuentes publicadas. No contienen microdatos ni registros internos de las plataformas. Los CSV del grafo describen una estructura construida por el equipo.

- `impacto_desigual_plataformas.csv` reúne puntajes Fairwork de Argentina y Colombia de 2025 e indicadores ocupacionales de DISORLAB a partir de GEIH. Las filas de cada fuente conservan su alcance. Las celdas vacías indican datos ausentes.
- `comparacion_relato_vs_evidencia.csv` registra afirmaciones de prensa atribuidas a PedidosYa y un contraste documental con OIT, DISORLAB y Fairwork. Sus cinco dimensiones tienen baja comparabilidad estadística.
- `grafo_nodos.csv` y `grafo_aristas.csv` codifican 14 nodos y 15 relaciones con sus fuentes y niveles de evidencia. El grafo es una construcción analítica y no demuestra causalidad.
- `argentina_oit_2026_indicadores.csv` es una extracción de cuatro porcentajes del gráfico 7 del informe de la OIT de 2026, basado en la encuesta Argentina 2025. Distingue ingresos brutos semanales y netos mensuales. La referencia de la CBT es una familia de dos personas adultas y dos niñas o niños, con valores de junio de 2025 y una proyección de inflación para julio. No contiene microdatos.

Fuente de la extracción OIT. Organización Internacional del Trabajo, *Plataformas digitales de reparto y transporte. Condiciones laborales, percepciones y desafíos para la representación colectiva en Argentina*, 2026, gráfico 7 y nota 9, p. 24. [Informe](https://doi.org/10.54394/00034520). La tabla es una adaptación realizada por el equipo a partir de una publicación bajo [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). La OIT no realizó, revisó ni aprobó esta adaptación y no debe considerarse una versión oficial. La OIT declina responsabilidad por su contenido o exactitud.
