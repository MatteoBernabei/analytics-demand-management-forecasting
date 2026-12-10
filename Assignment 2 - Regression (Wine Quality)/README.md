# Assignment 2 – Multiple Linear Regression (`Wine Quality`)

- **Course:** Analytics for Demand Management and Forecasting  
- **Institution:** POLIMI Graduate School of Management  
- **Academic Year:** 2025–2026  
- **Group 3:** Matteo Bernabei, Mayra, Nadezhda, Leonardo  

## Course Overview

*Analytics for Demand Management and Forecasting* (POLIMI Graduate School of Management) focuses on quantitative demand analysis, time series decomposition, explanatory regression modeling, and seasonal forecasting methods (ARIMA) in R to support supply chain and operations planning.

## Assignment Brief

Build and compare multiple linear regression models in R to explain sensory quality in Portuguese Vinho Verde red and white wines from 11 physicochemical variables, using a group-specific random sample (`set.seed(111)`, 800 red and 1,200 white), stepwise variable selection, residual diagnostics, and cross-model comparison.

## Overview

Multiple linear regression modeling of sensory wine quality (0–10 scale) from 11 physicochemical properties for Portuguese Vinho Verde red and white wines.

## What We Did

- Sampled 800 red wine and 1,200 white wine observations reproducibly using Group 3's seed (`set.seed(111)`).
- Explored pairwise relationships and correlations via scatterplot matrices (`GGally::ggpairs`).
- Built separate linear regression models (`lm`) for white and red wines using forward stepwise selection, retaining predictors only when statistically significant, improving Adjusted $R^2$, and avoiding severe multicollinearity:
  - **White wines** (Adjusted $R^2 = 0.2476$): `alcohol`, `volatile.acidity`, `total.sulfur.dioxide`, `fixed.acidity`.
  - **Red wines** (Adjusted $R^2 = 0.3003$): `alcohol`, `volatile.acidity`, `sulphates`, `total.sulfur.dioxide`.
- Validated both models via residual diagnostics (`checkresiduals()`) and compared similarities, enological differences, and limitations. Exported key diagnostic plots are stored in `figures/`.

## My Role & Tools

- **My role:** I wrote and executed the R script and built the presentation; the group collaborated on the analysis and interpretation of the results.
- **Tools:** R `4.5.3`, `fpp2` (`2.5.1`), `GGally` (`2.4.0`).

## How to Run

Ensure `winequality-red.csv` and `winequality-white.csv` are in the working directory, then run from inside this folder:
```bash
Rscript assignment2_wine_quality.R
```

## Links & Data Notes

- **GitHub (code, data & figures):** [Assignment 2 — GitHub](https://github.com/MatteoBernabei/analytics-demand-management-forecasting/tree/main/Assignment%202%20-%20Regression%20(Wine%20Quality))
- **Presentation (PDF, view-only on Google Drive):** [Presentation - Analytics Assignment 2 (Wine Quality).pdf](https://drive.google.com/file/d/1iDYRO8NPTJgI_wafhN4p0QOCnA094lJL/view?usp=drivesdk)
- **Data source:** P. Cortez, A. Cerdeira, F. Almeida, T. Matos, J. Reis (2009), *Modeling wine preferences by data mining from physicochemical properties*, Decision Support Systems — [UCI Machine Learning Repository](https://archive.ics.uci.edu/dataset/186/wine+quality).

## License

- **Code:** [MIT License](../LICENSE)
- **Presentation (PDF on Drive):** [CC BY-NC-ND 4.0](https://creativecommons.org/licenses/by-nc-nd/4.0/)
- **Dataset:** retains its original UCI / authors' license and citation terms.
