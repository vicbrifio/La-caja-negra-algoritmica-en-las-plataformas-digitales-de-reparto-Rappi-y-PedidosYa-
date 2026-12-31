# La caja negra algorítmica en las plataformas digitales de reparto en América Latina (Argentina y Colombia)

Trabajo final del seminario *Ciencia de Datos aplicada a las Ciencias Sociales y a las Políticas Públicas*, FLACSO Argentina, CEIA, 2026.

Docente Dr. Felipe Ruíz Bruzzone.

Alumna: Victoria Brites Fioroni

Diciembre 2026

## Presentación

Dentro del marco regional latinoamericano, el estudio se concentra empíricamente en **Argentina y Colombia (2020–2026)** para analizar la gestión algorítmica y las asimetrías de información en **Rappi y PedidosYa**.

El diseño empírico asimétrico articula antecedentes regulatorios desde 2020 con indicadores cuantitativos recientes de 2025–2026.

Colombia aporta indicadores ocupacionales reportados por DISORLAB a partir de la GEIH y evaluaciones Fairwork. Argentina aporta evaluaciones Fairwork, indicadores laborales de la OIT de 2026, métricas corporativas de PedidosYa y análisis normativo y jurisprudencial.

El estudio distingue los niveles de evidencia utilizados para construir un grafo sociotécnico de control algorítmico y contrapesos institucionales.

## Organización y trazabilidad

La estructura adapta el [Protocolo TIER 4.0](https://www.projecttier.org/tier-protocol/protocol-4-0/) al proyecto.

La carpeta de insumos conserva los archivos de entrada y su [guía de fuentes](01_Datos_Originales/README.md). Los scripts preparan las matrices y generan las figuras. Los resultados se guardan mediante rutas relativas a la raíz.

```text
01_Datos_Originales/    Insumos compilados y guía de fuentes
02_Scripts_R/          Preparación, figuras y tablas
03_Tablas_Procesadas/  Tres matrices descargables en CSV
outputs/               Figuras PNG a 300 dpi y tabla de contraste
notebooks/             Ejecución en Google Colab
informe/               Espacio para el informe final
```

## Matrices descargables

- [Brechas Fairwork y DISORLAB](03_Tablas_Procesadas/brechas_fairwork_disorlab.csv) conserva las 8 filas y 14 columnas del insumo. La dimensión Fairwork incluye evaluaciones de plataformas de ambos países. Rappi constituye el único cruce directo bilateral. Los puntajes Fairwork y el proxy ocupacional de GEIH reportado por DISORLAB tienen escalas y universos diferentes. Los valores faltantes se conservan sin imputar ceros.

- [Indicadores OIT frente a la CBT](03_Tablas_Procesadas/argentina_oit_2026_indicadores.csv) reúne cuatro porcentajes del gráfico 7 de la OIT para Argentina. La encuesta corresponde a 2025 y la publicación a 2026. Se distinguen el ingreso bruto semanal y el neto mensual en reparto y transporte.

- [Contraste entre relato y evidencia](03_Tablas_Procesadas/comparacion_relato_vs_evidencia.csv) contiene cinco dimensiones que comparan afirmaciones públicas de PedidosYa con evidencia independiente. La comunicación corporativa constituye una fuente documental y carece del carácter de auditoría interna.

El grafo tiene **14 nodos y 15 aristas**. Sus relaciones y niveles de evidencia son una construcción propia y no demuestran causalidad. Los archivos del grafo permanecen separados de las tres matrices.

## Fuentes y alcance metodológico

- **Fairwork** aporta puntuaciones y evidencia de cumplimiento de estándares laborales.
- **DISORLAB y GEIH** aportan indicadores ocupacionales que funcionan como aproximación al trabajo de reparto. Su alcance depende de las categorías ocupacionales disponibles.
- **OIT** aporta resultados agregados de la encuesta argentina de 2025 sobre condiciones laborales en plataformas.
- **Comunicación corporativa** aporta afirmaciones públicas de PedidosYa sujetas a contraste documental.
- **Fuentes normativas y jurisprudenciales** permiten examinar los mecanismos de regulación y los contrapesos institucionales.

La comparación reconoce las diferencias entre períodos, unidades de análisis y universos de referencia.

## Bitácora de ejecución

Instalá R y los paquetes desde la consola de R o RStudio.

```r
install.packages(c(
  "readr", "dplyr", "tidyr", "ggplot2",
  "tidygraph", "ggraph", "igraph", "cowplot", "ggrepel"
))
```

Desde la carpeta raíz del repositorio, ejecutá el script maestro en una terminal.

```sh
Rscript 02_Scripts_R/00_reproducir.R
```

En la consola de R también podés usar el siguiente comando.

```r
source("02_Scripts_R/00_reproducir.R")
```

El maestro ejecuta las siguientes etapas en orden.

1. `00_preparar_matrices.R` valida y copia las matrices de impacto y contraste. Ejecuta `03_tablas_oit_argentina.R` para validar y exportar la extracción OIT.

2. `01_graficos_impacto_desigual.R` genera `outputs/fig1_brechas_impacto_desigual.png` a 300 dpi.

3. `02_grafo_sociotecnico.R` valida los identificadores y las aristas, y genera `outputs/fig2_grafo_algoritmico_juridico.png` a 300 dpi.

4. `04_resumen_contraste_relato.R` valida la comparabilidad y genera el CSV y la tabla Markdown en `outputs/tablas/`.

Inspeccioná ambos PNG antes de incorporarlos al informe.

La figura Fairwork incluye plataformas de ambos países y destaca el cruce bilateral directo de Rappi. Un cero indica que no se acreditó evidencia suficiente para asignar puntos.

Los indicadores reportados por DISORLAB corresponden a universos distintos y no permiten generalizar a todas las personas que trabajan en aplicaciones.

## Google Colab

La plantilla [verificacion_colab.ipynb](notebooks/verificacion_colab.ipynb) permite ejecutar la secuencia en Google Colab.

El notebook instala las dependencias, ejecuta el script maestro y muestra las matrices y figuras resultantes.

## Informe final

El [informe final de Victoria Brites Fioroni](informe/informe_flacso_9pag.pdf) tiene nueve páginas e incluye las dos figuras de `outputs/`.

## Verificación de reproducibilidad

La ejecución del script maestro en una carpeta limpia permite reproducir las tres matrices y las dos figuras guardadas en el repositorio.

La guía de fuentes y los archivos de entrada permiten revisar la procedencia de los datos y las decisiones de organización del análisis.
