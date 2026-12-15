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
* Growth rate of income and wealth by caste
****************************************
use"panel_v1", clear

gen balance_se=balance
gen balance_iqr=balance

collapse (mean) balance (semean) balance_se (iqr) balance_iqr, by(caste year)

* 95 CI
gen balance_lb=balance-(balance_se*1.96)
gen balance_ub=balance+(balance_se*1.96)

*
twoway ///
(connected balance year if caste==1, color(ply1)) ///
(rarea balance_ub balance_lb year if caste==1, color(ply1%10)) ///
(connected balance year if caste==2, color(plr1)) ///
(rarea balance_ub balance_lb year if caste==2, color(plr1%10)) ///
(connected balance year if caste==3, color(plg1)) ///
(rarea balance_ub balance_lb year if caste==3, color(plg1%10)) ///
, title("Average balance per household") ytitle("Rupees") ylabel() ///
xtitle("") xlabel(2010(2)2026) ///
legend(order(1 "Dalits" 3 "Middle castes" 5 "Upper castes") pos(6) col(3)) ///
name(inc, replace)
graph export "graph/mean_caste.png", as(png) replace


****************************************
* END















****************************************
* Quintiles of income by caste
****************************************
use"panel_v1", clear

foreach i in 2010 2016 2020 2026 {
xtile q_dsr_`i'=dsr if year==`i', n(5)
}

gen q_dsr=.
foreach i in 2010 2016 2020 2026 {
replace q_dsr=q_dsr_`i' if year==`i'
drop q_dsr_`i'
}


*** 
ta q_dsr caste if year==2010, row nofreq chi2
ta q_dsr caste if year==2016, row nofreq chi2
ta q_dsr caste if year==2020, row nofreq chi2
ta q_dsr caste if year==2026, row nofreq chi2

****************************************
* END












****************************************
* Ineq decomposition
****************************************

********** Stat
use"panel_v1", clear
cls
* 2010
ineqdeco dsr if year==2010, by(caste)

cls
* 2016
ineqdeco dsr if year==2016, by(caste)

cls
* 2020
ineqdeco dsr if year==2020, by(caste)

cls
* 2026
ineqdeco dsr if year==2026, by(caste)



****************************************
* END
