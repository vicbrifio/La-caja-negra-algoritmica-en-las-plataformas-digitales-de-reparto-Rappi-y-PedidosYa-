# La caja negra algorítmica en las plataformas digitales de reparto (Rappi y PedidosYa)

Repositorio reproducible del trabajo grupal del seminario **Ciencia de Datos aplicada a las Ciencias Sociales y a las Políticas Públicas** (FLACSO Argentina — CEIA, 2026; Docente: Dr. Felipe Ruiz Bruzzone).

## Alcance y separación rigurosa de fuentes
- **Dato reportado / secundario:** puntuaciones y evidencia de *Fairwork Argentina y Colombia (2025)* e indicadores reportados por *DISORLAB (2026)* a partir de la GEIH 2025–2026 (DANE).
- **Estructura relacional construida por el equipo:** `data/grafo_nodos.csv` y `data/grafo_aristas.csv` modelan relaciones de auditoría y marcos jurídico-regulatorios; **no** constituyen *logs* internos ni prueba causal.
- **Simulación (si aplica):** cualquier escenario ilustrativo de reglas algorítmicas debe ir en un archivo separado (`data/simulacion_reglas_algoritmicas.csv`) y nunca mezclarse con datos empíricos.

## Estructura del repositorio
```text
proyecto-csc-plataformas/
├── README.md
├── data/
│   ├── impacto_desigual_plataformas.csv
│   ├── grafo_nodos.csv
│   └── grafo_aristas.csv
├── scripts/
│   ├── 01_graficos_impacto_desigual.R
│   └── 02_grafo_sociotecnico.R
├── outputs/
│   ├── fig1_brechas_impacto_desigual.png
│   └── fig2_grafo_algoritmico_juridico.png
└── informe/
    └── informe_flacso_7pag.pdf
