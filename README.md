# La caja negra algorítmica en las plataformas digitales de reparto

Trabajo grupal del seminario Ciencia de Datos aplicada a las Ciencias Sociales y a las Políticas Públicas, FLACSO Argentina, CEIA, 2026. El estudio considera Rappi y PedidosYa y distingue las fuentes reportadas del grafo construido por el equipo.

## Organización y trazabilidad

La estructura adapta el [Protocolo TIER 4.0](https://www.projecttier.org/tier-protocol/protocol-4-0/) al proyecto. La carpeta de insumos conserva los archivos de entrada y su [guía de fuentes](01_Datos_Originales/README.md). Los scripts preparan las matrices y generan las figuras. Los resultados se guardan en rutas relativas a la raíz.

```text
01_Datos_Originales/    Insumos compilados y guía de fuentes
02_Scripts_R/          Preparación, figuras y tablas
03_Tablas_Procesadas/  Tres matrices descargables en CSV
outputs/               Figuras PNG a 300 dpi y tabla de contraste
notebooks/             Ejecución en Google Colab
informe/               Espacio para el informe final
```

## Matrices descargables

- [Brechas Fairwork y DISORLAB](03_Tablas_Procesadas/brechas_fairwork_disorlab.csv) conserva las 8 filas y 14 columnas del insumo. Los puntajes Fairwork y el proxy ocupacional de GEIH tienen escalas y universos diferentes. Los valores faltantes se conservan.
- [Indicadores OIT frente a la CBT](03_Tablas_Procesadas/argentina_oit_2026_indicadores.csv) reúne cuatro porcentajes del gráfico 7 de la OIT. La encuesta corresponde a 2025 y la publicación a 2026. Se distinguen el ingreso bruto semanal y el neto mensual.
- [Contraste entre relato y evidencia](03_Tablas_Procesadas/comparacion_relato_vs_evidencia.csv) contiene cinco dimensiones. Las afirmaciones de prensa de PedidosYa tienen comparabilidad estadística baja con las fuentes independientes. La comunicación corporativa no constituye una auditoría interna.

El grafo tiene 14 nodos y 15 aristas. Sus relaciones y niveles de evidencia son una construcción del equipo y no demuestran causalidad. Los archivos del grafo permanecen separados de las tres matrices.

## Bitácora de ejecución

Instala R y los paquetes desde la consola de R o RStudio.

```r
install.packages(c("readr", "dplyr", "tidyr", "ggplot2", "tidygraph", "ggraph", "igraph", "cowplot"))
```

Desde la raíz del repositorio, ejecuta el script maestro en una terminal.

```sh
Rscript 02_Scripts_R/00_reproducir.R
```

En la consola de R también puedes usar `source("02_Scripts_R/00_reproducir.R")`.

El maestro ejecuta las siguientes etapas en orden.

1. `00_preparar_matrices.R` valida y copia las matrices de impacto y contraste. Ejecuta `03_tablas_oit_argentina.R` para validar y exportar la extracción OIT.
2. `01_graficos_impacto_desigual.R` genera `outputs/fig1_brechas_impacto_desigual.png` a 300 dpi.
3. `02_grafo_sociotecnico.R` valida los identificadores y las aristas, y genera `outputs/fig2_grafo_algoritmico_juridico.png` a 300 dpi.
4. `04_resumen_contraste_relato.R` valida la comparabilidad y genera el CSV y la tabla Markdown en `outputs/tablas/`.

Inspecciona ambos PNG antes de incorporarlos al informe. La figura Fairwork destaca el cruce de Rappi entre países. Un cero indica que no se acreditó evidencia suficiente para asignar puntos. Los indicadores GEIH corresponden a universos distintos y no permiten generalizar a todas las personas que trabajan en aplicaciones.

La plantilla [verificacion_colab.ipynb](notebooks/verificacion_colab.ipynb) permite ejecutar la secuencia en Colab. El informe final de siete páginas se incorporará a `informe/informe_flacso_7pag.pdf` después de revisar cifras, citas y figuras.
