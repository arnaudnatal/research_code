*-------------------------
cls
*Arnaud NATAL
*arnaud.natal@u-bordeaux.fr
*August 8, 2024
*-----
gl link = "ineqmobdebt"
*-----
do"C:\Users\Arnaud\Documents\GitHub\folderanalysis\ineqmobdebt.do"
*-------------------------







****************************************
* Loans level
****************************************
use"loans_v1", clear

replace loanamount=loanamount/1000

ta loanlender year, col

cls
* Lenders
ta lender4 year
ta lender4 year, col nofreq
foreach y in 2010 2016 2020 2026 {
tabstat loanamount if year==`y', stat(mean) by(lender4)
}

cls
* Reason
ta reason_cat year
ta reason_cat year, col nofreq
foreach y in 2010 2016 2020 2026 {
tabstat loanamount if year==`y', stat(mean) by(reason_cat)
}



cls
keep if reason_cat==2
fre reason_cat
* Lenders for current expenses
ta lender4 year
ta lender4 year, col nofreq
foreach y in 2010 2016 2020 2026 {
tabstat loanamount if year==`y', stat(mean) by(lender4)
}

****************************************
* END
















****************************************
* Current over time
****************************************
use"panel_v1", clear

*
gen dummy_current=0
replace dummy_current=1 if reason_curr!=. & reason_curr>0

*
bys HHID_panel: egen s_dummy_current=sum(dummy_current)

*
preserve
keep HHID_panel s_dummy_current nbwave
duplicates drop
ta s_dummy_current nbwave
ta s_dummy_current nbwave, col nofreq
restore

****************************************
* END










****************************************
* Box plot
****************************************
use"panel_v1", clear

*
tabstat dsr, stat(p5 q p95 mean) by(time)

*
local var dsr
local cat time
*
bys `cat': egen med=median(`var')
bys `cat': egen lqt=pctile(`var'), p(25)
bys `cat': egen uqt=pctile(`var'), p(75)
bys `cat': egen iqr=iqr(`var')
bys `cat': egen mean = mean(`var')
gen l=`var' if `var'>=lqt-1.5*iqr
bys `cat': egen ls=min(l)
gen u=`var' if `var'<=uqt+1.5*iqr
bys `cat': egen us=max(u)
bys `cat': egen ls2=pctile(`var'), p(5)
bys `cat': egen us2=pctile(`var'), p(95)

