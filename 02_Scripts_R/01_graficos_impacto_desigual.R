suppressPackageStartupMessages({
  library(readr)
  library(dplyr)
  library(tidyr)
  library(ggplot2)
  library(cowplot)
})

dir.create("outputs", showWarnings = FALSE, recursive = TRUE)
impacto <- readr::read_csv("03_Tablas_Procesadas/brechas_fairwork_disorlab.csv", show_col_types = FALSE)
required <- c("pais", "plataforma", "fuente", "panel_grafico", "comparabilidad_pais",
              "puntaje_fairwork_10", "ingresos_bajo_minimo_pct", "costos_op_pct_bruto",
              "cobertura_arl_pct", "pobreza_monetaria_pct", "alcance_proxy")
missing_cols <- setdiff(required, names(impacto))
if (length(missing_cols)) stop("Faltan columnas requeridas: ", paste(missing_cols, collapse = ", "))

# Panel A: puntajes Fairwork observados, agrupados por país. Rappi es el único cruce directo.
panel_a <- impacto %>%
  filter(panel_grafico == "panel_a_fairwork_2025", !is.na(puntaje_fairwork_10)) %>%
  arrange(factor(pais, levels = c("Argentina", "Colombia")), desc(puntaje_fairwork_10)) %>%
  mutate(etiqueta = paste(pais, plataforma, sep = " / "),
         comparacion = if_else(plataforma == "Rappi" & comparabilidad_pais == "coincidencia_directa_co_ar",
                               "Rappi (único cruce directo)", "Otras plataformas"))
panel_a$etiqueta <- factor(panel_a$etiqueta, levels = rev(unique(panel_a$etiqueta)))
if (!nrow(panel_a)) stop("No hay puntajes Fairwork observados en el panel A.")
p1 <- ggplot(panel_a, aes(puntaje_fairwork_10, etiqueta, fill = comparacion)) +
  geom_col() +
  geom_point(data = filter(panel_a, comparacion == "Rappi (único cruce directo)"),
             aes(x = puntaje_fairwork_10, y = etiqueta), inherit.aes = FALSE,
             color = "#007C91", size = 3.2) +
  geom_point(data = filter(panel_a, comparacion == "Rappi (único cruce directo)"),
             aes(x = puntaje_fairwork_10, y = etiqueta,
                 shape = "Círculo hueco = cruce Rappi AR/CO"), inherit.aes = FALSE,
             fill = "white", color = "#005A6A", stroke = 0.8, size = 4.5) +
  geom_text(data = filter(panel_a, comparacion == "Rappi (único cruce directo)", puntaje_fairwork_10 == 0),
            aes(x = puntaje_fairwork_10, label = puntaje_fairwork_10),
            hjust = 0.5, size = 3.1) +
  geom_text(data = filter(panel_a, comparacion == "Rappi (único cruce directo)", puntaje_fairwork_10 > 0),
            aes(x = puntaje_fairwork_10 + 0.25, label = puntaje_fairwork_10),
            hjust = 0, size = 3.1) +
  geom_text(data = filter(panel_a, comparacion == "Otras plataformas", puntaje_fairwork_10 > 0),
            aes(x = puntaje_fairwork_10 + 0.25, label = puntaje_fairwork_10),
            hjust = 0, size = 3.1) +
  geom_text(data = filter(panel_a, comparacion == "Otras plataformas", puntaje_fairwork_10 == 0),
            aes(x = puntaje_fairwork_10, label = puntaje_fairwork_10),
            hjust = 0.5,
            size = 3.1) +
  scale_fill_manual(values = c("Otras plataformas" = "#B8C2CC", "Rappi (único cruce directo)" = "#007C91"),
                    labels = c("Otras plataformas", "Rappi")) +
  scale_shape_manual(name = NULL, values = c("Círculo hueco = cruce Rappi AR/CO" = 21)) +
  guides(fill = guide_legend(order = 1), shape = guide_legend(order = 2)) +
  scale_x_continuous(limits = c(0, 10.8), breaks = 0:10) +
  labs(title = "Fairwork 2025", subtitle = " ", x = "Puntaje (0 a 10)", y = NULL, fill = NULL) +
  theme_minimal(base_size = 10) +
  theme(legend.position = "top",
        plot.margin = margin(t = 14, r = 8, b = 6, l = 8),
        axis.text.y = element_text(color = ifelse(
          levels(panel_a$etiqueta) %in% c("Argentina / Rappi", "Colombia / Rappi"),
          "#007C91", "#4D5966")))

