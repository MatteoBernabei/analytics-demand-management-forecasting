# Assignment 2: Forecasting using Regression
# Gruppo 3 | GROUP_CODE = 111
# Dataset: winequality-red (800 obs) + winequality-white (1200 obs)

library(fpp2)
library(GGally)

#0.1 Setup:Data loading 
winequality.red <- read.csv("winequality-red.csv",   sep = ";", header = TRUE)
winequality.white <- read.csv("winequality-white.csv", sep = ";", header = TRUE)
View(winequality.red)
View(winequality.white)

#0.2 Setup: Sampling based on group 3 code 
set.seed(111)
mywinequality.red   <- winequality.red[sample(nrow(winequality.red), 800), ]
mywinequality.white <- winequality.white[sample(nrow(winequality.white), 1200), ]
View(mywinequality.red)
View(mywinequality.white)

# -----------------------------------------------------------------------------

#PART 1: WHITE WINES

#1.1 Exploratory analysis – White Wines

summary(mywinequality.white)

#We use scatterplot matrix to identify the drivers most correlated with quality. We start from the most correlated drivers.
ggpairs(as.data.frame(mywinequality.white), ,title = "Scatterplot Matrix – White wine")

#We split into two blocks for readability (6 variables + quality per block)
ggpairs(as.data.frame(mywinequality.white[, c(1:6, 12)]),title = "Scatterplot Matrix – White wine, var. 1–6 + quality")
ggpairs(as.data.frame(mywinequality.white[, c(7:12)]),title = "Scatterplot Matrix – White wine, var. 7–11 + quality")


#1.2 Model building – White Wines

#We add one driver at a time, starting from the one most correlated with quality, 
#checking that each new driver meaningfully increases the Adjusted R²
#and is not strongly correlated with the drivers already included.

#Step 1: most correlated driver: alcohol (0.435***)
mywhitewine <- lm(quality ~ alcohol, data = mywinequality.white)
summary(mywhitewine) 
#alcohol is highly significant.
#Multiple R² ≈ 0.1892.
#Adjusted R² ≈ 0.1886.

#Step 2: add chlorides (-0.217***)
mywhitewine <- lm(quality ~ alcohol + chlorides, data = mywinequality.white)
summary(mywhitewine)
#Not relevant and strong correlation with volatile.acidity
#Multiple R² ≈ 0.1945
#Adjusted R² ≈ 0.1931  

#Step 3: add volatile.acidity (-0.198***)
mywhitewine <- lm(quality ~ alcohol + volatile.acidity , data = mywinequality.white)
summary(mywhitewine)
#Significant
#Multiple R² ≈ 0.2417
#Adjusted R² ≈ 0.2404

#Volatile acidity is an indicator of wine deterioration: 
#high levels produce acetic notes that lower the quality score.

#Step 4: add total.sulfur.dioxide (-0.167***)
mywhitewine <- lm(quality ~ alcohol + volatile.acidity + total.sulfur.dioxide, data = mywinequality.white)
summary(mywhitewine)
#Slighty significant
#Multiple R² ≈ 0.2476
#Adjusted R² ≈ 0.2457

#At high concentrations, sulfur dioxide becomes perceptible 
#on the palate and reduces the organoleptic rating.

#Step 5: add fixed.acidity (-0.105***)
mywhitewine <- lm(quality ~ alcohol + volatile.acidity + total.sulfur.dioxide + fixed.acidity, data = mywinequality.white)
summary(mywhitewine)
#marginally significant
#Multiple R² ≈ 0.2501
#Adjusted R² ≈ 0.2476 

#The final white wine model has 4 predictors.
#Adjusted R² ≈ 0.25: relatively modest, but consistent with the nature of the data
#(quality is a human sensory judgement and is inherently variable).
#The remaining predictors show low or non-significant correlations in the presence
#of the current drivers: adding them would violate the parsimony principle.

# 1.3 Residual diagnostics – White Wines

checkresiduals(mywhitewine)

#Residuals show no systematic pattern and approximately follow a normal
#distribution centred on zero: the model is statistically valid.

# -----------------------------------------------------------------------------

#PART 2: RED WINES

#2.1 Exploratory analysis – Red Wines

summary(mywinequality.red)

#We use scatterplot matrix to identify the drivers most correlated with quality. We start from the most correlated drivers.
ggpairs(as.data.frame(mywinequality.red), ,title = "Scatterplot Matrix – Red wine")

#We split into two blocks for readability (6 variables + quality per block)
ggpairs(as.data.frame(mywinequality.red[, c(1:6, 12)]),title = "Scatterplot Matrix – Red Wines, var. 1–6 + quality")
ggpairs(as.data.frame(mywinequality.red[, c(7:12)]),title = "Scatterplot Matrix – Red Wines, var. 7–11 + quality")

#2.2 Model building – Red Wines

#We add one driver at a time, starting from the one most correlated with quality, 
#checking that each new driver meaningfully increases the Adjusted R²
#and is not strongly correlated with the drivers already included.

#Step 1: most correlated driver: alcohol (0.429***)
myredwine <- lm(quality ~ alcohol, data = mywinequality.red)
summary(myredwine)
#alcohol is highly significant.
#Multiple R² ≈ 0.1841.
#Adjusted R² ≈ 0.1831.

#Step 2: add volatile.acidity (0.124***)
myredwine <- lm(quality ~ alcohol + volatile.acidity, data = mywinequality.red)
summary(myredwine)
#Significant
#Multiple R² ≈ 0.2779
#Adjusted R² ≈ 0.2761

#The effect is more pronounced in red wines: the perception threshold for
#acetic notes is lower compared to red wines.

#Step 3: add sulphates (0.225***)
myredwine <- lm(quality ~ alcohol + volatile.acidity + sulphates, data = mywinequality.red)
summary(myredwine)
#Significant.
#Multiple R² ≈  0.294
#Adjusted R² ≈ 0.2913

#Note: the Adjusted R² increase is modest. 
#We check the correlation between sulphates and the drivers: 
#Low correlations: sulphates is an independent driver and is kept in the model.

#Sulphites act as preservatives and antioxidants; 
#in red wines they contribute to structure and longevity.

#Step 4: add citric.acid (0.236***)
myredwine <- lm(quality ~ alcohol + volatile.acidity + sulphates + citric.acid, data = mywinequality.red)
summary(myredwine)
#Not relevant
#Multiple R² ≈ 0.294
#Adjusted R² ≈ 0.2905

#Step 5: add total.sulfur.dioxide (-0.140*)
myredwine <- lm(quality ~ alcohol + volatile.acidity + sulphates + total.sulfur.dioxide, data = mywinequality.red)
summary(myredwine)
#Significant
#Multiple R² ≈ 0.3038
#Adjusted R² ≈ 0.3003 

#At high levels, total sulfur dioxide becomes perceptible on the nose,
#penalising the perceived quality.

#The final red wine model has 4 predictors.
#Adjusted R² ≈ 0.34: in line with the white wine model.
#The remaining predictors (chlorides, density, pH, residual.sugar, fixed.acidity)
#are either not significant with this set of drivers or add negligible explained
#variance: their inclusion is not justified.

#2.3 Residual diagnostics – Red Wines

checkresiduals(myredwine)

#Residuals show no systematic pattern and are approximately normally 
#distributed around zero: the model is statistically valid.

# -----------------------------------------------------------------------------