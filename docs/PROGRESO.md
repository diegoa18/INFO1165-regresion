# Progreso

**Última actualización** 2026-12-01

**Presentación** 3 de diciembre de 2026, 9:30 h (faltan 2 días)

## Próximo paso

Primero, revisar en grupo las salidas nuevas (dispersión con `optim()`, modelos de colinealidad y `gam1`) y decidir si entran a la presentación o quedan como respaldo para la ronda de preguntas. Después, completar el ensayo cronometrado pendiente (T4.3): cada integrante debe ensayar las siete láminas principales, registrar su tiempo y practicar las preguntas, dentro de la pauta prevista de 7 min 10 s y la ventana de 5 a 10 min.

## Estado de tareas

| ID | Estado | Resultado |
|---|---|---|
| D1 | Hecho | Ingreso mediano, habitaciones por hogar, edad mediana y zona. |
| D2 | Hecho | Se retiró la simulación ajena a los datos de vivienda. |
| D3 | Hecho | Muestra y partición originales, con predicción logarítmica evaluada en miles de USD. |
| D4 | Hecho | Diagnóstico espacial exploratorio con un mapa de residuos. |
| D5 | Hecho | Verificación con `optim()` (BFGS) sobre datos reales junto a `modelo1`, por coherencia con `Tema_IV.R`. |
| T1.1 | Hecho | Pregunta y fuente en el README. |
| T1.2 | Hecho | Tabla de variables y unidades en el README. |
| T2.1 | Hecho | LM y GAM ajustados con los predictores nuevos. |
| T2.2 | Hecho | Prueba F parcial del LM con ingreso frente al LM completo. |
| T2.3 | Hecho | Seis modelos evaluados sobre los mismos 2.000 casos y en miles de USD. |
| T2.4 | Hecho | Script dedicado al análisis de vivienda. |
| T2.5 | Hecho | Dispersión de ingreso vs. valor con rectas de `optim()` (BFGS) y `lm()` coincidentes. |
| T2.6 | Hecho | Modelos de colinealidad (`modelo_dorm`, `modelo_hab`, `modelo_colin`), cambio de signo, ANOVA anidado y AIC. |
| T2.7 | Hecho | Resúmenes de `modelo_orig` y `gam1`, gráfico de `gam1`, lectura de `edf` de `gam2` y `plot.gam` sin avisos de `shade`. |
| T3.1 | Hecho | Coeficientes e intervalos del LM completo en [ANALISIS.md](ANALISIS.md). |
| T3.2 | Hecho | Pruebas, gráficos, influencia y mapa de residuos explicados. |
| T3.3 | Hecho | Curvas del GAM, edf y comparación de AIC documentados. |
| T3.4 | Hecho | Modelo elegido, error global y por zona, y alcance documentados. |
| T4.1 | Hecho | Diez láminas en el PowerPoint, siete para exponer y tres de respaldo. [Guion](PRESENTACION.md) de 7 min 10 s. |
| T4.2 | Hecho | Veintiuna preguntas y pauta cronometrada en [PREGUNTAS.md](PREGUNTAS.md). |
| T4.3 | Pendiente | Ensayo individual de todos los integrantes. |
| T4.4 | Hecho | Rúbrica, controles de datos, métricas y PowerPoint verificados en [AUDITORIA.md](AUDITORIA.md). |

## Métricas de referencia

| Modelo | R² ajustado de entrenamiento | AIC en escala original | RMSE de prueba (miles de USD) |
|---|---:|---:|---:|
| Promedio de entrenamiento | 0,000 | 95.773,0 | 100,44 |
| LM original | 0,036 | 95.478,9 | 99,25 |
| LM completo | 0,558 | 89.253,1 | 68,27 |
| GAM | 0,584 | 88.780,9 | 66,31 |
