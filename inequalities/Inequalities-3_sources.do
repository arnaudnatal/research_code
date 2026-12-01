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
do"C:\Users\Arnaud\Documents\GitHub\folderanalysis\inequalities.do"
*-------------------------









****************************************
* Compo income
****************************************
use"panel_v1", clear


* Decile
foreach i in 2010 2016 2020 2026 {
xtile incgrp`i'=tot_income if year==`i', n(10)
}
gen incgroup=.
foreach i in 2010 2016 2020 2026 {
replace incgroup=incgrp`i' if year==`i'
drop incgrp`i' 
}
rename tot_income income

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
ylabel(0(100)1000) ytitle("1,000 rupees") ///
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











****************************************
* Compo expenses
****************************************
use"panel_v1", clear

* Decile
foreach i in 2010 2016 2020 2026 {
xtile expgrp`i'=tot_expe if year==`i', n(10)
}
gen expgroup=.
foreach i in 2010 2016 2020 2026 {
replace expgroup=expgrp`i' if year==`i'
drop expgrp`i' 
}
rename tot_exp expenses

collapse (mean) s_educ s_food s_heal s_cere expenses, by(time expgroup)

gen sum1=s_educ
gen sum2=sum1+s_food
gen sum3=sum2+s_heal
gen sum4=sum3+s_cere

*** Line for appendix
ta expenses
twoway ///
(connected expenses expgroup if time==1) ///
(connected expenses expgroup if time==2) ///
(connected expenses expgroup if time==3) ///
(connected expenses expgroup if time==4) ///
, ///
title("Average expenses") ///
xlabel(1(1)10) xtitle("Decile of expenses") ///
ylabel(0(100)500) ytitle("1k rupees") ///
legend(order(1 "2010" 2 "2016-17" 3 "2020-21" 4 "2025-26") pos(6) col(2)) ///
name(lineexp, replace) scale(1.2)


* By year
twoway ///
(area sum1 expgroup if time==1) ///
(rarea sum1 sum2 expgroup if time==1) ///
(rarea sum2 sum3 expgroup if time==1) ///
(rarea sum3 sum4 expgroup if time==1) ///
, ///
xlabel(1(1)10) xtitle("Decile of expenses") ///
ylabel(0(10)100) ytitle("Percent") ///
title("2010") ///
legend(order(1 "Educ" 2 "Food" 3 "Health" 4 "Ceremonies") pos(6) col(3)) ///
name(compo1, replace)

twoway ///
(area sum1 expgroup if time==2) ///
(rarea sum1 sum2 expgroup if time==2) ///
(rarea sum2 sum3 expgroup if time==2) ///
(rarea sum3 sum4 expgroup if time==2) ///
, ///
xlabel(1(1)10) xtitle("Decile of expenses") ///
ylabel(0(10)100) ytitle("Percent") ///
title("2016-17") ///
legend(order(1 "Educ" 2 "Food" 3 "Health" 4 "Ceremonies") pos(6) col(3)) ///
name(compo2, replace)

twoway ///
(area sum1 expgroup if time==3) ///
(rarea sum1 sum2 expgroup if time==3) ///
(rarea sum2 sum3 expgroup if time==3) ///
(rarea sum3 sum4 expgroup if time==3) ///
, ///
xlabel(1(1)10) xtitle("Decile of expenses") ///
ylabel(0(10)100) ytitle("Percent") ///
title("2020-21") ///
legend(order(1 "Educ" 2 "Food" 3 "Health" 4 "Ceremonies") pos(6) col(3)) ///
name(compo3, replace)

twoway ///
(area sum1 expgroup if time==4) ///
(rarea sum1 sum2 expgroup if time==4) ///
(rarea sum2 sum3 expgroup if time==4) ///
(rarea sum3 sum4 expgroup if time==4) ///
, ///
xlabel(1(1)10) xtitle("Decile of expenses") ///
ylabel(0(10)100) ytitle("Percent") ///
title("2025-26") ///
legend(order(1 "Educ" 2 "Food" 3 "Health" 4 "Ceremonies") pos(6) col(3)) ///
name(compo4, replace)

grc1leg compo1 compo2 compo3 compo4, col(2) name(compo, replace)

****************************************
* END










****************************************
* Gini decomposition
****************************************
use"panel_v1", clear


********** Income
global income tot_income agrise agrica casual regula selfem mgnreg remitt pensio

descogini $income if year==2010
descogini $income if year==2016
descogini $income if year==2020
descogini $income if year==2026


********** Wealth
global wealth tot_weal land hous gold good live savi

descogini $wealth if year==2010
descogini $wealth if year==2016
descogini $wealth if year==2020
descogini $wealth if year==2026


********** Expenses
global expenses tot_expe educ food heal cere

descogini $expenses if year==2010
descogini $expenses if year==2016
descogini $expenses if year==2020
descogini $expenses if year==2026

****************************************
* END
