# Historial

Bitácora del proyecto, la entrada más reciente arriba. Cada commit agrega una entrada con este formato:

```
## AAAA-MM-DD — <título corto>
- **Autor:** <nombre> (+ IA usada, si aplica)
- **Tareas:** <IDs de PLAN.md>
- **Cambios:** <qué se hizo, en 1 a 3 viñetas>
- **Métricas:** <R² / AIC / RMSE que cambiaron, o "sin cambios">
```

---

## 2026-12-01 — Resumen del video de clase
- **Autor:** Vicente Matus Mora (+ Claude)
- **Tareas:** T4.4
- **Cambios:**
  - Se agrega `docs/video.md`, con los gráficos y la salida de consola del video `INFO1165_4_2`, para cotejar el flujo de `Clase/Tema_IV.R` con el análisis.
- **Métricas:** sin cambios.

## 2026-12-01 — Dispersión con optim, modelos de colinealidad y resúmenes de Tema_IV
- **Autor:** Vicente Matus Mora (+ Gemini 4 Neon)
- **Tareas:** D5, T2.5–T2.7
- **Cambios:**
  - Se agrega junto a `modelo1` la verificación numérica de mínimos cuadrados con `optim()` (BFGS y gradiente analítico sumado) sobre datos reales y el gráfico de dispersión comparando las rectas de `optim()` y `lm()`.
  - Se incorporan tras las correlaciones `cpairs` los modelos `modelo_dorm`, `modelo_hab` y `modelo_colin` (con `summary()`, `confint()`, `anova()` anidados y `AIC()` frente a `modelo_orig`) para evidenciar el cambio de signo por colinealidad (`+0,0162` a `−0,0995`).
  - Se completan `summary()` y `confint()` de `modelo_orig`, `summary()` y `plot()` de `gam1`, el comentario sobre los `edf` de `gam2` y se reemplaza `shade = TRUE` por `scheme = 1` en `plot.gam()` para eliminar los avisos de `shade` de `mgcv` 1.9.4 (quedan los 3 avisos esperables de `rug` por el recorte P1–P99).
- **Métricas:** sin cambios en la tabla final (GAM RMSE 66,31; LM completo 68,27). Modelos de colinealidad en entrenamiento: `modelo_dorm` R² ajustado 0,005 (AIC 95.731,2), `modelo_hab` R² ajustado 0,019 (AIC 95.618,6), `modelo_colin` R² ajustado 0,045 (AIC 95.408,7), frente a `modelo_orig` R² ajustado 0,036 (AIC 95.478,9).

## 2026-12-01 — Material de clase y revisión de la propuesta
- **Autor:** Vicente Matus Mora (+ Claude)
- **Tareas:** T4.4
- **Cambios:**
  - Se agrega `Clase/` con el script `Tema_IV.R` del docente y sus datos agrícolas, que sirven de referencia para cotejar el análisis.
  - Se agrega `docs/REVISION_PROPUESTA.md` con la revisión de la rama `propuesta/flujo-rstudio-tema-iv` frente a `main`.
- **Métricas:** sin cambios.

## 2026-11-28 — Auditoría de la rúbrica y reproducibilidad
- **Autor:** Frante23 (+ Codex)
- **Tareas:** T4.4
- **Cambios:**
  - Se cotejan los seis criterios registrados en el plan con evidencias del código, el análisis, el PowerPoint y el banco de defensa.
  - Se repite la ejecución desde el CSV original, se recalculan las métricas y se verifica el archivo de PowerPoint con sus notas y gráficos editables.
  - Se documentan el alcance de la fuente disponible, las predicciones por sobre el umbral de limpieza y los criterios que dependen del ensayo de cada integrante.
- **Métricas:** sin cambios. GAM con RMSE 66,31 mil USD, MAE 48,51 mil USD y R² de prueba 0,564.

## 2026-11-28 — PowerPoint y guion de defensa
- **Autor:** Frante23 (+ Codex)
- **Tareas:** T4.1–T4.2
- **Cambios:**
  - Se retoma la tarea de diapositivas del plan original. Siete láminas con notas cubren la exposición y tres láminas de respaldo ayudan a explicar coeficientes, contrastes y errores por zona.
  - Se añaden curvas del GAM y dos gráficos de diagnóstico editables. El guion se conserva en el repositorio y el banco se amplía a dieciocho preguntas.
- **Métricas:** sin cambios.

## 2026-11-28 — Error de predicción por zona
- **Autor:** Frante23 (+ Codex)
- **Tareas:** T3.4
- **Cambios:**
  - Se desglosa el RMSE del GAM por proximidad al océano en los mismos 2.000 casos de prueba. El script imprime y guarda la tabla con el tamaño de cada grupo.
  - Se documenta cómo interpretar el desglose bajo una partición aleatoria y se conserva el algoritmo de ajuste y predicción.
- **Métricas:** R², AIC y RMSE globales sin cambios. RMSE por zona entre 50,72 mil USD (interior) y 78,81 mil USD (cerca de la bahía).

