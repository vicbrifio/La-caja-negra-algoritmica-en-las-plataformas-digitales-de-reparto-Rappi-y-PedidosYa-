suppressPackageStartupMessages({
  library(readr)
  library(dplyr)
  library(igraph)
  library(tidygraph)
  library(ggraph)
  library(ggplot2)
})

dir.create("outputs", showWarnings = FALSE, recursive = TRUE)
nodos <- readr::read_csv("01_Datos_Originales/grafo_nodos.csv", show_col_types = FALSE, trim_ws = FALSE)
aristas <- readr::read_csv("01_Datos_Originales/grafo_aristas.csv", show_col_types = FALSE, trim_ws = FALSE)

required_nodes <- c("id", "etiqueta", "tipo", "capa", "grupo_analitico")
required_edges <- c("from", "to", "relacion", "nivel_evidencia", "fuente_respaldo")
if (length(setdiff(required_nodes, names(nodos)))) stop("Faltan columnas en grafo_nodos.csv.")
if (length(setdiff(required_edges, names(aristas)))) stop("Faltan columnas en grafo_aristas.csv.")
if (anyNA(nodos$id) || anyDuplicated(nodos$id)) stop("Hay IDs de nodos vacíos o duplicados.")
if (any(nodos$id != trimws(nodos$id))) stop("Hay espacios ocultos en IDs de nodos.")
if (anyNA(aristas$from) || anyNA(aristas$to)) stop("Hay extremos de arista vacíos.")
if (any(aristas$from != trimws(aristas$from)) || any(aristas$to != trimws(aristas$to))) stop("Hay espacios ocultos en from/to.")
if (anyDuplicated(aristas[c("from", "to", "relacion")])) stop("Hay aristas duplicadas.")
huerfanos <- setdiff(unique(c(aristas$from, aristas$to)), nodos$id)
if (length(huerfanos)) stop("Extremos sin nodo correspondiente: ", paste(huerfanos, collapse = ", "))
if (!all(nodos$grupo_analitico %in% c("U", "V"))) stop("grupo_analitico debe contener U/V.")

tipos_legibles <- c(
  actor = "Actor", variable_operativa = "Variable operativa",
  mecanismo_algoritmico = "Mecanismo algorítmico", insumo_datos = "Insumo de datos",
  efecto_impacto_desigual = "Impacto desigual", practica_estructural = "Práctica estructural",
  dimension_juridica_etica = "Dimensión jurídica/ética",
  instrumento_politica_publica = "Instrumento de política pública"
)
nodos$tipo <- ifelse(nodos$tipo %in% names(tipos_legibles), unname(tipos_legibles[nodos$tipo]), nodos$tipo)
niveles_legibles <- c(
  evidencia_empirica = "Evidencia empírica", inferencia_auditoria = "Inferencia de auditoría",
  evidencia_documental = "Evidencia documental",
  evidencia_cualitativa_comparada = "Evidencia cualitativa comparada",
  marco_normativo = "Marco normativo"
)
aristas$nivel_evidencia <- ifelse(aristas$nivel_evidencia %in% names(niveles_legibles),
                                  unname(niveles_legibles[aristas$nivel_evidencia]), aristas$nivel_evidencia)

# Posiciones centradas por capa; ggrepel separa las etiquetas en la exportación.
pos <- nodos %>% group_by(capa) %>% mutate(x = row_number() - (n() + 1) / 2, y = -capa) %>% ungroup()
# Puntos auxiliares sobre las aristas para que las etiquetas eviten las líneas.
muestras <- bind_rows(lapply(seq_len(nrow(aristas)), function(i) {
  a <- pos[match(aristas$from[i], pos$id), ]
  b <- pos[match(aristas$to[i], pos$id), ]
  t <- seq(0.04, 0.96, length.out = 35)
  data.frame(x = a$x + t * (b$x - a$x), y = a$y + t * (b$y - a$y), etiqueta = "")
}))
etiquetas <- bind_rows(select(pos, x, y, etiqueta), muestras)
red <- tidygraph::tbl_graph(nodes = nodos, edges = aristas, directed = TRUE)
fig <- ggraph(red, layout = "manual", x = pos$x, y = pos$y) +
  geom_edge_link(aes(linetype = nivel_evidencia), colour = "grey55",
                 arrow = grid::arrow(length = grid::unit(2.2, "mm")),
                 end_cap = circle(4, "mm"), linewidth = 0.55, alpha = 0.7) +
  geom_node_point(aes(color = tipo), size = 5) +
  ggrepel::geom_text_repel(data = etiquetas, aes(x, y, label = etiqueta), inherit.aes = FALSE,
                           direction = "both", size = 3, color = "#17212B",
                           bg.color = "white", bg.r = 0.15,
                           max.overlaps = Inf, max.iter = 10000, max.time = 5, seed = 42,
                           box.padding = 0.35, point.padding = 0.08,
                           point.size = c(rep(4, nrow(pos)), rep(0, nrow(muestras))),
                           segment.color = "grey65", segment.alpha = 0.6) +
  ggraph::scale_edge_linetype_discrete(name = "Nivel de evidencia") +
  labs(title = "Grafo sociotécnico y jurídico", color = "Tipo de nodo",
       caption = "Grafo construido a partir de fuentes citadas; no representa logs internos ni prueba causal.") +
  theme_graph(base_size = 10, base_family = "sans") +
  theme(legend.position = "bottom", legend.box = "vertical", plot.caption = element_text(size = 9))

ggsave("outputs/fig2_grafo_algoritmico_juridico.png", fig, width = 14, height = 10, dpi = 300)
