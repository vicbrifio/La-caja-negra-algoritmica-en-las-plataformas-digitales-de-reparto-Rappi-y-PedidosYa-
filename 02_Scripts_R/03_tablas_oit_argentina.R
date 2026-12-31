suppressPackageStartupMessages(library(readr))

entrada <- "01_Datos_Originales/argentina_oit_2026_indicadores.csv"
salida <- "03_Tablas_Procesadas/argentina_oit_2026_indicadores.csv"
datos <- read_csv(entrada, locale = locale(encoding = "UTF-8"), show_col_types = FALSE)
columnas <- c("sector", "medida", "periodicidad", "porcentaje_bajo_cbt", "encuesta", "publicacion", "referencia")
if (nrow(problems(datos)) || !identical(names(datos), columnas) || nrow(datos) != 4) {
  stop("Revise el esquema de la extracción OIT.")
}
if (anyNA(datos$porcentaje_bajo_cbt) || any(datos$porcentaje_bajo_cbt < 0 | datos$porcentaje_bajo_cbt > 100) ||
    anyDuplicated(datos[c("sector", "medida", "periodicidad")])) {
  stop("Porcentajes o claves inválidos en la extracción OIT.")
}
dir.create("03_Tablas_Procesadas", showWarnings = FALSE, recursive = TRUE)
if (!file.copy(entrada, salida, overwrite = TRUE)) stop("No se pudo escribir la tabla OIT.")
