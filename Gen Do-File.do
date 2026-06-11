cd "C:\Users\trisd\OneDrive\Desktop\Senior Data" 

use "Tristan combined.dta", clear

// Drop Population for Multicollinearity
*drop POPTHM

// Dependent Variable
rename CSUSHPISA hpi 

// Key Independent Variables
rename DFF ffr 
rename MORTGAGE30US mortgage30yr 

// Control Variables
rename MSPNHSUS medianprice
rename A229RX0 rdpi 
rename UNRATE unrate 
rename HOUST permits 
rename POPTHM pop

label variable hpi "House Price Index"
label variable ffr "Federal Funds Rate"
label variable mortgage30yr "30-Year Mortgage Rate"
label variable medianprice "Median Sales Price"
label variable rdpi "Real Disposable Income"
label variable unrate "Unemployment Rate"
label variable permits "Housing Permits (000s)"
label variable pop "Population"

tsset Time 

corr hpi ffr permits medianprice mortgage30yr CSUSHPINSA HPIPONM226S rdpi unrate

dfuller Time, lags(2) trend regress
dfuller hpi, lags(2) trend regress
dfuller ffr, lags(2) trend regress
dfuller permits, lags(2) trend regress
dfuller medianprice, lags(2) trend regress
dfuller mortgage30yr, lags(2) trend regress
dfuller CSUSHPINSA, lags(2) trend regress
dfuller HPIPONM226S, lags(2) trend regress
dfuller rdpi, lags(2) trend regress
dfuller unrate, lags(2) trend regress

gen diff_hpi = D.hpi
move diff_hpi hpi

gen diff_ffr = D.ffr
move diff_ffr ffr

gen diff_permits = D.permits
move diff_permits permits

gen diff_medianprice = D.medianprice
move diff_medianprice medianprice

gen diff_mortgage30yr = D.mortgage30yr
move diff_mortgage30yr mortgage30yr

gen diff_CSUSHPINSA = D.CSUSHPINSA
move diff_CSUSHPINSA CSUSHPINSA

gen diff_HPIPONM226S = D.HPIPONM226S
move diff_HPIPONM226S HPIPONM226S

gen diff_rdpi = D.rdpi
move diff_rdpi rdpi

gen diff_unrate = D.unrate
move diff_unrate unrate

gen diff_pop = D.pop
move diff_pop pop

*regress hpi ffr permits medianprice mortgage30yr CSUSHPINSA HPIPONM226S rdpi unrate pop 
 
regress diff_hpi diff_ffr diff_permits diff_medianprice diff_mortgage30yr diff_CSUSHPINSA diff_HPIPONM226S diff_rdpi diff_unrate 

* removed HPIPONM226S for multicollinearity
* removed CSUSHPINSA for multicollinearity

corr diff_hpi diff_ffr diff_permits diff_medianprice diff_mortgage30yr diff_CSUSHPINSA diff_HPIPONM226S diff_rdpi diff_unrate diff_pop

corr diff_hpi diff_ffr diff_permits diff_medianprice diff_mortgage30yr diff_rdpi diff_unrate diff_pop

regress diff_hpi diff_ffr diff_permits diff_medianprice diff_mortgage30yr  diff_rdpi diff_unrate diff_pop


corrgram  diff_hpi, lags (12)
corrgram  diff_ffr, lags (12)
corrgram  diff_permits, lags (12)
corrgram  diff_medianprice, lags (12)
corrgram  diff_mortgage30yr, lags (12)
corrgram  diff_rdpi, lags (12)
corrgram  diff_unrate, lags (12)

gen diff_hpiL1 = diff_hpi[_n-1]
gen diff_ffrL1 = diff_ffr[_n-1]
gen diff_rdpiL1 = diff_rdpi[_n-1]

regress diff_hpi diff_ffr diff_permits diff_medianprice diff_mortgage30yr  diff_rdpi diff_unrate diff_pop diff_hpiL1 diff_ffrL1 diff_rdpiL1

summarize hpi ffr permits medianprice mortgage30yr rdpi unrate

summarize diff_hpi diff_ffr diff_mortgage30yr diff_rdpi diff_permits diff_unrate diff_ffrL1 diff_rdpiL1

estat bgodfrey, lags(1)

estat durbinalt

outreg2 using "C:\Users\trisd\OneDrive\Desktop\Senior Data\Empirical Draft.doc", bracket bdec(3) sdec(3) label addstat(Adjusted R-Squared, e(r2_a), F-test, e(F), Prob > F, e(p), Root MSE, e(rmse)) replace adec(3) title (Empirical Doc)

*no way to check for serial correlation

