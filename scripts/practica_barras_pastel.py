# practica_barras_pastel.py — Práctica guiada 4a-bis (Python)
# Completa los pasos marcados con TODO. Ejecuta desde la raíz del repositorio:
#   python scripts/practica_barras_pastel.py
#
# Requiere: pandas, matplotlib.
#
# Reglas del buen gráfico que debes aplicar:
#   - título que diga qué se muestra
#   - ejes con unidades ("Días registrados", "Ventas (USD)")
#   - escala desde cero en las barras
#   - barras ordenadas por magnitud y horizontales para etiquetas largas
#   - pastel solo con 2–4 categorías y mensaje de proporción
#   - gráficos guardados como archivo en figuras/

from pathlib import Path

import matplotlib

matplotlib.use("Agg")  # permite ejecutar sin pantalla

import matplotlib.pyplot as plt
import pandas as pd
from matplotlib.ticker import FuncFormatter

AZUL, ORO = "#205080", "#8a6d1f"
SALIDA = Path("figuras")
SALIDA.mkdir(exist_ok=True)


def guardar(fig, nombre):
    """Guarda la figura como PNG y libera la memoria."""
    fig.tight_layout()
    fig.savefig(SALIDA / f"{nombre}.png", dpi=150, bbox_inches="tight", facecolor="white")
    plt.close(fig)


