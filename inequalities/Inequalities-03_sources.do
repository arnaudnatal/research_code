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








/*
****************************************
* Compo income
****************************************
use"panel_v1", clear


* Decile
foreach i in 2010 2016 2020 2026 {
xtile incgrp`i'=month_tot_income_pc if year==`i', n(10)
}
gen incgroup=.
foreach i in 2010 2016 2020 2026 {
replace incgroup=incgrp`i' if year==`i'
drop incgrp`i' 
}
rename month_tot_income_pc income

collapse (mean) s_agrise s_agrica s_casual s_regula s_selfem s_mgnreg s_pensio s_remitt income, by(time incgroup)

gen sum1=s_agrise
gen sum2=sum1+s_agrica
gen sum3=sum2+s_casual
gen sum4=sum3+s_regula
gen sum5=sum4+s_selfem
gen sum6=sum5+s_mgnreg
gen sum7=sum6+s_pensio
gen sum8=sum7+s_remitt

*** Line for appendix
ta income
twoway ///
(connected income incgroup if time==1) ///
(connected income incgroup if time==2) ///
(connected income incgroup if time==3) ///
(connected income incgroup if time==4) ///
, ///
title("Average income") ///
xlabel(1(1)10) xtitle("Decile of income") ///
ylabel() ytitle("Rupees") ///
legend(order(1 "2010" 2 "2016-17" 3 "2020-21" 4 "2025-26") pos(6) col(4)) ///
name(lineinc, replace) scale(1.2)

* By year
twoway ///
(area sum1 incgroup if time==1) ///
(rarea sum1 sum2 incgroup if time==1) ///
(rarea sum2 sum3 incgroup if time==1) ///
(rarea sum3 sum4 incgroup if time==1) ///
(rarea sum4 sum5 incgroup if time==1) ///
(rarea sum5 sum6 incgroup if time==1) ///
(rarea sum6 sum7 incgroup if time==1) ///
(rarea sum7 sum8 incgroup if time==1) ///
, ///
xlabel(1(1)10) xtitle("Decile of income") ///
ylabel(0(10)100) ytitle("Per cent") ///
title("2010") ///
legend(order(1 "Agri self-emp" 2 "Agri casual" 3 "Casual" 4 "Regular" 5 "Self-employed" 6 "MGNREGA" 7 "Pension" 8 "Remittances") pos(6) col(4)) ///
name(compo1, replace)

twoway ///
(area sum1 incgroup if time==2) ///
(rarea sum1 sum2 incgroup if time==2) ///
(rarea sum2 sum3 incgroup if time==2) ///
(rarea sum3 sum4 incgroup if time==2) ///
(rarea sum4 sum5 incgroup if time==2) ///
(rarea sum5 sum6 incgroup if time==2) ///
(rarea sum6 sum7 incgroup if time==2) ///
(rarea sum7 sum8 incgroup if time==2) ///
, ///
xlabel(1(1)10) xtitle("Decile of income") ///
ylabel(0(10)100) ytitle("Per cent") ///
title("2016-17") ///
legend(order(1 "Agri self-emp" 2 "Agri casual" 3 "Casual" 4 "Regular" 5 "Self-employed" 6 "MGNREGA" 7 "Pension" 8 "Remittances") pos(6) col(4)) ///
name(compo2, replace)

twoway ///
(area sum1 incgroup if time==3) ///
(rarea sum1 sum2 incgroup if time==3) ///
(rarea sum2 sum3 incgroup if time==3) ///
(rarea sum3 sum4 incgroup if time==3) ///
(rarea sum4 sum5 incgroup if time==3) ///
(rarea sum5 sum6 incgroup if time==3) ///
(rarea sum6 sum7 incgroup if time==3) ///
(rarea sum7 sum8 incgroup if time==3) ///
, ///
xlabel(1(1)10) xtitle("Decile of income") ///
ylabel(0(10)100) ytitle("Per cent") ///
title("2020-21") ///
legend(order(1 "Agri self-emp" 2 "Agri casual" 3 "Casual" 4 "Regular" 5 "Self-employed" 6 "MGNREGA" 7 "Pension" 8 "Remittances") pos(6) col(4)) ///
name(compo3, replace)

twoway ///
(area sum1 incgroup if time==4) ///
(rarea sum1 sum2 incgroup if time==4) ///
(rarea sum2 sum3 incgroup if time==4) ///
(rarea sum3 sum4 incgroup if time==4) ///
(rarea sum4 sum5 incgroup if time==4) ///
(rarea sum5 sum6 incgroup if time==4) ///
(rarea sum6 sum7 incgroup if time==4) ///
(rarea sum7 sum8 incgroup if time==4) ///
, ///
xlabel(1(1)10) xtitle("Decile of income") ///
ylabel(0(10)100) ytitle("Percent") ///
title("2025-26") ///
legend(order(1 "Agri self-emp" 2 "Agri casual" 3 "Casual" 4 "Regular" 5 "Self-employed" 6 "MGNREGA" 7 "Pension" 8 "Remittances") pos(6) col(4)) ///
name(compo4, replace)


grc1leg compo1 compo2 compo3 compo4, col(2) name(inc, replace)

****************************************
* END
*/


















