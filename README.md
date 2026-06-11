# Monetary Policy and First-Time Homeowner Affordability

## 📊 Executive Summary
This senior seminar capstone paper examines the short-run transmission of Federal Reserve monetary policy shocks onto U.S. housing prices and their subsequent impact on entry-level buyers. Utilizing high-frequency monthly macroeconomic data from FRED, this project constructs a first-differenced Ordinary Least Squares (OLS) time-series model to measure how interest rate shifts influence the Case-Shiller House Price Index (HPI).

## 🛠️ Tech Stack & Econometric Methods
- **Software Engine:** Stata
- **Time-Series Transformations:** Applied first-differencing to variables to eliminate non-stationary trends and prevent spurious regression results.
- **Lag Identification:** Conducted correlogram and partial autocorrelation (PACF) diagnostics to pinpoint optimal lag structures across monetary policy channels.
- **Multicollinearity Checks:** Evaluated baseline models via correlation matrices, systematically dropping highly collinear variables (e.g., population and unadjusted indexes) to preserve coefficient stability.

## 🔑 Key Empirical Conclusions
- **Mortgage Rate Dominance:** High-frequency changes in the 30-year fixed mortgage rate act as the primary short-run driver of immediate monthly shifts in housing prices, reflecting high sensitivity among financed buyers.
- **Policy Transmission Lags:** The contemporaneous Federal Funds Rate change proved statistically insignificant in the short run, highlighting a delayed transmission window through credit markets.
- **The Momentum Effect:** A massive lagged dependent variable coefficient (0.920) indicates overwhelming price momentum, confirming that the housing market undergoes highly gradual structural adjustments rather than immediate corrections.
- **The "Lock-In" Constraint:** Findings suggest that aggressive rate tightening cycles introduce supply-side friction (the lock-in effect), where existing homeowners delay listing their properties, preserving price baselines despite reduced buyer demand.

## 📁 Repository Structure
- `Gen Do-File.do`: Complete Stata script containing data transformation, Dickey-Fuller unit-root testing, correlation matrices, and final OLS regression specifications.
- `Tristan combined.dta`: Cleaned time-series dataset compiled from Federal Reserve Economic Data (FRED).
- `Monetary Policy Research Paper.pdf`: Finalized senior thesis detailing structural framework, literature reviews, and policy implications.
- `Presentation Slides.pdf`: Companion presentation outlining data trends, methodology flowcharts, and project takeaways.
