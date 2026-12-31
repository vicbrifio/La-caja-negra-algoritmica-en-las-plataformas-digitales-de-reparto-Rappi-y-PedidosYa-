suppressPackageStartupMessages({
  library(readr)
})

dir.create("outputs/tablas", showWarnings = FALSE, recursive = TRUE)

archivo <- "03_Tablas_Procesadas/comparacion_relato_vs_evidencia.csv"
columnas_requeridas <- c(
  "dimension", "relato_corporativo_fuente", "relato_corporativo_dato",
  "estatus_relato", "evidencia_independiente_fuente",
  "evidencia_independiente_dato", "comparabilidad_estadistica",
  "lectura_sociotecnica"
)

if (!file.exists(archivo)) stop("No se encuentra ", archivo)
contraste <- readr::read_csv(
  archivo,
  locale = readr::locale(encoding = "UTF-8"),
  show_col_types = FALSE,
  na = c("", "NA")
)

problemas <- readr::problems(contraste)
if (nrow(problemas)) {
  stop("El CSV tiene problemas de lectura; revise encoding y estructura antes de exportar.")
}
if (!identical(names(contraste), columnas_requeridas)) {
  stop("El esquema no coincide. Columnas observadas: ", paste(names(contraste), collapse = ", "))
}
if (!nrow(contraste)) stop("El CSV no contiene filas.")
if (anyNA(contraste$comparabilidad_estadistica) ||
    any(contraste$comparabilidad_estadistica != "baja_no_equivalente")) {
  stop("Todas las filas deben declarar comparabilidad_estadistica = baja_no_equivalente.")
}

salida_csv <- "outputs/tablas/comparacion_relato_vs_evidencia.csv"
salida_md <- "outputs/tablas/comparacion_relato_vs_evidencia.md"
readr::write_csv(contraste, salida_csv, na = "NA")

escapar <- function(x) {
  x <- ifelse(is.na(x), "NA", as.character(x))
  gsub("\\|", "\\\\|", gsub("[[:cntrl:]]+", " ", x))
}

linea <- function(valores) paste0("| ", paste(escapar(valores), collapse = " | "), " |")
tabla <- c(
  "# Contraste entre relato corporativo y evidencia independiente",
  "",
  "La comunicación corporativa de prensa se presenta como relato público; no constituye auditoría interna ni medición independiente. Las fuentes y universos resumidos aquí no son estadísticamente equivalentes.",
  "",
  linea(names(contraste)),
  linea(rep("---", ncol(contraste))),
  apply(as.data.frame(contraste, stringsAsFactors = FALSE), 1, linea),
  ""
)
writeLines(enc2utf8(tabla), salida_md, useBytes = TRUE)

message("Validado: ", nrow(contraste), " filas × ", ncol(contraste), " columnas.")
message("Salidas: ", salida_csv, " y ", salida_md)
