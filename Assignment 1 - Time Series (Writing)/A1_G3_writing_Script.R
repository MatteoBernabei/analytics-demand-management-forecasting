library(fpp2)
library(GGally)
library(factoextra)
library(readxl)

# Discover the series through help(): 
help(writing)

# Visualize the time series and its autocorrelation
autoplot(writing)
ggAcf(writing, lag.max = 48)

# Descriptive statistics
mean(writing)
median(writing)
var(writing)
sd(writing)

# Plot the series with a 12-month centered moving average to highlight the trend
autoplot(writing, series = "Data") + autolayer(ma(writing, 12, centre = TRUE), series = "MA")

# Decompose the time series into its major components: trend, seasonality, random
decomM <- decompose(writing, type = "multiplicative")
decomA <- decompose(writing, type = "additive") 

# Visualize both decompositions
autoplot(decomM)
autoplot(decomA)

# Analyze the random (remainder) component of each decomposition
ggAcf(decomM$random)
ggAcf(decomA$random)

# Export the multiplicative decomposition components to CSV
View(decomM)
write.table(decomM[1:4],file= "decomposition_writing.csv",quote=FALSE,sep=";",dec=".",na="NA",row.names=TRUE,col.names=TRUE)