def main():
    # ------------------------------------------------------------------
    # TODO 1: carga data/ventas_diarias.csv en `ventas`
    #         Pista: pd.read_csv("data/ventas_diarias.csv")
    # ------------------------------------------------------------------
    ventas = pd.read_csv("data/ventas_diarias.csv")
    # ------------------------------------------------------------------
    # TODO 2: tablas de frecuencia (absoluta y relativa) por región y sucursal
    #         Pista: value_counts() y value_counts(normalize=True)
    #         Verifica que las absolutas suman 280 y las relativas 1.0.
    # ------------------------------------------------------------------
    dias_region = ventas["region"].value_counts()
    dias_suc = ventas["sucursal"].value_counts()
    pd.DataFrame({
        "dias": dias_region,
        "proporcion": dias_region / dias_region.sum().round(3)
    })
    print("--Dias por sucursal--")
    print(dias_suc)    
    print("--Dias por region--")
    print(dias_region)

    # ------------------------------------------------------------------
    # TODO 3: barras de días por región
    #         - `plot(kind="bar")`
    #         - título, xlabel "Región", ylabel "Días registrados"
    #         - escala desde cero (set_ylim(0, 200))
    #         - guardar con guardar(fig, "barras_dias_region")
    # ------------------------------------------------------------------
    fig, ax = plt.subplots(figsize=(6,3.8))
    dias_region.plot(kind="bar", color=AZUL, edgecolor="white", ax=ax)
    ax.set_title("Dias de venta por región")
    ax.set_xlabel("Región")
    ax.set_ylabel("Dias registrados")
    ax.set_ylim(0, 200)
    ax.tick_params(axis="x", rotation=0)
    guardar(fig, "barras_dias_region")

    # ------------------------------------------------------------------
    # TODO 4: barras de días por sucursal
    #         - horizontales: `plot(kind="barh")`
    #         - xlabel "Días registrados", xlim 0–60
    #         - guardar con guardar(fig, "barras_dias_sucursal")
    # ------------------------------------------------------------------
    fig, ax = plt.subplots(figsize=(6,3.8))
    dias_suc.plot(kind="barh", color=AZUL, edgecolor="white", ax=ax)
    ax.set_title("Dias de venta por sucursal")
    ax.set_xlabel("Dias registrados")
    ax.set_ylabel("")
    ax.set_xlim(0, 60)
    guardar(fig, "barras_dias_sucursal")

    # ------------------------------------------------------------------
    # TODO 5: volumen por región y por sucursal
    #         Pista: ventas.groupby("region")["ventas"].sum()
    #                ventas.groupby("sucursal")["ventas"].sum()
    #         Calcula también la venta media por día (volumen / días).
    # ------------------------------------------------------------------
    vol_region = ventas.groupby("region")["ventas"].sum().sort_values(
        ascending=False)
    vol_suc = ventas.groupby("sucursal")["ventas"].sum().sort_values(
        ascending=False)

    media_region = (vol_region / dias_region).round(2)
    media_suc = (vol_suc / dias_suc).round(2)

    tabla_vol_region = pd.DataFrame({
        "dias": dias_region,
        "volumen_usd": vol_region,
        "venta_media_dia": media_region,
    }).sort_values("volumen_usd", ascending=False)

    tabla_vol_suc = pd.DataFrame({
        "dias": dias_suc,
        "volumen_usd": vol_suc,
        "venta_media_dia": media_suc,
        "participacion": (vol_suc / vol_suc.sum()).round(3),
    }).sort_values("volumen_usd", ascending=False)

    # ------------------------------------------------------------------
    # TODO 6: barras de volumen
    #         - por región: barras verticales, eje Y "Ventas (USD)",
    #           escala desde cero y separador de miles.
    #         - por sucursal: barras horizontales y ordenadas por magnitud,
    #           eje X "Ventas (USD)".
    #         - guardar "barras_volumen_region" y "barras_volumen_sucursal".
    # ------------------------------------------------------------------

    def miles(x, _pos):
        """Formatea un número con separador de miles"""
        return f"{x:,.0f}" 
    # Por region: barras verticales, desde cero, separador de miles
    fig, ax = plt.subplots(figsize=(6, 3.8))
    vol_region.plot(kind="bar", color=AZUL, edgecolor="white", ax=ax)
    ax.set_title("Volumen de ventas por región")
    ax.set_xlabel("Región")
    ax.set_ylabel("Ventas (USD)")
    ax.set_ylim(0, vol_region.max() * 1.15)  # empieza en cero, con margen
    ax.yaxis.set_major_formatter(FuncFormatter(miles))
    ax.tick_params(axis="x", rotation=0)
    guardar(fig, "barras_volumen_region")

    # Por sucursal: horizontales, ordenadas por magnitud
    fig, ax = plt.subplots(figsize=(6, 3.8))
    vol_suc.sort_values(ascending=True).plot(
        kind="barh", color=AZUL, edgecolor="white", ax=ax)
    ax.set_title("Volumen de ventas por sucursal")
    ax.set_xlabel("Ventas (USD)")
    ax.set_ylabel("")
    ax.set_xlim(0, vol_suc.max() * 1.15)
    ax.xaxis.set_major_formatter(FuncFormatter(miles))
    guardar(fig, "barras_volumen_sucursal")

    # ------------------------------------------------------------------
    # TODO 7: pastel de región (2 categorías)
    #         - `plot(kind="pie", autopct="%.1f%%", startangle=90)`
    #         - sin ylabel; título "Proporción de días por región"
    #         - guardar "pastel_dias_region"
    #         - En el informe: ¿aporta algo frente a las barras?
    # ------------------------------------------------------------------
    fig, ax = plt.subplots(figsize=(5, 4))
    dias_region.plot(kind="pie", autopct="%.1f%%", startangle=90, 
                     counterclock=False, colors=[AZUL, ORO], ax=ax)
    ax.set_title("Proporción de días por región")
    ax.set_ylabel("")
    guardar(fig, "pastel_dias_region")
    # ------------------------------------------------------------------
    # TODO 8: pastel de sucursal (5 categorías)
    #         - mismo esquema, con la participación por volumen
    #         - guardar "pastel_volumen_sucursal"
    #         - En el informe: ¿se distingue la porción mayor de la segunda?
    # ------------------------------------------------------------------
    colores = [AZUL, ORO, "#5b8db8", "#c9a94d", "#9aa5b1"]
    fig, ax = plt.subplots(figsize=(6, 4.5))
    vol_suc.plot(kind="pie", autopct="%.1f%%", startangle=90,
                 counterclock=False, colors=colores[:len(vol_suc)],
                 wedgeprops={"edgecolor": "white"}, ax=ax)
    ax.set_title("Participación en el volumen de ventas por sucursal")
    ax.set_ylabel("")
    guardar(fig, "pastel_volumen_sucursal")

    # ------------------------------------------------------------------
    # TODO 9: imprime las tablas de referencia y confirma los 6 gráficos
    #         Pista: print(pd.DataFrame({...})) y un print final.
    # ------------------------------------------------------------------
    print("\nTABLAS DE REFERENCIA")
    print("\n --Región: días, volumen y venta media por día--")
    print(tabla_vol_region)
    print("\n --Sucursal: días, volumen, venta media por día y participación--")
    print(tabla_vol_suc)

    ARCHIVOS_ESPERADOS = [
    "barras_dias_region",
    "barras_dias_sucursal",
    "barras_volumen_region",
    "barras_volumen_sucursal",
    "pastel_dias_region",
    "pastel_volumen_sucursal",
]

    print("\n GRÁFICOS GENERADOS")
    faltantes = []
    for nombre in ARCHIVOS_ESPERADOS:
        ruta = SALIDA / f"{nombre}.png"
        existe = ruta.exists()
        print(f"  [{'OK' if existe else 'FALTA'}] {ruta}")
        if not existe:
            faltantes.append(nombre)

    if faltantes:
        print(f"\nFaltan los siguientes archivos: {', '.join(faltantes)}")
    else:
        print(f"\nTodos los archivos generados correctamente en {SALIDA}/")

if __name__ == "__main__":
    main()
