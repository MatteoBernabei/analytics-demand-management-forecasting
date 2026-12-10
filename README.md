# Analytics for Demand Management and Forecasting – Projects

Three group assignments from the course *Analytics for Demand Management and Forecasting*  
(POLIMI Graduate School of Management, academic year 2025–2026).  
Group 3: Matteo Bernabei, Mayra, Nadezhda, Leonardo.

**My role:** in all three assignments, I wrote and ran the R code and prepared the presentations. The group collaborated on the analysis and interpretation of the results.

| # | Topic | Data | What we did |
|---|-------|------|-------------|
| 1 | [Time Series Analysis](Assignment%201%20-%20Time%20Series%20%28Writing%29) | `writing` (monthly sales of printing and writing paper, 1968–1977, package `fpp2`) | Described the series and its variability (trend, seasonality, growing variance) and decomposed it into its components. |
| 2 | [Regression](Assignment%202%20-%20Regression%20%28Wine%20Quality%29) | Vinho Verde wine quality, red and white ([UCI Machine Learning Repository](https://archive.ics.uci.edu/dataset/186/wine+quality)) | Built multiple linear regression models of quality for red and white wines on a random sample (800 red, 1,200 white; `set.seed(111)`), interpreted coefficients, and compared the two models. |
| 3 | [Forecasting](Assignment%203%20-%20Forecasting%20%28Cement%29) | Monthly Italian cement demand across 6 areas, 1996–2005 (provided by the course) | Compared forecasting approaches (bottom-up sum of regional forecasts vs. aggregate total) with a train/test split (training until March 2003), selected the best model on the test set, and forecast total demand for 2006–2007. |

## Contents

This repository ([GitHub](https://github.com/MatteoBernabei/analytics-demand-management-forecasting)) contains the **R scripts** and shareable datasets, organized into one folder per assignment.  
The final **presentations (PDF)** are not stored here; they are hosted on Google Drive (view-only): [Google Drive — Analytics Presentations](https://drive.google.com/drive/folders/1kR6ALkotLOqoKPL1QsnEwnKJx9kV_3Cj).

## Requirements & How to Run

Developed and tested with **R 4.5.3** (`aarch64-apple-darwin20`) and the following packages:
- `fpp2` (`2.5.1`)
- `GGally` (`2.4.0`)
- `lmtest` (`0.9.40`)
- `factoextra` (`2.0.0`) and `readxl` (`1.4.5`) (loaded by the Assignment 1 script)

To install the required packages in R:
```r
install.packages(c("fpp2", "GGally", "lmtest", "factoextra", "readxl"))
```

To run any assignment script, set your working directory to that assignment's subfolder (so relative `.csv` paths resolve) and run the `.R` file:
```bash
cd "Assignment 1 - Time Series (Writing)"
Rscript assignment1_writing.R
```

## Data Notes

- **`writing`**: built into the R package `fpp2`, so no external file is needed.
- **Wine Quality**: P. Cortez, A. Cerdeira, F. Almeida, T. Matos, J. Reis (2009), *Modeling wine preferences by data mining from physicochemical properties*, Decision Support Systems. Source: [UCI Machine Learning Repository](https://archive.ics.uci.edu/dataset/186/wine+quality).
- **`Cement.csv`**: provided by the course and **not included** in this repository (listed in `.gitignore`). To run Assignment 3, obtain the dataset from the course and place it as `Cement.csv` next to `assignment3_cement.R`.

## License

- **Code (`.R` scripts):** [MIT License](LICENSE).
- **Presentations (PDFs on Google Drive):** [CC BY-NC-ND 4.0](https://creativecommons.org/licenses/by-nc-nd/4.0/) — you may share them with attribution, for non-commercial purposes, and without modifications.
- **Third-party data:** retains its original license and terms.
