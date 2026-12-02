# Revisión de la rama `propuesta/flujo-rstudio-tema-iv`

- **Rama revisada:** `origin/propuesta/flujo-rstudio-tema-iv` (commit `dd9332d`)
- **Base comparada:** `origin/main` (commit `b64b104`)
- **Archivo modificado:** `analisis_regresion.R` (`+148 / -195` líneas)
- **Veredicto:** **No fusionar tal cual a `main`.** Tiene aportes útiles para la exposición interactiva en RStudio, pero elimina cálculos y archivos que hoy respaldan el PowerPoint y `docs/AUDITORIA.md`. Conviene integrar solo las mejoras puntuales sobre `main`.

---

## Lo que suma la propuesta

1. **Flujo más claro para mostrar en vivo en RStudio:** organiza el script en 7 secciones con una estructura cercana a lo visto en clases (Tema IV), enviando los gráficos directo al panel *Plots*.
2. **Gráficos `gclus::cpairs`:** muestran de forma muy visual la colinealidad entre las variables brutas (`0.936` entre dormitorios y habitaciones totales) frente a los predictores elegidos (máximo `0.303`).
3. **Progresión gradual de modelos:** agrega `modelo2` (`Ingreso_Mediano + Zona`) y `gam1` (`s(Ingreso_Mediano) + Zona`), lo que permite seguir paso a paso la ganancia en `anova()` y `AIC()`. También incorpora el gráfico de densidad de residuos del LM completo.
4. **Cifras principales intactas:** mantiene `set.seed(1121)`, el filtrado, la partición 80/20 y las fórmulas centrales. Los resultados en prueba no cambian (`LM completo`: RMSE `68.27`; `GAM`: RMSE `66.31`, R² `0.564`).

---

## Qué impide hacer merge tal cual

### 1. Se pierden resultados ya usados en el PowerPoint y la auditoría
Al simplificar el script, se eliminaron bloques que hoy sostienen `docs/ANALISIS.md`, `docs/AUDITORIA.md` y las láminas de respaldo:
- **Desglose de RMSE del GAM por zona** (respalda la lámina 10 / tarea `T3.4`).
- **`k.check()`** para verificar si la dimensión de las bases (`k`) del GAM es suficiente.
- **Tabla de los 3 bloques más influyentes** (distancia de Cook y apalancamiento).
- **Efectos parciales del GAM por percentiles (P10–P90)** que justifican la lectura numérica de las curvas.
- **Exportación en `resultados/`:** el script deja de guardar `metricas.csv`, `metricas_gam_por_zona.csv` y los 3 PNG. Esto contradice `README.md` y, al ejecutar con `Rscript analisis_regresion.R`, termina generando un `Rplots.pdf` en la raíz del repositorio.

### 2. Observaciones técnicas y estadísticas
- **`library(car)` no se utiliza:** se carga al inicio sin llamar ninguna función del paquete. Además, ni `car` ni `gclus` figuran en el comando `install.packages(...)` del `README.md`, lo que puede hacer fallar la ejecución en otro equipo.
- **`dwtest(modelo3)` en datos transversales:** Durbin–Watson evalúa autocorrelación según el orden de las filas, pero aquí los bloques están en orden aleatorio. En `main` se había omitido a propósito para no abrir un punto débil en la ronda de preguntas (30 % de la nota).
- **`anova(modelo3, gam2, test = "F")` mezcla `lm` y `gam`:** como `modelo3` (`lm`) va primero, R ejecuta `stats::anova.lm` en vez de `mgcv::anova.gam`. Aunque el p-valor sigue siendo `< 2.2e-16`, los grados de libertad y el estadístico `F` no coinciden (`Df = 23.40, F = 23.04` frente a `Df = 30.14, F = 17.89` al comparar ambos con `gam()`).
- **Escala del `R2_Adj` en la tabla final:** al quitar la columna `Escala_R2_Ajustado`, `LM log1p` aparece con `0.604` al lado del `0.584` del GAM como si fueran comparables, cuando el primero está en escala logarítmica y en prueba rinde peor (`RMSE = 74.03`, `R² = 0.457`).
- **Inconsistencia en la sección `log1p`:** `cpairs(datos_log)` transforma las 4 variables (`log-log`), pero `modelo_log` solo transforma `Valor_Vivienda` (`log-nivel`).
- **Mapa de residuos de California:** perdió el ajuste de proporción geográfica (`asp = 1 / cos(...)`, por lo que el mapa se deforma) y el orden por capas (los puntos grises tapan los errores `> 50`).

### 3. Documentación desalineada
El commit solo toca `analisis_regresion.R` y no actualiza `README.md`, `docs/PROGRESO.md` ni `docs/HISTORIAL.md`. Como rama de propuesta es esperable, pero antes de entrar a `main` habría que dejar todo sincronizado.

---

## Recomendación

1. **Mantener `main` (`b64b104`) como base oficial** para la presentación del 3 de diciembre, ya que ya está auditado y cuadra con el PowerPoint.
2. **Rescatar de esta propuesta solo lo que aporta valor:**
   - Los gráficos `gclus::cpairs` (actualizando `README.md` para incluir `gclus` en las dependencias).
   - Los modelos intermedios `modelo2` y `gam1` y el gráfico de densidad de residuos.
3. **Ajustes mínimos si se integran esos cambios:**
   - Eliminar `library(car)` y `dwtest(modelo3)`.
   - Corregir el contraste `anova()` entre el modelo lineal y el GAM (o mantener la comparación por AIC + evaluación en prueba como en `main`).
   - Conservar la columna `Escala_R2_Ajustado`, el mapa con `asp`, el desglose por zona, `k.check()`, Cook y la exportación en `resultados/`.
