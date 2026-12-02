# practica_barras_pastel.R — Práctica guiada 4a-bis (R)
# Completa los pasos marcados con TODO. Ejecuta desde la raíz del repositorio:
#   Rscript scripts/practica_barras_pastel.R
#
# Requiere: ggplot2, dplyr, scales.
#
# Reglas del buen gráfico que debes aplicar:
#   - título que diga qué se muestra
#   - ejes con unidades ("Días registrados", "Ventas (USD)")
#   - escala desde cero en las barras
#   - barras ordenadas por magnitud y horizontales para etiquetas largas
#   - pastel solo con 2–4 categorías y mensaje de proporción
#   - gráficos guardados como archivo en figuras/

library(ggplot2)
library(dplyr)
library(scales)

AZUL <- "#205080"; ORO <- "#8a6d1f"
dir.create("figuras", showWarnings = FALSE)

ARCHIVOS_ESPERADOS <- c(
  "barras_dias_region",
  "barras_dias_sucursal",
  "barras_volumen_region",
  "barras_volumen_sucursal",
  "pastel_dias_region",
  "pastel_volumen_sucursal"
)

guardar <- function(p, nombre, width = 7, height = 4) {
  ggsave(file.path("figuras", paste0(nombre, ".png")),
         p, width = width, height = height, dpi = 150, bg = "white")
}


# ---------------------------------------------------------------------------
# TODO 1: carga data/ventas_diarias.csv en `ventas`
#         Pista: read.csv("data/ventas_diarias.csv")
# ---------------------------------------------------------------------------
ventas <- read.csv("data/ventas_diarias.csv")

# ---------------------------------------------------------------------------
# TODO 2: tablas de frecuencia (absoluta y relativa) por región y sucursal
#         Pista: count(region) |> mutate(prop = n / sum(n))
#         Verifica que las absolutas suman 280 y las relativas 1.0.
# ---------------------------------------------------------------------------
dias_region <- ventas |> count(region)
dias_suc <- ventas |> count(sucursal)

tabla_region <- dias_region |> mutate(prop = round(n / sum(n), 3))
tabla_suc    <- dias_suc    |> mutate(prop = round(n / sum(n), 3))

cat("-- Días por región --\n")
print(tabla_region)
cat("\n-- Días por sucursal --\n")
print(tabla_suc)
cat(sprintf("\nVerificación: días región = %d, días sucursal = %d, proporciones = %.1f / %.1f\n",
            sum(dias_region$n), sum(dias_suc$n),
            sum(tabla_region$prop), sum(tabla_suc$prop)))

# ---------------------------------------------------------------------------
# TODO 3: barras de días por región
#         - geom_col() con reorder(region, -n)
#         - labs(title, x = "Región", y = "Días registrados")
#         - escala desde cero: scale_y_continuous(limits = c(0, 200))
#         - guardar con guardar(p, "barras_dias_region")
# ---------------------------------------------------------------------------
p3 <- ggplot(dias_region, aes(x = reorder(region, -n), y = n)) +
  geom_col(fill = AZUL, color = "white") +
  labs(title = "Días registrados por región", x = "Región", y = "Días registrados") +
  scale_y_continuous(limits = c(0, 200)) +
  theme_minimal()
guardar(p3, "barras_dias_region")
# ---------------------------------------------------------------------------
# TODO 4: barras de días por sucursal
#         - horizontales: aes(x = n, y = reorder(sucursal, n)) + geom_col()
#         - x = "Días registrados", y = NULL
#         - scale_x_continuous(limits = c(0, 60))
#         - guardar "barras_dias_sucursal"
# ---------------------------------------------------------------------------
p4 <- ggplot(dias_suc, aes(y = reorder(sucursal, -n), x = n)) +
  geom_col(fill = AZUL, color = "white") +
  labs(title = "Días registrados por sucursal", x = "Días registrados", y = NULL) +
  scale_x_continuous(limits = c(0, 60)) +
  theme_minimal()
guardar(p4, "barras_dias_sucursal")
# ---------------------------------------------------------------------------
# TODO 5: volumen por región y por sucursal
#         Pista: group_by(region) |> summarise(ventas = sum(ventas))
#                group_by(sucursal) |> summarise(ventas = sum(ventas))
#         Calcula también la venta media por día (volumen / días).
# ---------------------------------------------------------------------------
vol_region <- ventas |>
  group_by(region) |>
  summarise(volumen = sum(ventas), .groups = "drop") |>
  left_join(dias_region, by = "region") |>
  rename(dias = n) |>
  mutate(venta_media_dia = round(volumen / dias, 2)) |>
  arrange(desc(volumen))

vol_suc <- ventas |>
  group_by(sucursal) |>
  summarise(volumen = sum(ventas), .groups = "drop") |>
  left_join(dias_suc, by = "sucursal") |>
  rename(dias = n) |>
  mutate(venta_media_dia = round(volumen / dias, 2),
         participacion   = round(volumen / sum(volumen), 3)) |>
  arrange(desc(volumen))

