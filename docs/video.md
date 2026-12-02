# Guía de Referencia: Gráficos y Resultados de Consola (`INFO1165_4_2`)

Este documento recopila todos los gráficos mostrados por el profesor y la salida completa de la consola de R del video **[INFO1165_4_2](https://www.youtube.com/watch?v=4AAofpAzUso)**, organizados cronológicamente para facilitar la verificación y comparación del proyecto.

---

## 1. Lista de gráficos mostrados en el video

El profesor genera **7 gráficos en total** (4 de ellos corresponden a la secuencia diagnóstica de `plot(modelo4)`):

| # | Minuto | Gráfico | Comando en R | Detalles visuales clave para comparar |
| :-: | :-: | :--- | :--- | :--- |
| **1** | `00:20` – `05:40` | **Dispersión y rectas de regresión (datos simulados)** | `plot(x, y)` + 4 llamadas a `abline(...)` | 10 puntos (`set.seed(1121)`), eje X de 3 a 10, eje Y de 2 a 10. Tiene **4 rectas**: **roja** (`optim`), **azul** (`lm`, superpuesta a la roja), **verde oscuro** (modelo real `a=0, b=1`) y **naranja** (`a=0, b=0.9546`, levemente debajo de la verde). |
| **2** | `07:00` – `15:20` | **Matriz de correlaciones (datos originales)** | `cpairs(datosPred, dta.o, panel.colors=dta.col, gap=.5, main="")` (librería `gclus`) | Diagonal en orden: `Wheat`, `Soybeans`, `Corn`, `Animal_Products`. **Rojo/Rosado:** `Soybeans`–`Corn` y `Corn`–`Animal_Products`. **Celeste:** `Soybeans`–`Animal_Products`. **Amarillo:** `Wheat` con todas. Alta concentración de puntos cerca del (0,0) y gran dispersión en valores altos. |
| **3** | `15:40` – `21:20` | **Matriz de correlaciones (datos `log1p`)** | `cpairs(...)` tras `log1p(datos[,2:5])` | Cambia el orden de la diagonal: `Wheat`, `Animal_Products`, `Corn`, `Soybeans`. **Rojo/Rosado:** `Animal_Products`–`Corn` y `Corn`–`Soybeans`. **Celeste:** `Wheat`–`Animal_Products` y `Wheat`–`Corn`. **Amarillo:** `Soybeans` con `Wheat` y `Animal_Products` (se nota una fila/columna de ceros en `Soybeans`). |
| **4** | `21:40` – `22:20` | **Residuals vs Fitted (`modelo4` log)** | `plot(modelo4)` (1er gráfico) | Eje X: `Fitted values` (4 a 8); Eje Y: `Residuals` (-3 a 1). Línea roja suavizada levemente curva sobre el 0 al inicio/centro y cayendo al final. Puntos atípicos etiquetados: **`2`**, **`5`** y **`34`**. |
| **5** | `22:40` – `23:00` | **Normal Q-Q (`modelo4` log)** | `plot(modelo4)` (2do gráfico) | Eje X: `Theoretical Quantiles` (-2 a 2); Eje Y: `Standardized residuals` (-3 a 1). Los puntos siguen bien la diagonal punteada salvo en la cola inferior izquierda, donde se despegan **`5`**, **`2`** y **`34`**. |
| **6** | `23:20` – `24:00` | **Scale-Location (`modelo4` log)** | `plot(modelo4)` (3er gráfico) | Eje X: `Fitted values` (4 a 8); Eje Y: $\sqrt{\lvert\text{Standardized residuals}\rvert}$ (0.0 a 1.5+). Línea roja casi horizontal cerca de 0.75. Puntos etiquetados arriba: **`5`**, **`2`** y **`34`**. |
| **7** | `24:20` – `27:00` | **Residuals vs Leverage (`modelo4` log)** | `plot(modelo4)` (4to gráfico) | Eje X: `Leverage` (0.00 a 0.20); Eje Y: `Standardized residuals` (-3 a 2). Curva punteada de `Cook's distance` (0.5) visible abajo a la derecha. Puntos etiquetados: **`5`**, **`2`** y **`18`** (extremo derecho). |

> **Nota:** En el script del profesor (minuto `21:20`) aparece escrita la línea `plot(density(modelo4$residuals))`, pero **no la ejecuta** ni muestra ese gráfico en el video.

---

## 2. Datos completos de la consola de ejecución

### Parte A: Optimización numérica vs. Mínimos Cuadrados (`00:40` – `05:40`)

```text
> datos
          x         y
1  5.576281  3.952515
2  2.765578  3.086114
3  6.694236  7.866020
4  3.190708  3.910884
5  5.608763  5.558146
6  9.723877 10.031639
7  8.618265  8.830429
8  4.291939  7.011302
9  9.772253  9.118264
10 3.254819  1.822055

> result$par
[1] 0.4392650 0.9545395

> summary(model)  # lm(y ~ x, data = datos)
Coefficients:
            Estimate Std. Error t value Pr(>|t|)    
(Intercept)   0.4395     1.0759   0.409 0.693108    
x             0.9546     0.1660   5.751 0.000429 ***

Residual standard error: 1.334 on 8 degrees of freedom
Multiple R-squared:  0.8052,  Adjusted R-squared:  0.7809
F-statistic: 33.07 on 1 and 8 DF,  p-value: 0.0004286
```

---

### Parte B: Caso real — Datos agrícolas originales (`07:20` – `15:00`)

#### Matriz de correlaciones (`cor(datosPred)`)

```text
                Animal_Products     Wheat  Soybeans      Corn
Animal_Products       1.0000000 0.1398871 0.5755009 0.6772227
Wheat                 0.1398871 1.0000000 0.1796382 0.1106699
Soybeans              0.5755009 0.1796382 1.0000000 0.9487931
Corn                  0.6772227 0.1106699 0.9487931 1.0000000
```

#### Modelos lineales (datos sin transformar)

```text
# modelo1: lm(Animal_Products ~ Wheat + Corn)
Residuals:
    Min      1Q  Median      3Q     Max 
-1319.1  -243.9  -104.8   158.2  1197.9 

Coefficients:
            Estimate Std. Error t value Pr(>|t|)    
(Intercept) 311.3208    74.7537   4.165 0.000132 ***
Wheat         0.1919     0.3140   0.611 0.543995    
Corn          0.9975     0.1602   6.229 1.21e-07 ***

Residual standard error: 429.6 on 47 degrees of freedom
Multiple R-squared: 0.4629,  Adjusted R-squared: 0.44
F-statistic: 20.25 on 2 and 47 DF,  p-value: 4.532e-07

> round(confint(modelo1, level=0.95), 3)
              2.5 %  97.5 %
(Intercept) 160.936 461.706
Wheat        -0.440   0.824
Corn          0.675   1.320
```

```text
# modelo2: lm(Animal_Products ~ Wheat + Soybeans)
Coefficients:
             Estimate Std. Error t value Pr(>|t|)    
(Intercept) 325.40869   84.46789   3.852 0.000353 ***
Wheat         0.11011    0.35363   0.311 0.756870    
Soybeans      0.42041    0.08972   4.686  2.4e-05 ***

Residual standard error: 478.9 on 47 degrees of freedom
Multiple R-squared: 0.3326,  Adjusted R-squared: 0.3042
F-statistic: 11.71 on 2 and 47 DF,  p-value: 7.471e-05

> round(confint(modelo2, level=0.95), 3)
              2.5 %  97.5 %
(Intercept) 155.481 495.336
Wheat        -0.601   0.821
Soybeans      0.240   0.601
```

```text
# modelo3: lm(Animal_Products ~ Soybeans)
Coefficients:
            Estimate Std. Error t value Pr(>|t|)    
(Intercept) 334.9073    78.0238   4.292 8.53e-05 ***
Soybeans      0.4256     0.0873   4.875 1.23e-05 ***

Residual standard error: 474.4 on 48 degrees of freedom
Multiple R-squared: 0.3312,  Adjusted R-squared: 0.3173
F-statistic: 23.77 on 1 and 48 DF,  p-value: 1.23e-05

> round(confint(modelo3, level=0.95), 3)
             2.5 %  97.5 %
(Intercept) 178.03 491.785
Soybeans      0.25   0.601
```

```text
# modelo4: lm(Animal_Products ~ Corn)
Residuals:
    Min      1Q  Median      3Q     Max 
-1338.7  -251.5  -106.5   167.5  1198.0 

Coefficients:
            Estimate Std. Error t value Pr(>|t|)    
(Intercept) 329.7190    67.9778   4.850 1.34e-05 ***
Corn          1.0083     0.1581   6.377 6.64e-08 ***

Residual standard error: 426.8 on 48 degrees of freedom
Multiple R-squared: 0.4586,  Adjusted R-squared: 0.4474
F-statistic: 40.66 on 1 and 48 DF,  p-value: 6.644e-08

> round(confint(modelo4, level=0.95), 3)
              2.5 %  97.5 %
(Intercept) 193.041 466.397
Corn          0.690   1.326
```

#### Comparación ANOVA y AIC (datos originales)

```text
> anova(modelo1, modelo2, modelo3, modelo4)
  Res.Df      RSS Df Sum of Sq      F Pr(>F)
1     47  8673676                           
2     47 10778250  0  -2104574              
3     48 10800488 -1    -22238 0.1205   0.73
4     48  8742622  0   2057866              

> AIC(modelo1, modelo2, modelo3, modelo4)
        df      AIC
modelo1  4 753.0829
modelo2  4 763.9447
modelo3  3 762.0478
modelo4  3 751.4787

> anova(modelo1, modelo4)
  Res.Df     RSS Df Sum of Sq      F Pr(>F)
1     47 8673676                           
2     48 8742622 -1    -68946 0.3736  0.544

> AIC(modelo1, modelo4)
        df      AIC
modelo1  4 753.0829
modelo4  3 751.4787
```

---

### Parte C: Datos transformados con logaritmo (`log1p`, `15:40` – `21:20`)

#### Matriz de correlaciones (`cor(datosPred)`)

```text
                Animal_Products     Wheat  Soybeans      Corn
Animal_Products       1.0000000 0.6830001 0.5902824 0.7988179
Wheat                 0.6830001 1.0000000 0.4408963 0.6752431
Soybeans              0.5902824 0.4408963 1.0000000 0.8894412
Corn                  0.7988179 0.6752431 0.8894412 1.0000000
```

#### Modelos lineales (datos en escala `log1p`)

```text
# modelo1: lm(Animal_Products ~ Wheat)
Coefficients:
            Estimate Std. Error t value Pr(>|t|)    
(Intercept)  4.05653    0.27996  14.490  < 2e-16 ***
Wheat        0.48192    0.07439   6.478 4.64e-08 ***

Residual standard error: 1.062 on 48 degrees of freedom
Multiple R-squared: 0.4665,  Adjusted R-squared: 0.4554
F-statistic: 41.97 on 1 and 48 DF,  p-value: 4.641e-08

> round(confint(modelo1, level=0.95), 3)
            2.5 % 97.5 %
(Intercept) 3.494  4.619
Wheat       0.332  0.631
```

```text
# modelo2: lm(Animal_Products ~ Soybeans)
Residuals:
    Min      1Q  Median      3Q     Max 
-3.1337 -0.7254 -0.0526  0.7407  2.7103 

Coefficients:
            Estimate Std. Error t value Pr(>|t|)    
(Intercept)   4.6249     0.2522  18.336  < 2e-16 ***
Soybeans      0.2772     0.0547   5.066 6.43e-06 ***

Residual standard error: 1.173 on 48 degrees of freedom
Multiple R-squared: 0.3484,  Adjusted R-squared: 0.3349
F-statistic: 25.67 on 1 and 48 DF,  p-value: 6.427e-06

> round(confint(modelo2, level=0.95), 3)
            2.5 % 97.5 %
(Intercept) 4.118  5.132
Soybeans    0.167  0.387
```

```text
# modelo3: lm(Animal_Products ~ Corn)
Coefficients:
            Estimate Std. Error t value Pr(>|t|)    
(Intercept)  3.86206    0.22519  17.151  < 2e-16 ***
Corn         0.50523    0.05507   9.174 3.93e-12 ***

Residual standard error: 0.8761 on 48 degrees of freedom
Multiple R-squared: 0.6368,  Adjusted R-squared: 0.6293
F-statistic: 84.17 on 1 and 48 DF,  p-value: 3.934e-12

> sqrt(.6368)
[1] 0.7979975

> round(confint(modelo3, level=0.95), 3)
            2.5 % 97.5 %
(Intercept) 3.409  4.315
Corn        0.395  0.616
```

```text
# modelo4: lm(Animal_Products ~ Wheat + Corn)
Coefficients:
            Estimate Std. Error t value Pr(>|t|)    
(Intercept)  3.65503    0.23260  15.714  < 2e-16 ***
Wheat        0.18695    0.07955   2.350    0.023 *  
Corn         0.39197    0.07137   5.492 1.57e-06 ***

Residual standard error: 0.8375 on 47 degrees of freedom
Multiple R-squared: 0.675,  Adjusted R-squared: 0.6612
F-statistic: 48.81 on 2 and 47 DF,  p-value: 3.377e-12

> round(confint(modelo4, level=0.95), 3)
            2.5 % 97.5 %
(Intercept) 3.187  4.123
Wheat       0.027  0.347
Corn        0.248  0.536
```

```text
# modelo5: lm(Animal_Products ~ Wheat + Soybeans)
Coefficients:
            Estimate Std. Error t value Pr(>|t|)    
(Intercept)  3.82721    0.26297  14.549  < 2e-16 ***
Wheat        0.37026    0.07517   4.926 1.06e-05 ***
Soybeans     0.16535    0.04930   3.354  0.00158 ** 

Residual standard error: 0.963 on 47 degrees of freedom
Multiple R-squared: 0.5703,  Adjusted R-squared: 0.552
F-statistic: 31.19 on 2 and 47 DF,  p-value: 2.399e-09
```

#### Comparación ANOVA y AIC (modelos con `log1p`)

```text
> anova(modelo1, modelo2, modelo3, modelo4, modelo5)
  Res.Df    RSS Df Sum of Sq      F  Pr(>F)  
1     48 54.118                              
2     48 66.093  0   -11.975                 
3     48 36.839  0    29.255                 
4     47 32.965  1     3.874 5.5233 0.02301 *
5     47 43.591  0   -10.626                 

> AIC(modelo1, modelo2, modelo3, modelo4, modelo5)
        df      AIC
modelo1  3 151.8512
modelo2  3 161.8462
modelo3  3 132.6204
modelo4  4 129.0649
modelo5  4 143.0349

> anova(modelo3, modelo4)
  Res.Df    RSS Df Sum of Sq      F  Pr(>F)  
1     48 36.839                              
2     47 32.965  1     3.874 5.5233 0.02301 *

> AIC(modelo3, modelo4)
        df      AIC
modelo3  3 132.6204
modelo4  4 129.0649
```

---

### Parte D: Pruebas de supuestos sobre `modelo4` (`25:20` – `27:00`)

```text
> shapiro.test(modelo4$residuals)
	Shapiro-Wilk normality test
data:  modelo4$residuals
W = 0.95529, p-value = 0.0565

> library(lmtest)
> bptest(modelo4)
	studentized Breusch-Pagan test
data:  modelo4
BP = 1.8205, df = 2, p-value = 0.4024

> dwtest(modelo4)
	Durbin-Watson test
data:  modelo4
DW = 2.0794, p-value = 0.6072
alternative hypothesis: true autocorrelation is greater than 0
```