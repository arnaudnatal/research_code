*-------------------------
cls
*Arnaud NATAL
*arnaud.natal@u-bordeaux.fr
*August 8, 2024
*-----
gl link = "inequalities"
*Desc
*-----
*do "https://raw.githubusercontent.com/arnaudnatal/folderanalysis/main/$link.do"
*do"C:\Users\Arnaud\Documents\GitHub\folderanalysis\inequalities.do"
*cd"C:\Users\anatal\Documents\Ongoing_Inequalities\Analysis"
cd"C:\Users\Arnaud\Documents\MEGA\Research\Ongoing_Inequalities\Analysis"
*-------------------------











****************************************
* Box plot
****************************************

********** Income
use"panel_v1", clear

*
tabstat day_tot_income_pc_ppp, stat(p5 q p95 mean) by(time)

*
local var day_tot_income_pc_ppp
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
xtitle("Daily income per capita (PPP$)") xlabel() ///
ytitle("") ///
note("{it:Note:} Boxes represent the interquartile range (25th-75th percentiles), horizontal lines within boxes indicate medians," "and whiskers extend to the 5th and 95th percentiles. Crosses represent the means.", size(vsmall)) ///
name(boxinc, replace)
drop med lqt uqt iqr mean l ls u us ls2 us2

graph export "graph/boxplot.png", as(png) replace

/*
********** Wealth
use"panel_v1", clear

*
tabstat tot_weal, stat(p5 q p95 mean) by(time)

*
local var tot_weal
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
xtitle("Wealth") xlabel() ///
ytitle("") ///
note("{it:Note:} Boxes represent the interquartile range (25th-75th percentiles), horizontal lines within boxes indicate medians," "and whiskers extend to the 5th and 95th percentiles. Crosses represent the means.", size(vsmall)) ///
name(boxwea, replace)
drop med lqt uqt iqr mean l ls u us ls2 us2
*/

****************************************
* END












****************************************
* Density
****************************************
use"panel_v1", clear

*
rename day_tot_income_pc_ppp income_ppp

*
tabstat income_ppp, stat(mean p50 p75 p90 p95 p99 max) by(time)

*
twoway ///
(kdensity income_ppp if year==2010 & income_ppp<30, xline(3 4.2)) ///
(kdensity income_ppp if year==2016 & income_ppp<30) ///
(kdensity income_ppp if year==2020 & income_ppp<30) ///
(kdensity income_ppp if year==2026 & income_ppp<30) ///
, xtitle("Daily income per capita (PPP$)") xlabel(0(3)30) ///
ytitle("Density") ///
legend(order(1 "2010" 2 "2016-17" 3 "2020-21" 4 "2026") pos(6) col(4)) ///
note("{it:Note:} Poverty threshold at 3 PPP$ and 4.2 PPP$") ///
name(density, replace)
*
graph export "graph/density.png", as(png) replace

****************************************
* END
























****************************************
* Decile
****************************************

***** Income
use"panel_v1", clear

local var month_tot_income_pc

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
, title("Share of total income by decile") ///
ytitle("Percent") ylabel(0(5)35) ///
xtitle("Decile of income") xlabel(1(1)10) ///
legend(order(1 "2010" 2 "2016-17" 3 "2020-21" 4 "2025-26") pos(6) col(4)) name(inc, replace)
graph export "graph/decile.png", as(png) replace

/*
***** Wealth
use"panel_v1", clear

local var tot_weal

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
, title("Share of total wealth by decile") ///
ytitle("Percent") ylabel(0(5)55) ///
xtitle("Decile of wealth") xlabel(1(1)10) ///
legend(order(1 "2010" 2 "2016-17" 3 "2020-21" 4 "2025-26") pos(6) col(4)) name(weal, replace)
*/

****************************************
* END




















****************************************
* Lorenz
****************************************

***** Income
use"panel_v1", clear

keep HHID_panel year day_tot_income_pc_ppp
rename day_tot_income_pc_ppp income
reshape wide income, i(HHID_panel) j(year)
lorenz estimate income2010 income2016 income2020 income2026, gini
lorenz estimate income2010 income2016 income2020 income2026, gini nose
lorenz graph, overlay ///
xtitle("Population percentage") ytitle("Cumulative income proportion") ///
legend(order(2 "2010" 3 "2016-17" 4 "2020-21" 5 "2026") col(4) pos(6))
graph export "graph/lorenz.png", as(png) replace


/*
***** Wealth
use"panel_v1", clear

keep HHID_panel year tot_weal
reshape wide tot_weal, i(HHID_panel) j(year)
lorenz estimate tot_weal2010 tot_weal2016 tot_weal2020 tot_weal2026, gini
lorenz graph, overlay
*/
****************************************
* END











****************************************
* Theil, rapport iqr
****************************************

***** Income
use"panel_v1", clear

keep HHID_panel year day_tot_income_pc_ppp
rename day_tot_income_pc_ppp income
reshape wide income, i(HHID_panel) j(year)

ineqdeco income2010
ineqdeco income2016
ineqdeco income2020
ineqdeco income2026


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
ylabel(0(.3)1.5) ytitle("") ///
xtitle("") title("GE(-1)") name(ge_1, replace)

* ge0
twoway (connected ge0 year), ///
ylabel(0(.1).6) ytitle("") ///
xtitle("") title("GE(0)") name(ge0, replace)

* ge1
twoway (connected ge1 year), ///
ylabel(0(.1).6) ytitle("") ///
xtitle("") title("GE(1)") name(ge1, replace)

* ge2
twoway (connected ge2 year), ///
ylabel(0(.1).8) ytitle("") ///
xtitle("") title("GE(2)") name(ge2, replace)

* p90/p10
twoway (connected p90p10 year), ///
ylabel(0(2)10) ytitle("") ///
xtitle("") title("p90/p10") name(p90p10, replace)

* p90/p50
twoway (connected p90p50 year), ///
ylabel(0(.5)3) ytitle("") ///
xtitle("") title("p90/p50") name(p90p50, replace)

* p75/p25
twoway (connected p75p25 year), ///
ylabel(0(.5)3) ytitle("") ///
xtitle("") title("p75/p25") name(p75p25, replace)

*
graph combine gini ge_1 ge0 ge1 ge2, col(3)
graph export "graph/index.png", as(png) replace

****************************************
* END























****************************************
* Poverty
****************************************
use"panel_v1", clear

* Variables
gen extpoor=0
replace extpoor=1 if day_tot_income_pc_ppp<3
bys HHID_panel: egen extpoor_HH=sum(extpoor)

gen poor=0
replace poor=1 if day_tot_income_pc_ppp<4.2
bys HHID_panel: egen poor_HH=sum(poor)

bys HHID_panel: gen n=_N


***** Taux de pauvreté
ta extpoor year, col nofreq m
ta poor year, col nofreq m


***** Pauvre combien de fois ?
keep HHID_panel extpoor_HH poor_HH n
duplicates drop
ta extpoor_HH n, col nofreq
ta poor_HH n, col nofreq


****************************************
* END









****************************************
* CV by individual
****************************************
use"panel_v1", clear

bys HHID_panel: gen n=_N
keep if n==4
drop n


collapse (mean) mean_inc=month_tot_income_pc (sd) sd_inc=month_tot_income_pc, by(HHID_panel)
gen cv_inc=sd_inc/mean_inc

ta cv_inc

graph box cv_inc


****************************************
* END



