# =============================================================================
# INFO-1165 | Regresión Lineal Múltiple y GAM — California Housing (N = 10,000)
# =============================================================================
options(width = 120)

library(gclus)
library(lmtest)
library(car)
library(mgcv)

### 1. Carga, limpieza y partición 80% entrenamiento / 20% prueba
datos_raw <- read.csv("housing_raw.csv")
elegibles <- subset(na.omit(datos_raw), median_house_value < 500000)

set.seed(1121)
muestra <- elegibles[sample(seq_len(nrow(elegibles)), 10000), ]

zona <- muestra$ocean_proximity
zona[zona == "ISLAND"] <- "NEAR OCEAN" # Solo 4 casos ISLAND en la muestra

datos <- data.frame(
  Bloque_ID = paste0("Bloque_", seq_len(nrow(muestra))),
  Valor_Vivienda = round(muestra$median_house_value / 1000, 2),
  Edad_Media = muestra$housing_median_age,
  Dormitorios_Totales = muestra$total_bedrooms,
  Habitaciones_Totales = muestra$total_rooms,
  Ingreso_Mediano = muestra$median_income,
  Habitaciones_por_Hogar = muestra$total_rooms / muestra$households,
  Zona = factor(zona, levels = c("INLAND", "<1H OCEAN", "NEAR BAY", "NEAR OCEAN")),
  Longitud = muestra$longitude,
  Latitud = muestra$latitude
)

write.table(datos, "Datos_Viviendas_Limpios.csv", sep = ";",
            row.names = FALSE, quote = FALSE)

set.seed(1121)
idx_train <- sample(seq_len(nrow(datos)), floor(0.80 * nrow(datos)))
entrenamiento <- datos[idx_train, ]
prueba <- datos[-idx_train, ]

c(Raw = nrow(datos_raw), Elegibles = nrow(elegibles),
  Train = nrow(entrenamiento), Test = nrow(prueba))

### 2. Correlaciones y multicolinealidad (gclus::cpairs)
# 2a. Variables brutas del bloque (evidencia de colinealidad 0.936)
datos_brutos <- entrenamiento[, c("Valor_Vivienda", "Edad_Media",
                                  "Dormitorios_Totales", "Habitaciones_Totales")]
dta.r <- abs(cor(datos_brutos))
cpairs(datos_brutos, order.single(dta.r), panel.colors = dmat.color(dta.r),
       gap = 0.5, pch = ".", main = "Correlaciones brutas (colinealidad 0.936)")
round(cor(datos_brutos), 4)

# 2b. Predictores seleccionados (baja colinealidad: máx. 0.303)
datos_sel <- entrenamiento[, c("Valor_Vivienda", "Ingreso_Mediano",
                               "Habitaciones_por_Hogar", "Edad_Media")]
dta.r <- abs(cor(datos_sel))
cpairs(datos_sel, order.single(dta.r), panel.colors = dmat.color(dta.r),
       gap = 0.5, pch = ".", main = "Correlaciones seleccionadas (escala original)")
round(cor(datos_sel), 4)

### 3. Prueba de colinealidad en variables brutas (dormitorios vs. habitaciones)
modelo_dorm  <- lm(Valor_Vivienda ~ Dormitorios_Totales, data = entrenamiento)
summary(modelo_dorm)
round(confint(modelo_dorm, level = 0.95), 3)

modelo_hab   <- lm(Valor_Vivienda ~ Habitaciones_Totales, data = entrenamiento)
summary(modelo_hab)
round(confint(modelo_hab, level = 0.95), 3)

modelo_colin <- lm(Valor_Vivienda ~ Dormitorios_Totales + Habitaciones_Totales,
                   data = entrenamiento)
summary(modelo_colin)
round(confint(modelo_colin, level = 0.95), 3)

# Colinealidad (r = 0.936): Dormitorios_Totales cambia de +0.0162 sola a -0.0995 junto a
# Habitaciones_Totales. No empeora el ajuste (modelo_colin logra el menor AIC aquí), pero
# vuelve poco confiables los coeficientes individuales; además, estas variables brutas no
# explican ni el 5 % (R² adj. ≤ 0.045): por eso se pasó a ingreso, habitaciones por hogar, edad y zona.
modelo_orig  <- lm(Valor_Vivienda ~ Edad_Media + Habitaciones_Totales,
                   data = entrenamiento)
