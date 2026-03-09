---
title: "Análisis de Temperaturas en Nottingham (1920-1939)"
author: "Tu Nombre"
date: "`r Sys.Date()`"
output: html_document
---

## 1. Carga y Exploración Inicial
Cargamos el dataset `nottem` para verificar su estructura. Es una serie de tiempo (`ts`) que registra la temperatura en grados Fahrenheit.

```{r carga}
data("nottem")

# Inspección técnica
print(class(nottem))
print(summary(nottem))
print(start(nottem))
print(end(nottem))

# Visualización inicial
plot(nottem, main = "Temperaturas Mensuales en Nottingham (1920-1939)",
     xlab = "Año", ylab = "Temperatura (°F)", col = "blue", lwd = 1)
# Descomposición aditiva
nottem_decomp <- decompose(nottem, type = "additive")

# Graficar componentes
plot(nottem_decomp, col = "darkgreen")
library(tseries)

# Gráficos ACF y PACF
par(mfrow=c(1,2))
acf(nottem, main="ACF de nottem")
pacf(nottem, main="PACF de nottem")

# Prueba de Dickey-Fuller Aumentada (ADF)
adf_test <- adf.test(nottem)
print(adf_test)
# Aplicar una diferencia estacional (lag=12) para limpiar la estacionalidad
nottem_diff <- diff(nottem, lag = 12)

plot(nottem_diff, main="Serie con Diferencia Estacional", col="red")
abline(h = 0, lty = 2)

# Re-evaluar estacionariedad
adf.test(nottem_diff)
# Boxplot por meses
boxplot(nottem ~ cycle(nottem), 
        main="Distribución de Temperaturas por Mes",
        names = month.abb,
        xlab="Mes", ylab="Temperatura (°F)", col="orange")