# Panel B: porcentajes del anclaje GEIH/DISORLAB. NA se excluyen, nunca se reemplazan por cero.
indicadores <- c("ingresos_bajo_minimo_pct", "costos_op_pct_bruto", "cobertura_arl_pct", "pobreza_monetaria_pct")
panel_b <- impacto %>%
  filter(panel_grafico == "panel_b_anclaje_geih_col") %>%
  select(pais, plataforma, fuente, alcance_proxy, panel_grafico, all_of(indicadores)) %>%
  pivot_longer(all_of(indicadores), names_to = "indicador", values_to = "porcentaje") %>%
  filter(!is.na(porcentaje)) %>%
  mutate(indicador = recode(indicador,
    ingresos_bajo_minimo_pct = "Ingresos bajo mínimo",
    costos_op_pct_bruto = "Costos operativos centrales",
    cobertura_arl_pct = "Cobertura ARL",
    pobreza_monetaria_pct = "Pobreza monetaria"),
    indicador = factor(indicador, levels = rev(c("Ingresos bajo mínimo", "Costos operativos centrales", "Pobreza monetaria", "Cobertura ARL"))))

if (nrow(panel_b)) {
  p2 <- ggplot(panel_b, aes(porcentaje, indicador)) +
    geom_segment(aes(x = 0, xend = porcentaje, y = indicador, yend = indicador),
                 linewidth = 1.1, color = "#D97706") +
    geom_point(size = 3.4, color = "#D97706") +
    geom_text(aes(x = porcentaje + 4.5, label = paste0(porcentaje, "%")), hjust = 0, size = 3.2, color = "#8A4B08") +
    scale_x_continuous(limits = c(0, 100), breaks = c(0, 25, 50, 75, 100)) +
    labs(title = "DISORLAB / GEIH · Colombia · 2025–2026",
         x = "Porcentaje reportado", y = NULL) +
    theme_minimal(base_size = 10) +
    theme(panel.grid.minor = element_blank(),
          plot.margin = margin(t = 14, r = 8, b = 6, l = 8))
  paneles <- cowplot::plot_grid(p1, p2, nrow = 1, rel_widths = c(1.15, 1))
  nota <- paste(
    "Nota. Fairwork: 0 indica que no se acreditó evidencia suficiente para asignar puntos; no prueba incumplimiento.",
    "El 30% de costos de Rappi Argentina (AMBA) es un dato separado. Los indicadores GEIH corresponden a universos distintos.",
    sep = "\n"
  )
  figura <- cowplot::ggdraw() +
    cowplot::draw_plot(paneles, x = 0, y = 0.15, width = 1, height = 0.82) +
    cowplot::draw_grob(grid::rectGrob(gp = grid::gpar(fill = "#F1F5F7", col = NA)),
                       x = 0.015, y = 0.015, width = 0.97, height = 0.12) +
    cowplot::draw_label(nota, x = 0.03, y = 0.075, hjust = 0, vjust = 0.5,
                        size = 9, lineheight = 1.15, color = "#344550") +
    theme(plot.background = element_rect(fill = "white", color = NA))
} else {
  figura <- p1
  warning("No hay porcentajes observados en el panel B; se exporta solo el panel Fairwork.")
}

ggsave("outputs/fig1_brechas_impacto_desigual.png", figura, width = 12, height = 6.2, dpi = 300, bg = "white")