summary(modelo_orig)
round(confint(modelo_orig, level = 0.95), 3)

# Comparación ANOVA (solo pares anidados) y AIC en escala original
anova(modelo_dorm, modelo_colin)
anova(modelo_hab, modelo_colin)
AIC(modelo_dorm, modelo_hab, modelo_colin, modelo_orig)

### 4. Modelos Lineales Múltiples en escala original (80% entrenamiento)
modelo0 <- lm(Valor_Vivienda ~ 1, data = entrenamiento)
modelo1 <- lm(Valor_Vivienda ~ Ingreso_Mediano, data = entrenamiento)

summary(modelo1)
round(confint(modelo1, level = 0.95), 3)

# Verificación numérica de mínimos cuadrados con optim() (equivalente a Tema_IV)
datos_opt <- data.frame(x = entrenamiento$Ingreso_Mediano,
                        y = entrenamiento$Valor_Vivienda)

fx <- function(data, par) {
  with(data, sum((par[2] * x + par[1] - y)^2))
}

gradZ <- function(par, data) {
  with(data, c(sum(2 * (par[2] * x + par[1] - y)),
               sum(2 * x * (par[2] * x + par[1] - y))))
}

result <- optim(c(1, 0), fx, gradZ, data = datos_opt, method = "BFGS")
cbind(optim_BFGS = result$par, lm = coef(modelo1))

plot(entrenamiento$Ingreso_Mediano, entrenamiento$Valor_Vivienda,
     pch = 16, cex = 0.6, col = adjustcolor("#27516B", 0.2),
     xlab = "Ingreso mediano (decenas de miles USD)",
     ylab = "Valor de vivienda (miles USD)",
     main = "Dispersión y recta ajustada: optim() vs. lm()")
abline(a = result$par[1], b = result$par[2], col = "red", lwd = 2)
abline(a = coef(modelo1)[1], b = coef(modelo1)[2], col = "blue", lwd = 2, lty = 2)
legend("topleft", legend = c("optim (BFGS)", "lm()"),
       col = c("red", "blue"), lty = c(1, 2), lwd = 2, bty = "n")

modelo2 <- lm(Valor_Vivienda ~ Ingreso_Mediano + Zona, data = entrenamiento)
modelo3 <- lm(Valor_Vivienda ~ Ingreso_Mediano + Habitaciones_por_Hogar +
                Edad_Media + Zona, data = entrenamiento)

summary(modelo2)
round(confint(modelo2, level = 0.95), 3)

summary(modelo3)
round(confint(modelo3, level = 0.95), 3)

# Comparación ANOVA (modelos anidados) y AIC (todos en escala original)
anova(modelo1, modelo2, modelo3)
AIC(modelo0, modelo_orig, modelo1, modelo2, modelo3)

### 5. Transformación Logarítmica log1p()
datos_log <- log1p(datos_sel)
dta.r <- abs(cor(datos_log))
cpairs(datos_log, order.single(dta.r), panel.colors = dmat.color(dta.r),
       gap = 0.5, pch = ".", main = "Correlaciones seleccionadas (escala log1p)")
round(cor(datos_log), 4)

modelo_log <- lm(log1p(Valor_Vivienda) ~ Ingreso_Mediano + Habitaciones_por_Hogar +
                   Edad_Media + Zona, data = entrenamiento)
summary(modelo_log)
round(confint(modelo_log, level = 0.95), 3)

### 6. Diagnóstico de residuos del LM completo (Supuestos de Gauss-Markov)
par(mfrow = c(2, 2))
plot(modelo3, which = c(1, 2, 3, 5), id.n = 0, pch = 16,
     col = adjustcolor("#27516B", 0.25))
par(mfrow = c(1, 1))

plot(density(modelo3$residuals), main = "Densidad de residuos (LM completo)",
     xlab = "Residuos (miles de USD)", lwd = 2, col = "#27516B")
abline(v = 0, lty = 2, col = "gray45")

# H0: Residuos normales (submuestra de 5,000 por límite de shapiro.test en R)
set.seed(1121)
shapiro.test(sample(modelo3$residuals, 5000))

# H0: Residuos homocedásticos
bptest(modelo3)

# H0: No hay autocorrelación (referencia; datos transversales en orden aleatorio)
dwtest(modelo3)

### 7. Modelos Aditivos Generalizados (GAM con mgcv)
gam1 <- gam(Valor_Vivienda ~ s(Ingreso_Mediano, k = 15) + Zona,
            data = entrenamiento, method = "REML")
