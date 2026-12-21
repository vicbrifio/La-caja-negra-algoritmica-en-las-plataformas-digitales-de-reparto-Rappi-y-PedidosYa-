suppressPackageStartupMessages({ library(readr); library(dplyr); library(igraph); library(tidygraph); library(ggraph); library(ggplot2) })
dir.create("outputs", showWarnings = FALSE, recursive = TRUE)
nodos <- readr::read_csv("data/grafo_nodos.csv", show_col_types = FALSE, trim_ws = FALSE)
aristas <- readr::read_csv("data/grafo_aristas.csv", show_col_types = FALSE, trim_ws = FALSE)
if (anyDuplicated(nodos$id)) stop("Hay IDs de nodos duplicados.")
if (any(nodos$id != trimws(nodos$id))) stop("Hay espacios ocultos en IDs de nodos.")
if (any(aristas$from != trimws(aristas$from)) || any(aristas$to != trimws(aristas$to))) stop("Hay espacios ocultos en from/to.")
if (anyDuplicated(aristas[c("from", "to", "relacion")])) stop("Hay aristas duplicadas.")
huerfanos <- setdiff(unique(c(aristas$from, aristas$to)), nodos$id)
if (length(huerfanos)) stop("Extremos sin nodo correspondiente: ", paste(huerfanos, collapse = ", "))
if (!all(nodos$conjunto_bipartito %in% c("U", "V"))) stop("conjunto_bipartito debe contener U/V.")
red <- tidygraph::tbl_graph(nodes = nodos, edges = aristas, directed = TRUE)
pos <- data.frame(x = ave(nodos$capa, nodos$capa, FUN = seq_along), y = -nodos$capa)
fig <- ggraph(red, layout = "manual", x = pos$x, y = pos$y) +
  geom_edge_link(aes(linetype = nivel_evidencia), colour = "grey55", arrow = grid::arrow(length = grid::unit(2.2, "mm")), end_cap = circle(4, "mm"), linewidth = 0.55, alpha = 0.8) +
  geom_node_point(aes(color = tipo), size = 5) + geom_node_text(aes(label = etiqueta), repel = TRUE, size = 3, max.overlaps = Inf) +
  scale_linetype_discrete(name = "Nivel de evidencia") + labs(title = "Grafo sociotécnico y jurídico", color = "Tipo de nodo", caption = "Estructura heurística construida a partir de fuentes citadas; no son logs internos ni prueba de causalidad.") +
  theme_graph(base_size = 10) + theme(legend.position = "bottom")
ggsave("outputs/fig2_grafo_algoritmico_juridico.png", fig, width = 12, height = 9, dpi = 300)