/*
****************************************
* Compo wealth
****************************************
use"panel_v1", clear

* Decile
foreach i in 2010 2016 2020 2026 {
xtile weagrp`i'=tot_weal if year==`i', n(10)
}
gen weagroup=.
foreach i in 2010 2016 2020 2026 {
replace weagroup=weagrp`i' if year==`i'
drop weagrp`i' 
}
rename tot_wea wealth

collapse (mean) s_hous s_live s_good s_land s_gold s_savi wealth, by(time weagroup)

gen sum1=s_hous
gen sum2=sum1+s_live
gen sum3=sum2+s_good
gen sum4=sum3+s_land
gen sum5=sum4+s_gold
gen sum6=sum5+s_savi

*** Line for appendix
ta wealth
twoway ///
(connected wealth weagroup if time==1) ///
(connected wealth weagroup if time==2) ///
(connected wealth weagroup if time==3) ///
(connected wealth weagroup if time==4) ///
, ///
title("Average wealth") ///
xlabel(1(1)10) xtitle("Decile of wealth") ///
ylabel(0(2000)12000) ytitle("1k rupees") ///
legend(order(1 "2010" 2 "2016-17" 3 "2020-21" 4 "2025-26") pos(6) col(2)) ///
name(lineass, replace) scale(1.2)


* By year
twoway ///
(area sum1 weagroup if time==1) ///
(rarea sum1 sum2 weagroup if time==1) ///
(rarea sum2 sum3 weagroup if time==1) ///
(rarea sum3 sum4 weagroup if time==1) ///
(rarea sum4 sum5 weagroup if time==1) ///
(rarea sum5 sum6 weagroup if time==1) ///
, ///
xlabel(1(1)10) xtitle("Decile of wealth") ///
ylabel(0(10)100) ytitle("Percent") ///
title("2010") ///
legend(order(1 "House" 2 "Livestock" 3 "Durable goods" 4 "Land" 5 "Gold" 6 "Saving") pos(6) col(3)) ///
name(compo1, replace)

twoway ///
(area sum1 weagroup if time==2) ///
(rarea sum1 sum2 weagroup if time==2) ///
(rarea sum2 sum3 weagroup if time==2) ///
(rarea sum3 sum4 weagroup if time==2) ///
(rarea sum4 sum5 weagroup if time==2) ///
(rarea sum5 sum6 weagroup if time==2) ///
, ///
xlabel(1(1)10) xtitle("Decile of wealth") ///
ylabel(0(10)100) ytitle("Percent") ///
title("2016-17") ///
legend(order(1 "House" 2 "Livestock" 3 "Durable goods" 4 "Land" 5 "Gold" 6 "Saving") pos(6) col(3)) ///
name(compo2, replace)

twoway ///
(area sum1 weagroup if time==3) ///
(rarea sum1 sum2 weagroup if time==3) ///
(rarea sum2 sum3 weagroup if time==3) ///
(rarea sum3 sum4 weagroup if time==3) ///
(rarea sum4 sum5 weagroup if time==3) ///
(rarea sum5 sum6 weagroup if time==3) ///
, ///
xlabel(1(1)10) xtitle("Decile of wealth") ///
ylabel(0(10)100) ytitle("Percent") ///
title("2020-21") ///
legend(order(1 "House" 2 "Livestock" 3 "Durable goods" 4 "Land" 5 "Gold" 6 "Saving") pos(6) col(3)) ///
name(compo3, replace)

twoway ///
(area sum1 weagroup if time==4) ///
(rarea sum1 sum2 weagroup if time==4) ///
(rarea sum2 sum3 weagroup if time==4) ///
(rarea sum3 sum4 weagroup if time==4) ///
(rarea sum4 sum5 weagroup if time==4) ///
(rarea sum5 sum6 weagroup if time==4) ///
, ///
xlabel(1(1)10) xtitle("Decile of wealth") ///
ylabel(0(10)100) ytitle("Percent") ///
title("2025-26") ///
legend(order(1 "House" 2 "Livestock" 3 "Durable goods" 4 "Land" 5 "Gold" 6 "Saving") pos(6) col(3)) ///
name(compo4, replace)

grc1leg compo1 compo2 compo3 compo4, col(2) name(compo, replace)

/*
le prix de l'or a explosé donc forcément..
*/

****************************************
* END
*/














****************************************
* Gini decomposition
****************************************
use"panel_v1", clear


********** Daily income pc
global income day_tot_income_pc_ppp day_agrise_pc_ppp day_agrica_pc_ppp day_casual_pc_ppp day_regula_pc_ppp day_selfem_pc_ppp day_mgnreg_pc_ppp day_remitt_pc_ppp day_pensio_pc_ppp

descogini $income if year==2010
descogini $income if year==2016
descogini $income if year==2020
descogini $income if year==2026

*
preserve
keep if year==2010 | year==2016
adecomp $income, by(year) indicator(gini theil) equation(c1+c2+c3+c4+c5+c6+c7+c8)
restore


