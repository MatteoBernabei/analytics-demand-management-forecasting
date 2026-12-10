# Assignment 1 – Time Series Analysis (`writing`)

- **Course:** Analytics for Demand Management and Forecasting  
- **Institution:** POLIMI Graduate School of Management  
- **Academic Year:** 2025–2026  
- **Group 3:** Matteo Bernabei, Mayra, Nadezhda, Leonardo  

## Course Overview

*Analytics for Demand Management and Forecasting* (POLIMI Graduate School of Management) focuses on quantitative demand analysis, time series decomposition, explanatory regression modeling, and seasonal forecasting methods (ARIMA) in R to support supply chain and operations planning.

## Assignment Brief

Analyze the `writing` time series (monthly sales of printing and writing paper, 1968–1977) using R: inspect its visual patterns and autocorrelation, compute descriptive statistics, extract the trend, compare additive and multiplicative classical decompositions, validate the remainder component, and export the selected decomposition.

## Overview

Exploratory time series analysis and classical decomposition of the `writing` dataset (monthly sales of printing and writing paper from 1968 to 1977, 120 observations, frequency = 12).

## What We Did

- Inspected the series visually (`autoplot`) and via autocorrelation (`ggAcf`, `lag.max = 48`), identifying an upward trend, strong annual seasonality (repeating yearly drops), and increasing variance over time.
- Computed descriptive statistics (mean, median, variance, standard deviation) and extracted the trend using a 12-month centered moving average (`ma(writing, 12, centre = TRUE)`).
- Applied and compared multiplicative and additive classical decompositions (`decompose()`), selecting the **multiplicative** specification because seasonal amplitude grows proportionally with the series level.
- Validated both decompositions by checking the ACF of the remainder component (white-noise behavior) and exported the multiplicative components to `decomposition_writing.csv`.

## My Role & Tools

- **My role:** I wrote and executed the R script and built the presentation; the group collaborated on the analysis and interpretation of the results.
- **Tools:** R `4.5.3`, `fpp2` (`2.5.1`). Also loaded by the script: `GGally`, `factoextra`, `readxl`.

## How to Run

From inside this folder:
```bash
Rscript assignment1_writing.R
```
Running the script generates/overwrites `decomposition_writing.csv` in the same directory.

## Links & Data Notes

- **GitHub (code & output CSV):** [Assignment 1 — GitHub](https://github.com/MatteoBernabei/analytics-demand-management-forecasting/tree/main/Assignment%201%20-%20Time%20Series%20(Writing))
- **Presentation (PDF, view-only on Google Drive):** [Presentation - Analytics Assignment 1 (Writing).pdf](https://drive.google.com/file/d/1FJT-yxg7BVPpy2CTaS1j5kmDZUMv9uEM/view?usp=drivesdk)
- **Data:** `writing` is included directly in the `fpp2` R package.

## License

- **Code:** [MIT License](../LICENSE)
- **Presentation (PDF on Drive):** [CC BY-NC-ND 4.0](https://creativecommons.org/licenses/by-nc-nd/4.0/)
