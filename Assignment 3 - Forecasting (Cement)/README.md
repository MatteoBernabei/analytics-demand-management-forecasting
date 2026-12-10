# Assignment 3 – Demand Forecasting (`Cement`)

- **Course:** Analytics for Demand Management and Forecasting  
- **Institution:** POLIMI Graduate School of Management  
- **Academic Year:** 2025–2026  
- **Group 3:** Matteo Bernabei, Mayra, Nadezhda, Leonardo  

## Course Overview

*Analytics for Demand Management and Forecasting* (POLIMI Graduate School of Management) focuses on quantitative demand analysis, time series decomposition, explanatory regression modeling, and seasonal forecasting methods (ARIMA) in R to support supply chain and operations planning.

## Assignment Brief

Forecast total Italian monthly cement demand for 2006–2007 (24 months) from a 1996–2005 regional dataset across six macro-areas (`NOV`, `NES`, `CEN`, `SUD`, `SIC`, `SAR`), using a group-specific train/test split (training through March 2003), seasonal ARIMA modeling, and a quantitative accuracy comparison between bottom-up regional forecasts and an aggregate national model.

## Overview

Seasonal ARIMA forecasting of monthly Italian cement demand across six macro-areas — North West (`NOV`), North East (`NES`), Center (`CEN`), South (`SUD`), Sicily (`SIC`), and Sardinia (`SAR`) — from 1996 to 2005, to forecast total Italian demand for 2006–2007 (24 months).

## What We Did

- Split each regional series and the aggregated total Italy series into training (Jan 1996 – Mar 2003, 87 months) and test (Apr 2003 – Dec 2005, 33 months) sets.
- Applied first-order and seasonal (lag 12) differencing to remove trend and multiplicative seasonality, inspecting ACF/PACF plots (`ggtsdisplay`).
- Fitted seasonal `ARIMA(0,1,1)(0,1,1)[12]` models for `NOV`, `NES`, `CEN`, `SIC`, `SAR`, and total `Italy`, and used `auto.arima` for `SUD` (`ARIMA(1,1,0)(0,1,1)[12]` with drift), checking coefficient significance with `lmtest::coeftest()`.
- Compared the **bottom-up** sum of the six regional forecasts (Test MAPE: `4.95%`) against the **aggregated** total Italy model (Test MAPE: `4.30%`), selecting the aggregated model and refitting it on all 120 months to forecast 2006–2007.

## My Role & Tools

- **My role:** I wrote and executed the R script and built the presentation; the group collaborated on the analysis and interpretation of the results.
- **Tools:** R `4.5.3`, `fpp2` (`2.5.1`), `lmtest` (`0.9.40`).

## How to Run

Because `Cement.csv` is a course-provided dataset, it is **not** included in this repository (excluded via `.gitignore`). To run the script:
1. Obtain the dataset from the course and save it as `Cement.csv` (semicolon-separated) inside this folder next to `assignment3_cement.R`.
2. Run from inside this folder:
```bash
Rscript assignment3_cement.R
```

## Links & Data Notes

- **GitHub (code only):** [Assignment 3 — GitHub](https://github.com/MatteoBernabei/analytics-demand-management-forecasting/tree/main/Assignment%203%20-%20Forecasting%20(Cement))
- **Presentation (PDF, view-only on Google Drive):** [Presentation - Analytics Assignment 3 (Cement).pdf](https://drive.google.com/file/d/1UfbxFZPTlAuT1voKzFIWFMK0S49lohcu/view?usp=drivesdk)
- **Data:** provided by the course; excluded from version control.

## License

- **Code:** [MIT License](../LICENSE)
- **Presentation (PDF on Drive):** [CC BY-NC-ND 4.0](https://creativecommons.org/licenses/by-nc-nd/4.0/)
