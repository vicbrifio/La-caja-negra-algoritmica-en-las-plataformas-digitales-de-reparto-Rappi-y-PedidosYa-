# Ejecutar desde la raíz del repositorio.
for (script in c("00_preparar_matrices.R", "01_graficos_impacto_desigual.R",
                 "02_grafo_sociotecnico.R", "04_resumen_contraste_relato.R")) {
  message("Ejecutando ", script)
  source(file.path("02_Scripts_R", script), encoding = "UTF-8", local = new.env())
}
