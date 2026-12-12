# Informe — Barras y pastel: reporte para gerencia (Práctica 4a-bis)

**Para:** Gerencia de RetailAndina S.A. · **De:** Equipo de Business Intelligence (David Amanta) · **Fecha:** 08/12/2026

**Repositorio**: https://github.com/DavidAmanta/IDSD422-lab4a-bis-barras-pastel.git

## Resumen ejecutivo

Se compararon dos formas de medir el desempeño por región y por sucursal: los días registrados (280 en total) y el volumen de ventas (USD 514,576). La Sierra concentra el 60 % de los días y el 51.8 % de las ventas, pero la Costa vende más por día (USD 2,212 frente a USD 1,588). Todas las sucursales tienen los mismos 56 días, así que las diferencias entre ellas salen solo del volumen: Guayaquil Centro lidera (USD 2,338 por día) y Cuenca queda última (USD 1,294 por día).

## 1. Tablas de frecuencia

### Por región

| Región | Frecuencia absoluta | Frecuencia relativa |
|---|---:|---:|
| Sierra|168 | 0.6|
| Costa| 112| 0.4|
| **Total** |280 |1 |

### Por sucursal

| Sucursal | Frecuencia absoluta | Frecuencia relativa |
|---|---:|---:|
|Cuenca | 56| 0.2|
| Guayaquil Centro| 56| 0.2|
| Guayaquil Norte| 56| 0.2|
| Quito Norte| 56| 0.2|
| Quito Sur|56 | 0.2|
| **Total** | 280|1 |

La frecuencia de días mide cuántos días con ventas registradas tiene cada región o sucursal; es decir, cuánta actividad observada hay. No mide cuánto se vendió ni qué tan bien le fue.

## 2. Barras de días
![](barras_dias_region.png)
La Sierra tiene 168 días y la Costa 112, es decir, la Sierra tiene 1.5 veces los días de la Costa. La escala empieza en cero (0–200), por lo que la altura de cada barra es proporcional al dato. El título dice qué se muestra y los ejes indican "Región" y "Días registrados".

![](barras_dias_sucursal.png)
Las cinco barras tienen la misma longitud: 56 días cada una, el 20 % del total. El gráfico muestra que el registro está balanceado entre sucursales y que, por tanto, los días no sirven para compararlas. Se aplicaron las mismas reglas: título descriptivo, eje X con unidad ("Días registrados"), escala desde cero (0–60) y barras horizontales para que los nombres largos se lean sin rotar.

## 3. Días vs. volumen

Completa la tabla:

| Región | Días | % días | Ventas (USD) | % volumen | Venta media por día |
|---|---:|---:|---:|---:|---:|
| Sierra | 168| 60| 266.792| 51.8| 1.588|
| Costa | 112| 40| 247.784| 48.2| 2.212|
| **Total** | 280| 100| 514.576| 100| 1.838|

La Sierra tiene más días y también más ventas totales, pero la Costa vende más por día: USD 2,212 contra USD 1,588, un 39 % más. Las respuestas no coinciden porque la Sierra tiene 50 % más días que la Costa y solo 7.7 % más ventas, así que cada día de la Sierra rinde menos. Base: "más días" se mide en días registrados; "vende más" se mide en dólares, total o por día.

## 4. Barras de volumen

![](barras_volumen_region.png)
La Sierra vende USD 266,792 y la Costa USD 247,784, una diferencia de USD 19,008. Como el eje empieza en cero y muestra miles con separador, la diferencia se ve tal como es: pequeña. El eje Y indica la unidad, "Ventas (USD)".

![](barras_volumen_sucursal.png)
Guayaquil Centro vende USD 130,917, seguida por Guayaquil Norte (USD 116,867), Quito Norte (USD 108,537), Quito Sur (USD 85,784) y Cuenca (USD 72,471). La mayor vende 1.8 veces la menor. Las sucursales están ordenadas de mayor a menor para que el ranking se lea de inmediato, sin comparar alturas de barras dispersas. Son horizontales porque los nombres ("Guayaquil Centro") son largos y así se leen sin rotarlos.

## 5. Pasteles

- **Pastel por región:** 
![](pastel_dias_region.png)
Con solo dos categorías se aprecia que la Sierra ocupa algo más de la mitad del círculo, pero sin etiquetas no se leen los valores exactos; las barras muestran los días 168 y 112 con más claridad

- **Pastel por sucursal:** 
![](pastel_volumen_sucursal.png)
Las participaciones en el volumen son 25.4 %, 22.7 %, 21.1 %, 16.7 % y 14.1 %. Con cinco porciones y valores tan parecidos, el ojo no distingue la porción mayor de la segunda: la diferencia es de solo 2.7 puntos porcentuales. Para comparar sucursales usaría las barras horizontales ordenadas por ventas, donde esa diferencia sí se aprecia.

## 6. Interpretación para gerencia

La Costa vende más por día con un USD 2,212 frente a USD 1,588 de la Sierra. No coincide con la región que más días tiene porque la Sierra suma más días al tener tres sucursales en lugar de dos, y esos días extra no se traducen en un volumen proporcional: más días no implica mejor desempeño. Gerencia debería comparar sucursales por venta media por día, no por días ni por volumen total. Se recomienda investigar qué hace distinto a Guayaquil Centro y revisar por qué Cuenca y Quito Sur quedan por debajo del promedio general de USD 1,838.