*
bysort `cat': keep if _n==1
*
twoway ///
(rbar med uqt `cat', horizontal fcolor(gs15) lcolor(gs4) barw(.2)) ///
(rbar lqt med `cat', horizontal fcolor(gs15) lcolor(gs4) barw(.2)) ///
(rspike ls2 lqt `cat', horizontal lcolor(gs4) lwidth(thin)) ///
(rspike uqt us2 `cat', horizontal lcolor(gs4) lwidth(thin)) ///
(rcap ls2 ls2 `cat', horizontal lcolor(gs4) lwidth(thin) msize(*1.5)) ///
(rcap us2 us2 `cat', horizontal lcolor(gs4) lwidth(thin) msize(*1.5)) ///
(scatter `cat' mean, msymbol(X) msize(*1) mcolor(black)) ///
, ///
legend(off) ///
ylabel(1/4, valuelabel angle(0) nogrid notick) ///
xtitle("Debt service ratio (per cent)") xlabel() ///
ytitle("") ///
note("{it:Note:} Boxes represent the interquartile range (25th-75th percentiles), horizontal lines within boxes indicate medians," "and whiskers extend to the 5th and 95th percentiles. Crosses represent the means.", size(vsmall)) ///
name(boxinc, replace)
drop med lqt uqt iqr mean l ls u us ls2 us2
*
graph export "graph/boxplot.png", as(png) replace

****************************************
* END












****************************************
* Density
****************************************
use"panel_v1", clear

local var balancereason_curr

*
tabstat `var', stat(mean p50 p75 p90 p95 p99 max) by(time)

*
twoway ///
(kdensity `var' if year==2010 & `var'<200) ///
(kdensity `var' if year==2016 & `var'<200) ///
(kdensity `var' if year==2020 & `var'<200) ///
(kdensity `var' if year==2026 & `var'<200) ///
, xtitle("`var'") xlabel(0(20)140) ///
ytitle("Density") ///
legend(order(1 "2010" 2 "2016-17" 3 "2020-21" 4 "2026") pos(6) col(4)) ///
name(density, replace)
*
graph export "graph/density.png", as(png) replace

****************************************
* END
























****************************************
* Decile
****************************************
use"panel_v1", clear

local var balance

*
foreach i in 2010 2016 2020 2026 {
xtile `var'`i'=`var' if year==`i', n(10)
}
gen group=.
foreach i in 2010 2016 2020 2026 {
replace group=`var'`i' if year==`i'
drop `var'`i' 
}

collapse (sum) `var', by(year group)
bysort year: egen tot`var'=sum(`var')
gen share=`var'*100/tot`var'
drop `var' tot`var'

twoway ///
(connected share group if year==2010) ///
(connected share group if year==2016) ///
(connected share group if year==2020) ///
(connected share group if year==2026) ///
, title("Share of total balance by decile") ///
ytitle("Percent") ylabel(0(5)45) ///
xtitle("Decile of balance") xlabel(1(1)10) ///
legend(order(1 "2010" 2 "2016-17" 3 "2020-21" 4 "2025-26") pos(6) col(4)) name(inc, replace)
graph export "graph/decile.png", as(png) replace

****************************************
* END




















****************************************
* Lorenz
****************************************
use"panel_v1", clear

keep HHID_panel year balance
reshape wide balance, i(HHID_panel) j(year)
lorenz estimate balance2010 balance2016 balance2020 balance2026, gini
lorenz estimate balance2010 balance2016 balance2020 balance2026, gini nose
lorenz graph, overlay ///
xtitle("Population percentage") ytitle("Cumulative balance proportion") ///
legend(order(2 "2010" 3 "2016-17" 4 "2020-21" 5 "2026") col(4) pos(6))
graph export "graph/lorenz.png", as(png) replace

****************************************
* END











****************************************
* Theil, rapport iqr
****************************************
use"panel_v1", clear

keep HHID_panel year balance
reshape wide balance, i(HHID_panel) j(year)

ineqdeco balance2010
ineqdeco balance2016
ineqdeco balance2020
ineqdeco balance2026


****************************************
* END











****************************************
* Ineq
****************************************
import excel "stat.xlsx", sheet("ineq") firstrow clear
dropmiss, force

* Gini
twoway (connected gini year), ///
ylabel(0(.1).6) ytitle("") ///
xtitle("") title("Gini") name(gini, replace)

* ge-1
twoway (connected ge_1 year), ///
ylabel(0(1)5) ytitle("") ///
xtitle("") title("GE(-1)") name(ge_1, replace)

* ge0
twoway (connected ge0 year), ///
ylabel(0(.1).7) ytitle("") ///
xtitle("") title("GE(0)") name(ge0, replace)

* ge1
twoway (connected ge1 year), ///
ylabel(0(.1).7) ytitle("") ///
xtitle("") title("GE(1)") name(ge1, replace)

* ge2
twoway (connected ge2 year), ///
ylabel(0(.2)2) ytitle("") ///
xtitle("") title("GE(2)") name(ge2, replace)

* p90/p10
twoway (connected p90p10 year), ///
ylabel(0(5)30) ytitle("") ///
xtitle("") title("p90/p10") name(p90p10, replace)

* p90/p50
twoway (connected p90p50 year), ///
ylabel(0(.5)4) ytitle("") ///
xtitle("") title("p90/p50") name(p90p50, replace)

* p75/p25
twoway (connected p75p25 year), ///
ylabel(0(.5)5) ytitle("") ///
xtitle("") title("p75/p25") name(p75p25, replace)

*
graph combine gini ge_1 ge0 ge1 ge2, col(3)
graph export "graph/index.png", as(png) replace

****************************************
* END






















****************************************
* CV by individual
****************************************
use"panel_v1", clear

bys HHID_panel: gen n=_N
keep if n==4
drop n


collapse (mean) mean_dsr=dsr (sd) sd_dsr=dsr, by(HHID_panel)
gen cv_dsr=sd_dsr/mean_dsr

ta cv_dsr

graph box cv_dsr


****************************************
* END



