### Optimización
set.seed(1121)
n<-10
x<-runif(n,0,10)
y<-x + rnorm(n,0,2) # error normal mu=0, sigma=2
plot(x,y)

datos<-data.frame(x=x,y=y)

fx<-function(data, par) {
  with(data, sum((par[2] * x + par[1] - y)^2))
}

gradZ<-function(par,data){
  with(data,c(2*(par[2]*x+par[1]-y),2*x*(par[2]*x+par[1]-y)))
}

result<-optim(c(1,0),fx,gradZ,data=datos)
result$par

abline(a = result$par[1],b=result$par[2],col="red")

model<-lm(y~x,data = datos)
summary(model)
abline(a=model$coefficients[1],
       b=model$coefficients[2],
       col="blue") # Modelo estimado
abline(a=0,b=1,col="darkgreen") # Modelo real.

abline(a=0,
       b=model$coefficients[2],
       col="orange")

round(confint(model,level=0.95),3)

####
datos<-read.table("Datos_Agricolas_Limpios.csv",
                  sep=";",header=T)
library(gclus)

### Observemos las correlaciones
datosPred<-datos[,2:5]
dta.r<-abs(cor(datosPred))
dta.col <- dmat.color(dta.r)
dta.o <- order.single(dta.r) 
cpairs(datosPred, dta.o, panel.colors=dta.col, 
       gap=.5,main="" ) # Plot de correlaciones
                        # Orden: Rojo, Azul, Amarillo.
cor(datosPred)

# Como Corn y Soybeans tiene correlación alta, 
# revisamos opciones
modelo1<-lm(Animal_Products~Wheat+Corn,data=datosPred)
summary(modelo1)
round(confint(modelo1,level=0.95),3)
modelo2<-lm(Animal_Products~Wheat+Soybeans,data=datosPred)
summary(modelo2)
round(confint(modelo2,level=0.95),3)
modelo3<-lm(Animal_Products~Soybeans,data=datosPred)
summary(modelo3)
round(confint(modelo3,level=0.95),3)
modelo4<-lm(Animal_Products~Corn,data=datosPred)
summary(modelo4)
round(confint(modelo4,level=0.95),3)
anova(modelo1,modelo2,modelo3,modelo4)
AIC(modelo1,modelo2,modelo3,modelo4)
anova(modelo1,modelo4)
AIC(modelo1,modelo4)

# El mismo ejercicio pero usando logaritmos
datosPred<-log1p(datos[,2:5]) # log(x+1)
dta.r<-abs(cor(datosPred))
dta.col <- dmat.color(dta.r)
dta.o <- order.single(dta.r) 
cpairs(datosPred, dta.o, panel.colors=dta.col, 
       gap=.5,main="" )
cor(datosPred)

# Existen correlaciones altas entre Corn y Soybeans
modelo1<-lm(Animal_Products~Wheat,data=datosPred)
summary(modelo1)
round(confint(modelo1,level=0.95),3)
modelo2<-lm(Animal_Products~Soybeans,data=datosPred)
summary(modelo2)
round(confint(modelo2,level=0.95),3)
modelo3<-lm(Animal_Products~Corn,data=datosPred)
summary(modelo3)
round(confint(modelo3,level=0.95),3)
modelo4<-lm(Animal_Products~Wheat+Corn,data=datosPred)
summary(modelo4)
round(confint(modelo4,level=0.95),3)
modelo5<-lm(Animal_Products~Wheat+Soybeans,data=datosPred)
summary(modelo5)
anova(modelo1,modelo2,modelo3,modelo4,modelo5)
AIC(modelo1,modelo2,modelo3,modelo4,modelo5)
anova(modelo3,modelo4)
AIC(modelo3,modelo4) # El modelo 4 tiene mejor AIC, 
                     # y hay diferencia significativa 
                     # con el modelo 3


plot(modelo4)

plot(density(modelo4$residuals))
# Gráfico 1: Distribución de residuos. 
# Deben distribuirse aleatoriamente alrededor del cero
# Gráfico 2: QQ Plot. Deben seguir la recta de 45 grados.
# Gráfico 3: Scale-Location. 
# La línea roja debe ser recta para indicar 
# homoscedasticidad.

# Probemos la hipótesis nula de que los residuos 
# provienen de una distribución normal
# H0: Residuos son normales
shapiro.test(modelo4$residuals) 

# Probemos la hipótesis nula de homoscedasticidad 
# de los residuos
# H0: Residuos son homoscedásticos
library(lmtest)
library(car)
bptest(modelo4)

# Probemos la hipótesis nula de residuos incorrelados 
# (autocorrelación de los residuos)
# H0: no hay autocorrelacion
dwtest(modelo4)

### Modelos Additivos Generalizados
datos<-read.table("Datos_Agricolas_Limpios.csv",
                  sep=";",header=T)
library(mgcv)
modelo8<-gam(Animal_Products~s(Wheat)+s(Soybeans)+s(Corn),
             data=datos)
summary(modelo8)
plot(modelo8)
# Trigo no es significativo, soya es lineal, 
# maíz es no lineal
modelo9<-gam(Animal_Products~Soybeans+s(Corn),data=datos)
summary(modelo9)
plot(modelo9)
# Pero en el modelo lineal la soya 
# y el maíz eran colineales
modelo10<-gam(Animal_Products~s(Corn),data=datos)
summary(modelo10)
plot(modelo10)
summary(modelo3)
AIC(modelo10,modelo3)
modelo11<-gam(Animal_Products~s(Corn,Soybeans),data=datos)
summary(modelo11)
plot(modelo11)
AIC(modelo10,modelo11,modelo3)
anova(modelo3,modelo10,modelo11)
