library(fpp2)
library(lmtest)   # coeftest()

#Assignment N°3 Italian Cement Market Demand Forecast
#Group 3
#Objective: Forecast total Italian cement demand at monthly level for 2006-2007
#Loading Data
#AREAS: NOV (North West), NES (North East), CEN (Center), SUD (South), SIC (Sicily), SAR (Sardinia)
Cement <- read.csv("Cement.csv", sep = ";")   # monthly cement demand by area (course dataset)
View(Cement)
#Creating Time Series
tsNOV <- ts(Cement[3], frequency = 12, start = 1996)  #North West
tsNES <- ts(Cement[4], frequency = 12, start = 1996)  #North East
tsCEN <- ts(Cement[5], frequency = 12, start = 1996)  #Center
tsSUD <- ts(Cement[6], frequency = 12, start = 1996)  #South
tsSIC <- ts(Cement[7], frequency = 12, start = 1996)  #Sicily
tsSAR <- ts(Cement[8], frequency = 12, start = 1996)  #Sardinia
#Training and Test Sets
#Group 3:
#Training = Jan 1996 to Mar 2003 (87 months)
#Test = Apr 2003 to Dec 2005 (33 months)
#Cross-validation procedure: last 2 years used as test set to evaluate models
trainNOV <- window(tsNOV, end = c(2003, 3))
testNOV  <- window(tsNOV, start = c(2003, 4))
trainNES <- window(tsNES, end = c(2003, 3))
testNES  <- window(tsNES, start = c(2003, 4))
trainCEN <- window(tsCEN, end = c(2003, 3))
testCEN  <- window(tsCEN, start = c(2003, 4))
trainSUD <- window(tsSUD, end = c(2003, 3))
testSUD  <- window(tsSUD, start = c(2003, 4))
trainSIC <- window(tsSIC, end = c(2003, 3))
testSIC  <- window(tsSIC, start = c(2003, 4))
trainSAR <- window(tsSAR, end = c(2003, 3))
testSAR  <- window(tsSAR, start = c(2003, 4))
#Visualizing each ts to capture Trend & Seasonality
ggtsdisplay(tsNOV)
ggtsdisplay(tsNES)
ggtsdisplay(tsCEN)
ggtsdisplay(tsSUD)
ggtsdisplay(tsSIC)
ggtsdisplay(tsSAR)
#All ts possess Trend & Seasonality, let’s remove them through Differentiation
diffT_NOV  <- diff(tsNOV, lag = 1, differences = 1)
diffTS_NOV <- diff(diffT_NOV, lag = 12, differences = 1)
ggtsdisplay(diffTS_NOV)
#Result: ACF cuts at lag 1 + lag 12, PACF decays -> MA(1)(1)12
diffT_NES  <- diff(tsNES, lag = 1, differences = 1)
diffTS_NES <- diff(diffT_NES, lag = 12, differences = 1)
ggtsdisplay(diffTS_NES)
#Result: ACF cuts at lag 1, PACF decays -> MA(1)(1)12
diffT_CEN  <- diff(tsCEN, lag = 1, differences = 1)
diffTS_CEN <- diff(diffT_CEN, lag = 12, differences = 1)
ggtsdisplay(diffTS_CEN)
#Result: ACF cuts at lag 1, PACF decays -> MA(1)(1)12
diffT_SUD  <- diff(tsSUD, lag = 1, differences = 1)
diffTS_SUD <- diff(diffT_SUD, lag = 12, differences = 1)
ggtsdisplay(diffTS_SUD)
#Result: ACF and PACF both show multiple bars outside bands
#Pattern is less clear, let’s apply auto.arima to let algorithm decide best specification
diffT_SIC  <- diff(tsSIC, lag = 1, differences = 1)
diffTS_SIC <- diff(diffT_SIC, lag = 12, differences = 1)
ggtsdisplay(diffTS_SIC)
#Result: almost all bars inside bands, therefore a classic MA(1)(1)12
diffT_SAR  <- diff(tsSAR, lag = 1, differences = 1)
diffTS_SAR <- diff(diffT_SAR, lag = 12, differences = 1)
ggtsdisplay(diffTS_SAR)
#Result: ACF cuts at lag 1, PACF decays -> MA(1)(1)12

