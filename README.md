# Statistical Learning for Nonlinear Systems

### A Comparative Study of Surrogate Models

An independent research project investigating statistical surrogate modelling, uncertainty quantification and global sensitivity analysis using MATLAB.

**Author:** Chandrae Roy  
**Academic background:** M.Sc. Data Science, TU Dortmund University  
**Project date:** November 2026

## Overview

This project investigates three statistical learning approaches for approximating nonlinear systems:

- Quadratic Polynomial Regression
- Polynomial Chaos Expansion (PCE)
- Gaussian Process Regression (GPR)

The Ishigami function serves as a controlled nonlinear benchmark with analytical reference moments and sensitivity indices.

The study evaluates predictive accuracy, uncertainty propagation, statistical interpretability and numerical reproducibility.

## Technical Report

[Read the complete technical report (PDF)](report/Surrogate_Modelling_Technical_Report.pdf)

The report includes mathematical foundations, experimental methodology, numerical results, scientific visualizations, limitations and academic references.

## Experimental Configuration

| Parameter | Configuration |
|---|---|
| Benchmark | Ishigami function |
| Input dimensions | 3 |
| Training samples | 200 |
| Independent test samples | 2,000 |
| Monte Carlo samples | 10,000 |
| Polynomial regression degree | 2 |
| PCE degree | 5 |
| PCE basis functions | 56 |
| GPR kernel | ARD squared exponential |
| Environment | MATLAB R2026b |

## Predictive Performance

| Model | RMSE | MAE | R² |
|---|---:|---:|---:|
| Polynomial Regression | 3.4847 | 2.7895 | 0.0996 |
| Polynomial Chaos Expansion | 2.0261 | 1.4648 | 0.6956 |
| Gaussian Process Regression | **0.3731** | **0.1787** | **0.9897** |

![Prediction Accuracy](figures/01_prediction_accuracy.png)

![Model Performance](figures/02_model_performance.png)

Gaussian Process Regression achieved the highest predictive accuracy among the evaluated model configurations.

## Residual Analysis

![Residual Distributions](figures/03_residual_distributions.png)

The Gaussian Process model produces residuals that are substantially more concentrated around zero than those of the polynomial models.

## Uncertainty Quantification

A separate Monte Carlo experiment with 10,000 input samples evaluates the propagated output distributions.

| Model | Mean | Variance |
|---|---:|---:|
| Reference | 3.4939 | 13.4300 |
| Polynomial Regression | 3.4685 | 5.8883 |
| PCE | 3.2884 | 14.3430 |
| GPR | 3.5068 | 13.1510 |

![Uncertainty Propagation](figures/04_uncertainty_propagation.png)

The results demonstrate that accurate mean estimation does not necessarily imply accurate uncertainty representation.

GPR uncertainty propagation uses the predictive mean rather than the full posterior predictive distribution.

## Global Sensitivity Analysis

First-order and total-order Sobol indices are calculated directly from the orthonormal PCE coefficients.

| Input | PCE First | Analytical First | PCE Total | Analytical Total |
|---|---:|---:|---:|---:|
| X1 | 0.2669 | 0.3139 | 0.5643 | 0.5576 |
| X2 | 0.4086 | 0.4424 | 0.4763 | 0.4424 |
| X3 | 0.0086 | 0.0000 | 0.2982 | 0.2437 |

![Sobol Sensitivity Analysis](figures/05_sobol_sensitivity.png)

The fitted PCE recovers the principal sensitivity patterns, including the interaction-driven contribution of X3.

## Gaussian Process Predictive Uncertainty

| Diagnostic | Result |
|---|---:|
| Nominal prediction interval coverage | 95.00% |
| Empirical coverage | 93.10% |
| Mean interval width | 0.7706 |

![Gaussian Process Prediction Intervals](figures/06_gp_prediction_intervals.png)

The observed coverage indicates slight undercoverage relative to the nominal level.

## Numerical Validation

All ten automated numerical validation tests passed:

- Ishigami function evaluation
- Polynomial basis dimensions
- Legendre polynomial values
- Legendre basis orthonormality
- PCE basis dimensions
- Multi-index construction
- Simulation data integrity
- Prediction integrity
- Sobol index consistency
- GPR prediction interval consistency

## Reproducibility

### Requirements

- MATLAB R2026b
- Statistics and Machine Learning Toolbox

### Execution

Open the repository folder in MATLAB and execute:

`run_all`

The master script regenerates the simulation data, trains all three models, performs sensitivity and uncertainty analyses, exports scientific figures and executes the numerical validation tests.

The complete workflow was successfully reproduced after restarting MATLAB.

## Key Findings

- GPR provides the strongest predictive performance in this experiment.
- PCE provides interpretable coefficient-based statistical moments and sensitivity indices.
- Quadratic regression substantially underestimates propagated output variance.
- Predictive accuracy, uncertainty representation and interpretability are complementary model assessment criteria.

## Limitations and Future Work

The experiment considers one benchmark, one training sample size and selected model configurations. The polynomial models differ in degree, preventing an isolated comparison of basis orthogonality.

Future investigations could examine polynomial degree selection, sparse PCE, Bayesian coefficient estimation, alternative GP kernels and computationally expensive physical systems.

## Technologies and Methods

MATLAB · Statistical Learning · Numerical Linear Algebra · Polynomial Chaos Expansion · Gaussian Processes · Monte Carlo Simulation · Sobol Sensitivity Analysis · Uncertainty Quantification · Numerical Testing · LaTeX

## References

- Ishigami and Homma (1990). An importance quantification technique in uncertainty analysis for computer models.
- Xiu and Karniadakis (2002). The Wiener–Askey polynomial chaos for stochastic differential equations.
- Sudret (2008). Global sensitivity analysis using polynomial chaos expansions.
- Rasmussen and Williams (2006). Gaussian Processes for Machine Learning.
- Sobol (2001). Global sensitivity indices for nonlinear mathematical models and their Monte Carlo estimates.

---

Independent academic learning and research portfolio project.
