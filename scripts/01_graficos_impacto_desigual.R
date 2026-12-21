suppressPackageStartupMessages({
  library(readr); library(dplyr); library(tidyr); library(ggplot2); library(scales); library(cowplot)
})
dir.create("outputs", showWarnings = FALSE, recursive = TRUE)
impacto <- readr::read_csv("data/impacto_desigual_plataformas.csv", show_col_types = FALSE)
required <- c("pais", "plataforma", "sector", "fuente", "anio_referencia", "tipo_fuente", "puntaje_fairwork_10", "ingresos_bajo_minimo_pct", "costos_op_pct_bruto", "cobertura_arl_pct", "pobreza_monetaria_pct", "alcance_proxy")
missing_cols <- setdiff(required, names(impacto))
if (length(missing_cols)) stop("Faltan columnas requeridas: ", paste(missing_cols, collapse = ", "))
# Se excluyen NA de la figura; los ceros observados permanecen como puntaje 0.
puntajes <- impacto %>% filter(!is.na(puntaje_fairwork_10)) %>% mutate(etiqueta = reorder(paste(plataforma, pais, sep = " / "), puntaje_fairwork_10))
if (!nrow(puntajes)) stop("No hay puntajes Fairwork observados.")
p1 <- ggplot(puntajes, aes(puntaje_fairwork_10, etiqueta, fill = pais)) + geom_col(show.legend = FALSE) +
  geom_text(aes(x = pmax(puntaje_fairwork_10, 0.15), label = puntaje_fairwork_10), hjust = -0.15, size = 3.5) +
  scale_x_continuous(limits = c(0, 10.8), breaks = 0:10) +
  labs(title = "Puntajes Fairwork observados", x = "Puntaje (0 a 10)", y = NULL, caption = "Solo filas con puntaje observado; los faltantes no se imputan.") + theme_minimal(base_size = 11)
indicadores <- c("ingresos_bajo_minimo_pct", "costos_op_pct_bruto", "cobertura_arl_pct", "pobreza_monetaria_pct")
disponibles <- indicadores[vapply(impacto[indicadores], function(x) any(!is.na(x)), logical(1))]
if (length(disponibles)) {
  proxy <- impacto %>% filter(if_any(all_of(disponibles), ~ !is.na(.x))) %>% select(pais, plataforma, tipo_fuente, all_of(disponibles)) %>%
    pivot_longer(all_of(disponibles), names_to = "indicador", values_to = "porcentaje") %>% filter(!is.na(porcentaje)) %>%
    mutate(indicador = recode(indicador, ingresos_bajo_minimo_pct = "Ingresos bajo el mínimo", costos_op_pct_bruto = "Costos operativos", cobertura_arl_pct = "Cobertura ARL", pobreza_monetaria_pct = "Pobreza monetaria"), etiqueta = paste(plataforma, pais, sep = " / "))
  p2 <- ggplot(proxy, aes(porcentaje, etiqueta, color = indicador)) + geom_point(size = 3) +
    geom_text(aes(label = porcentaje), nudge_y = 0.22, size = 3, show.legend = FALSE) +
    facet_wrap(~ indicador, scales = "free", ncol = 2) +
    labs(title = "Indicadores porcentuales disponibles", x = NULL, y = NULL, caption = "Valores reportados (%); fuentes y alcances difieren y no forman una medida armonizada.") + theme_minimal(base_size = 9) +
    theme(legend.position = "none", strip.text = element_text(size = 9), axis.text.x = element_blank(), axis.ticks.x = element_blank(), panel.grid.minor = element_blank())
  figura <- cowplot::plot_grid(p1, p2, ncol = 1, rel_heights = c(0.9, 1.1))
} else figura <- p1
ggsave("outputs/fig1_brechas_impacto_desigual.png", figura, width = 11, height = if (length(disponibles)) 8 else 5, dpi = 300)