#Model Fitting - ARIMA
#NOV — ARIMA(0,1,1)(0,1,1)12
modelNOV <- arima(trainNOV, order = c(0,1,1),seasonal = list(order = c(0,1,1), period = 12))
#NES — ARIMA(0,1,1)(0,1,1)12
modelNES <- arima(trainNES, order = c(0,1,1),seasonal = list(order = c(0,1,1), period = 12))
#CEN — ARIMA(0,1,1)(0,1,1)12
modelCEN <- arima(trainCEN, order = c(0,1,1),seasonal = list(order = c(0,1,1), period = 12))
#SUD — auto.arima selects best specification based on AIC
#Result: ARIMA(1,1,0)(0,1,1)12 with drift
modelSUD <- auto.arima(trainSUD)
#SIC — ARIMA(0,1,1)(0,1,1)12
modelSIC <- arima(trainSIC, order = c(0,1,1),seasonal = list(order = c(0,1,1), period = 12))
#SAR — ARIMA(0,1,1)(0,1,1)12
modelSAR <- arima(trainSAR, order = c(0,1,1), seasonal = list(order = c(0,1,1), period = 12))
#Coefficient Significance Test
coeftest(modelNOV)  #ma1 ***, sma1 * —> both significant
coeftest(modelNES)  #ma1 ***, sma1 *** —> both significant
coeftest(modelCEN)  #ma1 ***, sma1 *** —> both significant
coeftest(modelSUD)  #ar1 ***, sma1 ***, drift *** —> all significant
coeftest(modelSIC)  #ma1 ***, sma1 *** —> both significant
coeftest(modelSAR)  #ma1 ***, sma1 *** —> both significant
#Forecasting & Accuracy
#h=33: forecast horizon = 33 months (Apr 2003 to Dec 2005 = test set length)
fc_NOV <- forecast(modelNOV, h = 33)
fc_NES <- forecast(modelNES, h = 33)
fc_CEN <- forecast(modelCEN, h = 33)
fc_SUD <- forecast(modelSUD, h = 33)
fc_SIC <- forecast(modelSIC, h = 33)
fc_SAR <- forecast(modelSAR, h = 33)
accuracy(fc_NOV, testNOV)  #Test MAPE: 8.49%
accuracy(fc_NES, testNES)  #Test MAPE: 14.17%
accuracy(fc_CEN, testCEN)  #Test MAPE: 6.67%
accuracy(fc_SUD, testSUD)  #Test MAPE: 5.26%
accuracy(fc_SIC, testSIC)  #Test MAPE: 7.09%
accuracy(fc_SAR, testSAR)  #Test MAPE: 5.88%
#Summary of area-level results:
#Most Accurate: SUD (MAPE: 5.26%) and SAR (MAPE: 5.88%), therefore auto-arima correctly captured SUD structure
#Worst: NES (MAPE: 14.17%), a large gap vs training MAPE (3.71%) suggests a structural change in North East demand after 2003 that the model could not anticipate.
#Aggregation on whole Italy
#Summing the original ts (6) into one total Italy series to then fit a single ARIMA model on the aggregate.
tsItaly <- tsNOV + tsNES + tsCEN + tsSUD + tsSIC + tsSAR
#Training and test sets for total Italy
trainItaly <- window(tsItaly, end = c(2003, 3))
testItaly  <- window(tsItaly, start = c(2003, 4))
ggtsdisplay(tsItaly)
#Result: strong upward trend + clear annual seasonality —> same as individual areas
#Italy Differentiation
diffT_Italy  <- diff(tsItaly, lag = 1, differences = 1)
ggtsdisplay(diffT_Italy)
#Trend removed, seasonality still present
diffTS_Italy <- diff(diffT_Italy, lag = 12, differences = 1)
ggtsdisplay(diffTS_Italy)
#Result: ACF cuts at lag 1 (MA1), PACF decays
#Confirming ARIMA(0,1,1)(0,1,1)12 is appropriate for total Italy as well
#Italy Model
modelItaly <- arima(trainItaly, order = c(0,1,1),seasonal = list(order = c(0,1,1), period = 12))
#Checking coefficient significance
coeftest(modelItaly)
#ma1 ***, sma1 *** —> both highly significant
#Evaluating on test set
fc_Italy <- forecast(modelItaly, h = 33)
accuracy(fc_Italy, testItaly)
#Training MAPE: 3.10%
#Test MAPE: 4.30%
#Result: most accurate approach, due to the lowest test MAPE across all models
#Validating residuals
residuals(modelItaly)
checkresiduals(modelItaly)
#ACF of residuals: bars within confidence bands, hence white noise is confirmed
#Histogram: approximately normal distribution centered on zero
#Final Forecast (2006 & 2007)
#Refitting model on full dataset (all 120 months from 1996-2005) to maximize information before generating the 2006-2007 forecast
#h=24: 24 months ahead (Jan 2006 to Dec 2007)
modelItaly_final <- arima(tsItaly, order = c(0,1,1),seasonal = list(order = c(0,1,1), period = 12))
fc_final <- forecast(modelItaly_final, h = 24)
#View the forecast table to see month-by-month point estimates
fc_final
#Plot the final forecast
autoplot(fc_final)

#Bottom-up: sum of 6 regional forecasts
bottomup_Italy <- fc_NOV$mean + fc_NES$mean + fc_CEN$mean + fc_SUD$mean + fc_SIC$mean + fc_SAR$mean
bottomup_ts <- ts(bottomup_Italy, start = c(2003, 4), frequency = 12)

#Comparison
accuracy(bottomup_ts, testItaly)  #Test MAPE: 4.95%
accuracy(fc_Italy, testItaly)     #Test MAPE: 4.30%