# ---------------------------------------------------------------------------
# TODO 6: barras de volumen
#         - por región: geom_col(), eje Y "Ventas (USD)",
#           escala desde cero y labels = label_comma().
#         - por sucursal: horizontales y ordenadas por magnitud,
#           eje X "Ventas (USD)".
#         - guardar "barras_volumen_region" y "barras_volumen_sucursal".
# ---------------------------------------------------------------------------
# Por region: verticales, desde cero, separador de miles
p6a <- ggplot(vol_region, aes(x = reorder(region, -volumen), y = volumen)) +
  geom_col(fill = AZUL, color = "white") +
  labs(title = "Volumen de ventas por región",
       x = "Región", y = "Ventas (USD)") +
  scale_y_continuous(limits = c(0, NA),
                     expand = expansion(mult = c(0, 0.1)),
                     labels = label_comma()) +
  theme_minimal()
guardar(p6a, "barras_volumen_region")

# Por sucursal: horizontales, ordenadas por magnitud
p6b <- ggplot(vol_suc, aes(x = volumen, y = reorder(sucursal, volumen))) +
  geom_col(fill = AZUL, color = "white") +
  labs(title = "Volumen de ventas por sucursal",
       x = "Ventas (USD)", y = NULL) +
  scale_x_continuous(limits = c(0, NA),
                     expand = expansion(mult = c(0, 0.1)),
                     labels = label_comma()) +
  theme_minimal()
guardar(p6b, "barras_volumen_sucursal")
# ---------------------------------------------------------------------------
# TODO 7: pastel de región (2 categorías)
#         - geom_col(width = 1) + coord_polar("y") + theme_void()
#         - etiquetas con percent(prop, accuracy = 0.1) y geom_text()
#         - guardar "pastel_dias_region"
#         - En el informe: ¿aporta algo frente a las barras?
# ---------------------------------------------------------------------------
dias_region_pie <- dias_region |> mutate(prop = n / sum(n))
p7 <- ggplot(dias_region_pie, aes(x = "", y = prop, fill = region)) +
  geom_col(width = 1, color = "white") +
  coord_polar("y", start = 0) +
  labs(title = "Proporción de días por región") +
  scale_fill_manual(values = c(Costa = AZUL, Sierra = ORO)) +
  theme_void() 
guardar(p7, "pastel_dias_region")
# ---------------------------------------------------------------------------
# TODO 8: pastel de sucursal (5 categorías)
#         - mismo esquema, con la participación por volumen
#         - guardar "pastel_volumen_sucursal"
#         - En el informe: ¿se distingue la porción mayor de la segunda?
# ---------------------------------------------------------------------------
orden_suc <- vol_suc$sucursal
colores_suc <- setNames(c(AZUL, ORO, "#5b8db8", "#a8472f", "#4d7c5a"),
                        orden_suc)

vol_suc_pie <- vol_suc |>
  mutate(prop = volumen / sum(volumen),
         sucursal = factor(sucursal, levels = rev(orden_suc)))

p8 <- ggplot(vol_suc_pie, aes(x = "", y = prop, fill = sucursal)) +
  geom_col(width = 1, color = "white") +
  geom_text(aes(label = percent(prop, accuracy = 0.1)),
            position = position_stack(vjust = 0.5),
            color = "white", fontface = "bold", size = 4.5) +
  coord_polar("y", start = 0) +
  labs(title = "Participación en el volumen de ventas por sucursal",
       fill = "Sucursal") +
  scale_fill_manual(values = colores_suc, breaks = orden_suc) +
  theme_void() +
  theme(plot.title = element_text(hjust = 0.5, face = "bold"))
guardar(p8, "pastel_volumen_sucursal", width = 6.5, height = 4.5)

# ---------------------------------------------------------------------------
# TODO 9: imprime las tablas de referencia y confirma los 6 gráficos
#         Pista: print(...) y cat("Listo: revisa los gráficos en figuras/\n")
# ---------------------------------------------------------------------------
cat("\n TABLAS DE REFERENCIA\n")
cat("\n-- Región: días, volumen y venta media por día --\n")
print(vol_region)
cat("\n-- Sucursal: días, volumen, venta media por día y participación --\n")
print(vol_suc)

cat("\n GRÁFICOS GENERADOS\n")
faltantes <- character(0)
for (nombre in ARCHIVOS_ESPERADOS) {
  ruta <- file.path("figuras", paste0(nombre, ".png"))
  existe <- file.exists(ruta)
  cat(sprintf("  [%s] %s\n", if (existe) "OK" else "FALTA", ruta))
  if (!existe) faltantes <- c(faltantes, nombre)
}

if (length(faltantes) > 0) {
  cat("\nFaltan los siguientes archivos:", paste(faltantes, collapse = ", "), "\n")
} else {
  cat("\nListo: los 6 gráficos están en figuras/\n")
}