summary(gam1)
plot(gam1, scheme = 1, shade.col = "#D7E8ED",
     main = "GAM simple: s(Ingreso_Mediano)")

gam2 <- gam(Valor_Vivienda ~ s(Ingreso_Mediano, k = 15) +
              s(Habitaciones_por_Hogar, k = 15) + s(Edad_Media, k = 10) + Zona,
            data = entrenamiento, method = "REML")

# Todos los edf de gam2 están lejos de 1 (Ingreso 10.1, Habitaciones_por_Hogar 9.5,
# Edad 6.8), lo que justifica mantener los tres términos con s() en lugar de pasar
# alguno a término lineal (como se hace con Soybeans en Tema_IV).
summary(gam2)
AIC(modelo3, gam1, gam2)
anova(modelo3, gam2, test = "F")

# Gráficos nativos de mgcv: vista completa y zoom P1-P99 sin extremos
plot(gam2, pages = 1, scheme = 1, shade.col = "#D7E8ED")

par(mfrow = c(1, 3))
plot(gam2, select = 1, scheme = 1, shade.col = "#D7E8ED",
     xlim = quantile(entrenamiento$Ingreso_Mediano, c(0.01, 0.99)),
     ylim = c(-110, 210), main = "s(Ingreso_Mediano) P1-P99")
plot(gam2, select = 2, scheme = 1, shade.col = "#D7E8ED",
     xlim = quantile(entrenamiento$Habitaciones_por_Hogar, c(0.01, 0.99)),
     ylim = c(-25, 60), main = "s(Hab_por_Hogar) P1-P99")
plot(gam2, select = 3, scheme = 1, shade.col = "#D7E8ED",
     xlim = quantile(entrenamiento$Edad_Media, c(0.01, 0.99)),
     ylim = c(-35, 50), main = "s(Edad_Media) P1-P99")
par(mfrow = c(1, 1))

### 8. Evaluación final en el 20% de prueba (2.000 observaciones, miles de USD)
factor_log <- mean(exp(residuals(modelo_log)))
preds <- list(
  predict(modelo0, newdata = prueba),
  predict(modelo_orig, newdata = prueba),
  predict(modelo1, newdata = prueba),
  predict(modelo2, newdata = prueba),
  predict(modelo3, newdata = prueba),
  expm1(predict(modelo_log, newdata = prueba) + log(factor_log)),
  predict(gam2, newdata = prueba)
)

obs <- prueba$Valor_Vivienda
err <- vapply(preds, function(p) obs - p, numeric(nrow(prueba)))

resultados <- data.frame(
  Modelo    = c("Promedio", "LM original", "LM Ingreso", "LM Ing+Zona",
                "LM completo", "LM log1p", "GAM completo"),
  R2_Adj    = round(c(summary(modelo0)$adj.r.squared, summary(modelo_orig)$adj.r.squared,
                      summary(modelo1)$adj.r.squared, summary(modelo2)$adj.r.squared,
                      summary(modelo3)$adj.r.squared, summary(modelo_log)$adj.r.squared,
                      summary(gam2)$r.sq), 3),
  AIC       = round(c(AIC(modelo0), AIC(modelo_orig), AIC(modelo1), AIC(modelo2),
                      AIC(modelo3), NA, AIC(gam2)), 1),
  RMSE_Test = round(sqrt(colMeans(err^2)), 2),
  MAE_Test  = round(colMeans(abs(err)), 2),
  R2_Test   = round(1 - colSums(err^2) / sum((obs - mean(obs))^2), 3)
)
print(resultados, row.names = FALSE, na.print = "—")

# Diagnóstico espacial de residuos del GAM en prueba
res_gam <- obs - preds[[7]]
cortes <- cut(res_gam, breaks = c(-Inf, -50, 50, Inf),
              labels = c("Sobreestima > 50", "Entre -50 y 50", "Subestima > 50"))
colores <- c("#24588E", "#9AA9AA", "#AE4230")
plot(prueba$Longitud, prueba$Latitud, pch = 16, cex = 0.65,
     col = adjustcolor(colores[cortes], 0.7),
     xlab = "Longitud", ylab = "Latitud", main = "Residuos del GAM en prueba (miles USD)")
legend("topright", legend = levels(cortes), col = colores, pch = 16, bty = "n")