## 2026-11-27 — Pauta oral y preparación de preguntas
- **Autor:** Frante23 (+ Codex)
- **Tareas:** T4.1–T4.2
- **Cambios:**
  - Se documentan quince preguntas con respuestas sobre la fuente, las variables, los modelos, la evaluación y las limitaciones.
  - Se ordena la exposición en siete bloques temáticos con un total previsto de 7 min 10 s. El ensayo individual queda pendiente.
- **Métricas:** sin cambios.

## 2026-11-27 — Diagnóstico y lectura de resultados
- **Autor:** Frante23 (+ Codex)
- **Tareas:** T3.1–T3.4
- **Cambios:**
  - Se añaden Shapiro–Wilk, Breusch–Pagan, distancia de Cook y gráficos de residuos al LM completo. Se documenta la cautela al interpretar sus intervalos clásicos.
  - Se grafican los efectos parciales del GAM y se añaden los contrastes por percentil y un mapa exploratorio de errores de prueba. El orden aleatorio del muestreo no define rezagos interpretables para Durbin–Watson.
  - Se interpretan los coeficientes, AIC, suavizados y alcance de la evaluación en ANALISIS.md.
- **Métricas:** sin cambios en R², AIC ni RMSE. Shapiro–Wilk W = 0,9327 y Breusch–Pagan BP = 270,76, ambos con p < 0,001.

## 2026-11-27 — Predictores censales y modelos ajustados
- **Autor:** Frante23 (+ Codex)
- **Tareas:** T1.2, T2.1
- **Cambios:**
  - Se amplía el CSV con ingreso, habitaciones por hogar, zona y coordenadas. Se conservan las primeras cinco columnas, los 10.000 casos originales y la partición con semilla 1121.
  - Se agrupan las cuatro observaciones de islas con NEAR OCEAN y se usa INLAND como referencia. El LM original se mantiene como referencia histórica.
  - Se ajustan el LM de ingreso, el LM completo, su alternativa logarítmica y un GAM con tres suavizados estimados por REML.
- **Métricas:** LM con ingreso R² ajustado 0,406, AIC 91.601,2, RMSE 77,66. LM completo R² ajustado 0,558, AIC 89.253,1, RMSE 68,27. LM log1p R² ajustado 0,604 en log y RMSE 74,03. GAM R² ajustado 0,584, AIC 88.780,9, RMSE 66,31. Los RMSE están en miles de USD de prueba.

## 2026-11-27 — Evaluación comparable de los modelos de referencia
- **Autor:** Frante23 (+ Codex)
- **Tareas:** T2.2–T2.4
- **Cambios:**
  - Se retiran la simulación de optimización y los contrastes F que agrupaban modelos no anidados. La comparación F parcial añade edad al LM de habitaciones.
  - Se conserva el muestreo original. Se ajusta log1p solo sobre la respuesta y se usa un factor de retransformación calculado con residuos de entrenamiento.
  - Se unifican RMSE, MAE y R² en prueba, y se informa AIC para los modelos ajustados sobre la misma escala de respuesta.
- **Métricas:** LM original R² ajustado 0,036, AIC 95.478,9, RMSE 99,25. GAM original R² ajustado 0,128, AIC 94.700,7, RMSE 93,95. LM log1p R² ajustado 0,036 sobre escala log y RMSE 99,34 en prueba. Los RMSE están en miles de USD.

## 2026-11-27 — Objetivo y alcance de la exposición oral
- **Autor:** Frante23 (+ Codex)
- **Tareas:** T1.1, T4.1
- **Cambios:**
  - El README identifica qué se predice, la unidad de análisis, la fuente, los filtros y los tamaños de entrenamiento y prueba.
  - La fase de presentación se organiza como una pauta oral cronometrada. El proyecto mantiene el objetivo de explicar el análisis en 5 a 10 minutos.
- **Métricas:** sin cambios.

## 2026-11-25 — Base de trabajo y revisión contra la rúbrica
- **Autor:** Vicente Matus (+ Claude)
- **Tareas:** —
- **Cambios:**
  - Se crean `AGENTS.md`, `CLAUDE.md`, `docs/PLAN.md`, `docs/PROGRESO.md` y `docs/HISTORIAL.md`.
  - Revisión del proyecto contra la rúbrica; hallazgos y tareas registrados en `docs/PLAN.md`.
- **Métricas:** sin cambios (línea base registrada en `docs/PROGRESO.md`).

## 2026-11-25 — Versión inicial del proyecto
- **Autor:** diegoa18
- **Tareas:** —
- **Cambios:**
  - `cbb03db` Script único `analisis_regresion.R` y dataset limpio (N = 10,000).
  - `dbbb3ac` Dataset raw original de Kaggle y lectura local.
  - `e5f7fff`, `319616e` README.
- **Métricas:** LM R² ajustado 0.036, RMSE test 99.2; GAM `modelo8` R² ajustado 0.128, RMSE test 94.0.
