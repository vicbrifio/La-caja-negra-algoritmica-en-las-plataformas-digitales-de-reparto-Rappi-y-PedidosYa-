suppressPackageStartupMessages({
  library(readr)
  library(dplyr)
  library(tidyr)
  library(ggplot2)
  library(cowplot)
})

dir.create("outputs", showWarnings = FALSE, recursive = TRUE)
impacto <- readr::read_csv("data/impacto_desigual_plataformas.csv", show_col_types = FALSE)
required <- c("pais", "plataforma", "fuente", "panel_grafico", "comparabilidad_pais",
              "puntaje_fairwork_10", "ingresos_bajo_minimo_pct", "costos_op_pct_bruto",
              "cobertura_arl_pct", "pobreza_monetaria_pct", "alcance_proxy")
missing_cols <- setdiff(required, names(impacto))
if (length(missing_cols)) stop("Faltan columnas requeridas: ", paste(missing_cols, collapse = ", "))

# Panel A: solo puntajes de Fairwork observados. Rappi es el único cruce directo.
panel_a <- impacto %>%
  filter(panel_grafico == "panel_a_fairwork_2025", !is.na(puntaje_fairwork_10)) %>%
  mutate(etiqueta = reorder(paste(plataforma, pais, sep = " / "), puntaje_fairwork_10),
         comparacion = if_else(comparabilidad_pais == "coincidencia_directa_co_ar",
                               "Rappi: cruce directo", "Otras plataformas"))
if (!nrow(panel_a)) stop("No hay puntajes Fairwork observados en el panel A.")
p1 <- ggplot(panel_a, aes(puntaje_fairwork_10, etiqueta, fill = comparacion)) +
  geom_col() +
  geom_text(aes(x = pmax(puntaje_fairwork_10, 0.15), label = puntaje_fairwork_10),
            hjust = -0.15, size = 3.4) +
  scale_fill_manual(values = c("Otras plataformas" = "#B8C2CC", "Rappi: cruce directo" = "#007C91")) +
  scale_x_continuous(limits = c(0, 10.8), breaks = 0:10) +
  labs(title = "Panel A · Puntajes Fairwork 2025", x = "Puntaje (0 a 10)", y = NULL,
       fill = NULL,
       caption = "Rappi es la única plataforma presente en las tablas Fairwork de ambos países.") +
  theme_minimal(base_size = 11) + theme(legend.position = "top")

# Panel B: porcentajes del anclaje GEIH/DISORLAB. NA se excluyen, nunca se reemplazan por cero.
indicadores <- c("ingresos_bajo_minimo_pct", "costos_op_pct_bruto", "cobertura_arl_pct", "pobreza_monetaria_pct")
panel_b <- impacto %>%
  filter(panel_grafico == "panel_b_anclaje_geih_col") %>%
  select(pais, plataforma, fuente, alcance_proxy, panel_grafico, all_of(indicadores)) %>%
  pivot_longer(all_of(indicadores), names_to = "indicador", values_to = "porcentaje") %>%
  filter(!is.na(porcentaje)) %>%
  mutate(indicador = recode(indicador,
    ingresos_bajo_minimo_pct = "Ingresos bajo mínimo",
    costos_op_pct_bruto = "Costos operativos / bruto",
    cobertura_arl_pct = "Cobertura ARL",
    pobreza_monetaria_pct = "Pobreza monetaria"),
    etiqueta = paste(plataforma, pais, sep = " / "))

if (nrow(panel_b)) {
  p2 <- ggplot(panel_b, aes(porcentaje, etiqueta)) +
    geom_point(size = 3.4, color = "#D97706") +
    geom_text(aes(label = porcentaje), nudge_y = 0.22, size = 3.2, color = "#8A4B08") +
    facet_wrap(~ indicador, ncol = 2) +
    scale_x_continuous(limits = c(0, 100), breaks = c(0, 25, 50, 75, 100)) +
    labs(title = "Panel B · Anclaje GEIH / DISORLAB (Colombia)",
         x = "Porcentaje reportado", y = NULL,
         caption = "Proxy ocupacional sin módulo de apps; no equivale a una medición de trabajadores de plataformas.") +
    theme_minimal(base_size = 10) +
    theme(strip.text = element_text(size = 9), panel.grid.minor = element_blank())
  figura <- cowplot::plot_grid(p1, p2, ncol = 1, rel_heights = c(1.05, 0.95))
} else {
  figura <- p1
  warning("No hay porcentajes observados en el panel B; se exporta solo el panel Fairwork.")
}

ggsave("outputs/fig1_brechas_impacto_desigual.png", figura, width = 11, height = 9, dpi = 300)
