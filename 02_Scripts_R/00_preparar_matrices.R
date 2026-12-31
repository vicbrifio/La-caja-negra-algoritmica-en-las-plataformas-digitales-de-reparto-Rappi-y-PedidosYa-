suppressPackageStartupMessages(library(readr))

origen <- "01_Datos_Originales"
destino <- "03_Tablas_Procesadas"
dir.create(destino, showWarnings = FALSE, recursive = TRUE)

copiar_matriz <- function(entrada, salida, columnas) {
  datos <- read_csv(entrada, locale = locale(encoding = "UTF-8"), show_col_types = FALSE)
  if (nrow(problems(datos)) || !nrow(datos) || length(setdiff(columnas, names(datos)))) {
    stop("Esquema o lectura inválida: ", entrada)
  }
  if (!file.copy(entrada, salida, overwrite = TRUE)) stop("No se pudo escribir: ", salida)
}

# Se conservan los bytes de las matrices entregadas, incluidos sus valores faltantes.
copiar_matriz(file.path(origen, "impacto_desigual_plataformas.csv"),
              file.path(destino, "brechas_fairwork_disorlab.csv"),
              c("pais", "plataforma", "fuente", "panel_grafico"))
copiar_matriz(file.path(origen, "comparacion_relato_vs_evidencia.csv"),
              file.path(destino, "comparacion_relato_vs_evidencia.csv"),
              c("dimension", "comparabilidad_estadistica"))
source("02_Scripts_R/03_tablas_oit_argentina.R", encoding = "UTF-8", local = new.env())