preserve
keep if year==2010 | year==2016
adecomp $income, by(year) indicator(gini theil) equation(c1+c2+c3+c4+c5+c6+c7+c8) method(growth)
restore


*
preserve
keep if year==2016 | year==2020
adecomp $income, by(year) indicator(gini theil) equation(c1+c2+c3+c4+c5+c6+c7+c8)
restore

*
preserve
keep if year==2020 | year==2026
adecomp $income, by(year) indicator(gini theil) equation(c1+c2+c3+c4+c5+c6+c7+c8)
restore

*
preserve
keep if year==2010 | year==2026
adecomp $income, by(year) indicator(gini theil) equation(c1+c2+c3+c4+c5+c6+c7+c8)
restore

/*
********** Wealth
global wealth tot_weal land hous gold good live savi

descogini $wealth if year==2010
descogini $wealth if year==2016
descogini $wealth if year==2020
descogini $wealth if year==2026
*/
****************************************
* END











****************************************
* Static
****************************************
import excel "stat.xlsx", sheet("dec_gini") firstrow clear
dropmiss, force

keep if stat=="percentchange"

twoway ///
(connected agrise year, yline(0)) ///
(connected agricas year) ///
(connected casual year) ///
(connected regular year) ///
(connected selfemp year) ///
(connected mgnrega year) ///
(connected remitt year) ///
(connected pensions year), ///
legend(order(1 "Agri self-emp" 2 "Agri casual" 3 "Casual" 4 "Regular" 5 "Self-emp" 6 "MGNREGA" 7 "Remittances" 8 "Pensions") pos(6) col(4)) ///
name(decomp, replace)

graph export "graph/ginidecompostatic.png", as(png) replace

****************************************
* END










****************************************
* Dynamic
****************************************
import excel "stat.xlsx", sheet("dec_gini_dyn") firstrow clear
dropmiss, force

rename agrise act1
rename agricas act2
rename casual act3
rename regular act4
rename selfemp act5
rename mgnrega act6
rename remitt act7
rename pensions act8
rename total act9

reshape long act, i(period stat) j(n)
label define n 1"Agri self-emp" 2"Agri casual" 3"Casual" 4"Regular" 5"Self-emp" 6"MGNREGA" 7"Remittances" 8"Pensions" 9"Total"
label values n n 

********** Gini
* 2010 - 2016
twoway (dropline act n if period=="2010-2016" & stat=="gini", yline(0)), ///
xlabel(1(1)9,valuelabel angle(45)) ylabel(-.02(.02).1) ///
xtitle("") ytitle("Effect") ///
title("2010 / 2016-17") name(g1, replace)

* 2016 - 2020
twoway (dropline act n if period=="2016-2020" & stat=="gini", yline(0)), ///
xlabel(1(1)9,valuelabel angle(45)) ylabel(-.03(.02).05) ///
xtitle("") ytitle("Effect") ///
title("2016-17 / 2020-21") name(g2, replace)

* 2020 - 2026
twoway (dropline act n if period=="2020-2026" & stat=="gini", yline(0)), ///
xlabel(1(1)9,valuelabel angle(45)) ylabel(-.09(.02).01) ///
xtitle("") ytitle("Effect") ///
title("2020-21 / 2026") name(g3, replace)

* 2010 - 2026
twoway (dropline act n if period=="2010-2026" & stat=="gini", yline(0)), ///
xlabel(1(1)9,valuelabel angle(45)) ylabel(-.01(.02).07) ///
xtitle("") ytitle("Effect") ///
title("2010 / 2026") name(g4, replace)

*
graph combine g1 g2 g3 g4, title("Gini evolution") name(combgini, replace) col(2)
graph export "graph/gini_dyn.png", as(png) replace





********** Theil
* 2010 - 2016
twoway (dropline act n if period=="2010-2016" & stat=="theil", yline(0)), ///
xlabel(1(1)9,valuelabel angle(45)) ylabel(-.04(.03).12) ///
xtitle("") ytitle("Effect") ///
title("2010 / 2016-17") name(g1, replace)

* 2016 - 2020
twoway (dropline act n if period=="2016-2020" & stat=="theil", yline(0)), ///
xlabel(1(1)9,valuelabel angle(45)) ylabel(-.07(.04).15) ///
xtitle("") ytitle("Effect") ///
title("2016-17 / 2020-21") name(g2, replace)

* 2020 - 2026
twoway (dropline act n if period=="2020-2026" & stat=="theil", yline(0)), ///
xlabel(1(1)9,valuelabel angle(45)) ylabel(-.16(.04).04) ///
xtitle("") ytitle("Effect") ///
title("2020-21 / 2026") name(g3, replace)

* 2010 - 2026
twoway (dropline act n if period=="2010-2026" & stat=="theil", yline(0)), ///
xlabel(1(1)9,valuelabel angle(45)) ylabel(-.03(.03).09) ///
xtitle("") ytitle("Effect") ///
title("2010 / 2026") name(g4, replace)

*
graph combine g1 g2 g3 g4, title("Theil evolution") name(combgini, replace) col(2)
graph export "graph/theil_dyn.png", as(png) replace


****************************************
* END
