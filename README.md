# La caja negra algorítmica en las plataformas digitales de reparto (Rappi y PedidosYa)

Repositorio reproducible del trabajo grupal del seminario **Ciencia de Datos aplicada a las Ciencias Sociales y a las Políticas Públicas** (FLACSO Argentina — CEIA, 2026; Docente: Dr. Felipe Ruiz Bruzzone).

## Alcance y separación rigurosa de fuentes

- **Dato reportado / secundario:** `data/impacto_desigual_plataformas.csv` conserva puntuaciones y evidencia de *Fairwork Argentina y Colombia (2025)* e indicadores reportados por *DISORLAB (2026)* a partir de la GEIH 2025–2026 (DANE). Los puntajes Fairwork y los porcentajes proxy se muestran por separado; sus fuentes y alcances no son equivalentes. No se agregaron datos de Fundar ni de Cutro Dumas a este CSV.
- **Comunicación corporativa y contraste documental:** `data/comparacion_relato_vs_evidencia.csv` organiza cinco dimensiones que contrastan afirmaciones públicas de prensa de PedidosYa con evidencia independiente atribuida a OIT, DISORLAB y Fairwork. El relato corporativo de prensa no es auditoría interna; las fuentes y universos no son estadísticamente equivalentes (`baja_no_equivalente` en todas las filas). Esta matriz no se fusiona con el CSV de impacto ni convierte afirmaciones periodísticas en mediciones.
- **Indicadores OIT para Argentina (módulo pendiente):** se prevé mantener `data/argentina_oit_2026_indicadores.csv` como tabla separada y procesarla con `scripts/03_tablas_oit_argentina.R`. Esos dos archivos no están en este repositorio; no se generaron tablas ni se reconstruyeron cifras desde resúmenes narrativos.
- **Grafo construido por el equipo:** `data/grafo_nodos.csv` (14 nodos) y `data/grafo_aristas.csv` (15 aristas) codifican relaciones, mecanismos, impactos y dimensiones jurídicas/públicas. Incluyen trazabilidad de fuente y nivel de evidencia; **no** son *logs* internos ni prueba causal.
- **Evidencia cualitativa/documental:** las referencias de Fundar/Etchemendy y Cutro Dumas aparecen únicamente como respaldo de relaciones del grafo, con niveles `evidencia_documental` y `evidencia_cualitativa_comparada`. No se transforman en observaciones cuantitativas del CSV de impacto.
- **Simulación (si aplica):** cualquier escenario ilustrativo de reglas algorítmicas debe ir en un archivo separado (`data/simulacion_reglas_algoritmicas.csv`) y nunca mezclarse con datos reportados. Este repositorio no incluye una simulación.

## Estructura del repositorio

```text
proyecto-csc-plataformas/
├── README.md
├── .gitignore
├── data/
│   ├── impacto_desigual_plataformas.csv
│   ├── comparacion_relato_vs_evidencia.csv
│   ├── argentina_oit_2026_indicadores.csv  # pendiente de incorporar
│   ├── grafo_nodos.csv
│   └── grafo_aristas.csv
├── scripts/
│   ├── 01_graficos_impacto_desigual.R
│   ├── 02_grafo_sociotecnico.R
│   ├── 03_tablas_oit_argentina.R            # pendiente de incorporar
│   └── 04_resumen_contraste_relato.R
├── notebooks/
│   └── verificacion_colab.ipynb
├── outputs/
│   ├── fig1_brechas_impacto_desigual.png
│   ├── fig2_grafo_algoritmico_juridico.png
│   └── tablas/
│       ├── comparacion_relato_vs_evidencia.csv
│       └── comparacion_relato_vs_evidencia.md
└── informe/
    └── informe_flacso_7pag.pdf
```

## Ejecución reproducible

Instala las dependencias una vez en la consola de R o RStudio:

```r
install.packages(c("readr", "dplyr", "tidyr", "ggplot2", "tidygraph", "ggraph", "igraph", "cowplot"))
```

Desde la raíz del repositorio, ejecuta los scripts en este orden, en una Terminal (por ejemplo, Terminal de RStudio/Posit Cloud, PowerShell o la terminal del sistema):

```sh
Rscript scripts/01_graficos_impacto_desigual.R
Rscript scripts/02_grafo_sociotecnico.R
Rscript scripts/04_resumen_contraste_relato.R
```

El script 04 valida el esquema UTF-8 de la matriz de contraste y que todas sus filas indiquen `baja_no_equivalente`; genera `outputs/tablas/comparacion_relato_vs_evidencia.csv` y `.md`. El módulo OIT argentino podrá ejecutarse cuando se incorporen el CSV fuente y `scripts/03_tablas_oit_argentina.R`; todavía no forma parte de la secuencia ejecutable.

También puedes correrlos desde la consola `>` de R/RStudio con:

```r
source("scripts/01_graficos_impacto_desigual.R")
source("scripts/02_grafo_sociotecnico.R")
source("scripts/04_resumen_contraste_relato.R")
```

Se generan `outputs/fig1_brechas_impacto_desigual.png` y `outputs/fig2_grafo_algoritmico_juridico.png`. Inspecciona ambos PNG antes de incorporarlos al informe. En Posit Cloud, abre el proyecto y ejecuta los mismos scripts desde su raíz.

La plantilla [`notebooks/verificacion_colab.ipynb`](notebooks/verificacion_colab.ipynb) comprueba la presencia de CSV y PNG, resume filas/columnas y muestra metadatos de trazabilidad. En Colab, sube o monta el repositorio y ajusta `ROOT` en la primera celda si hace falta. Enlace de Colab (reemplazar cuando el notebook esté publicado): `https://colab.research.google.com/drive/REEMPLAZAR_ID_DEL_NOTEBOOK`.

## Limitaciones metodológicas

No se imputan valores faltantes ni se inventan cifras de GEIH/DISORLAB o Fairwork. La figura de puntajes solo usa valores observados; el panel de porcentajes se incluye únicamente cuando hay datos disponibles, conserva los NA y advierte que fuentes y alcances difieren. La fila DISORLAB es un proxy no probabilístico basado en ocupaciones sin módulo de apps, por lo que no permite generalizar a toda la población de trabajadores de plataformas.

El grafo es una estructura heurística construida por el equipo con fuentes y niveles de evidencia documentados. El script valida columnas, IDs duplicados, espacios ocultos y que cada `from`/`to` exista en `id` antes de graficar. Admite los tipos `insumo_datos` y `practica_estructural`, y los niveles `evidencia_documental` y `evidencia_cualitativa_comparada`. El atributo `conjunto_bipartito` (U/V) se conserva para análisis opcional; el dibujo organiza los 14 nodos por capa y separa las etiquetas automáticamente. La visualización no representa logs internos ni demuestra causalidad.

El informe final de siete páginas se ubicará en `informe/informe_flacso_7pag.pdf`. Se incorpora después de revisar las figuras y el contenido académico.

La matriz de impacto conserva 8 filas × 14 columnas; el grafo contiene 14 nodos y 15 aristas. La matriz de contraste contiene 5 filas × 8 columnas y se reporta por separado. El borrador PDF de siete páginas no está incluido, por lo que su correspondencia final entre citas, cifras y figuras se debe revisar cuando se incorpore.
