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
* Evo montant moyen stock de dette des lenders
****************************************
use"panel_v1", clear

* Montant
tabstat balancelender_wkp balancelender_rel balancelender_lab balancelender_paw balancelender_sho balancelender_mon balancelender_fri balancelender_mic balancelender_ban balancelender_nei, stat(mean) by(year)
/*
pawnbroker microcredit bank
*/

* Part dans l'outstanding
tabstat s_balancelender_wkp s_balancelender_rel s_balancelender_lab s_balancelender_paw s_balancelender_sho s_balancelender_mon s_balancelender_fri s_balancelender_mic s_balancelender_ban s_balancelender_nei, stat(mean) by(year)
/*
pawnbroker bank
*/
****************************************
* END







****************************************
* Evo montant moyen stock de dette des reasons
****************************************
use"panel_v1", clear


* Selection
keep HHID_panel time s_balancereason_econ s_balancereason_curr s_balancereason_huma s_balancereason_soci s_balancereason_hous ///
assets_total inc_tot dsr

* Rename
rename s_balancereason_econ econ
rename s_balancereason_curr curr
rename s_balancereason_huma huma
rename s_balancereason_soci soci
rename s_balancereason_hous hous
rename assets_total wealth
rename inc_tot income

* Gen tercile of wealth and income
foreach x in wealth income dsr {
forvalues i=1/4 {
xtile ter_`x'`i'=`x' if time==`i', n(3)
}
gen t_`x'=.
replace t_`x'=ter_`x'1 if time==1
replace t_`x'=ter_`x'2 if time==2
replace t_`x'=ter_`x'3 if time==3
replace t_`x'=ter_`x'4 if time==4
}
drop ter_*

* Part dans l'outstanding
cls
tabstat econ curr huma soci hous if time==1, stat(mean) by(t_wealth)
tabstat econ curr huma soci hous if time==2, stat(mean) by(t_wealth)
tabstat econ curr huma soci hous if time==3, stat(mean) by(t_wealth)
tabstat econ curr huma soci hous if time==4, stat(mean) by(t_wealth)

cls
tabstat econ curr huma soci hous if time==1, stat(mean) by(t_income)
tabstat econ curr huma soci hous if time==2, stat(mean) by(t_income)
tabstat econ curr huma soci hous if time==3, stat(mean) by(t_income)
tabstat econ curr huma soci hous if time==4, stat(mean) by(t_income)

cls
tabstat econ curr huma soci hous if time==1, stat(mean) by(t_dsr)
tabstat econ curr huma soci hous if time==2, stat(mean) by(t_dsr)
tabstat econ curr huma soci hous if time==3, stat(mean) by(t_dsr)
tabstat econ curr huma soci hous if time==4, stat(mean) by(t_dsr)

/*
Les dépenses courantes prennent de plus en plus de place dans le portefeuille d'emprunt des ménages.
*/
****************************************
* END









****************************************
* Compo lender balance
****************************************
use"panel_v1", clear

drop if balance==0

* Decile
foreach i in 2010 2016 2020 2026 {
xtile balgrp`i'=balance if year==`i', n(10)
}
gen balgroup=.
foreach i in 2010 2016 2020 2026 {
replace balgroup=balgrp`i' if year==`i'
drop balgrp`i' 
}

collapse (mean) s_balancelender_wkp s_balancelender_rel s_balancelender_lab s_balancelender_paw s_balancelender_sho s_balancelender_mon s_balancelender_fri s_balancelender_mic s_balancelender_ban s_balancelender_nei, by(time balgroup)

gen sum1=s_balancelender_wkp
gen sum2=sum1+s_balancelender_rel
gen sum3=sum2+s_balancelender_lab
gen sum4=sum3+s_balancelender_paw
gen sum5=sum4+s_balancelender_sho
gen sum6=sum5+s_balancelender_mon
gen sum7=sum6+s_balancelender_fri
gen sum8=sum7+s_balancelender_mic
gen sum9=sum8+s_balancelender_ban
gen sum10=sum9+s_balancelender_nei

* By year
twoway ///
(area sum1 balgroup if time==1) ///
(rarea sum1 sum2 balgroup if time==1) ///
(rarea sum2 sum3 balgroup if time==1) ///
(rarea sum3 sum4 balgroup if time==1) ///
(rarea sum4 sum5 balgroup if time==1) ///
(rarea sum5 sum6 balgroup if time==1) ///
(rarea sum6 sum7 balgroup if time==1) ///
(rarea sum7 sum8 balgroup if time==1) ///
(rarea sum8 sum9 balgroup if time==1) ///
(rarea sum9 sum10 balgroup if time==1) ///
, ///
xlabel(1(1)10) xtitle("Decile of balance") ///
ylabel(0(20)100) ytitle("Per cent") ///
title("2010") ///
legend(order(1 "WKP" 2 "Relatives" 3 "Labour" 4 "Pawnbroker" 5 "Shopkeeper" 6 "Moneylenders" 7 "Friends" 8 "Microcredit" 9 "Bank" 10 "Neighbor") pos(6) col(5)) ///
name(compo1, replace)

twoway ///
(area sum1 balgroup if time==2) ///
(rarea sum1 sum2 balgroup if time==2) ///
(rarea sum2 sum3 balgroup if time==2) ///
(rarea sum3 sum4 balgroup if time==2) ///
(rarea sum4 sum5 balgroup if time==2) ///
(rarea sum5 sum6 balgroup if time==2) ///
(rarea sum6 sum7 balgroup if time==2) ///
(rarea sum7 sum8 balgroup if time==2) ///
(rarea sum8 sum9 balgroup if time==2) ///
(rarea sum9 sum10 balgroup if time==2) ///
, ///
xlabel(1(1)10) xtitle("Decile of balance") ///
ylabel(0(20)100) ytitle("Per cent") ///
title("2016") ///
legend(order(1 "WKP" 2 "Relatives" 3 "Labour" 4 "Pawnbroker" 5 "Shopkeeper" 6 "Moneylenders" 7 "Friends" 8 "Microcredit" 9 "Bank" 10 "Neighbor") pos(6) col(5)) ///
name(compo2, replace)

twoway ///
(area sum1 balgroup if time==3) ///
(rarea sum1 sum2 balgroup if time==3) ///
(rarea sum2 sum3 balgroup if time==3) ///
(rarea sum3 sum4 balgroup if time==3) ///
(rarea sum4 sum5 balgroup if time==3) ///
(rarea sum5 sum6 balgroup if time==3) ///
(rarea sum6 sum7 balgroup if time==3) ///
(rarea sum7 sum8 balgroup if time==3) ///
(rarea sum8 sum9 balgroup if time==3) ///
(rarea sum9 sum10 balgroup if time==3) ///
, ///
xlabel(1(1)10) xtitle("Decile of balance") ///
ylabel(0(20)100) ytitle("Per cent") ///
title("2020") ///
legend(order(1 "WKP" 2 "Relatives" 3 "Labour" 4 "Pawnbroker" 5 "Shopkeeper" 6 "Moneylenders" 7 "Friends" 8 "Microcredit" 9 "Bank" 10 "Neighbor") pos(6) col(5)) ///
name(compo3, replace)

twoway ///
(area sum1 balgroup if time==4) ///
(rarea sum1 sum2 balgroup if time==4) ///
(rarea sum2 sum3 balgroup if time==4) ///
(rarea sum3 sum4 balgroup if time==4) ///
(rarea sum4 sum5 balgroup if time==4) ///
(rarea sum5 sum6 balgroup if time==4) ///
(rarea sum6 sum7 balgroup if time==4) ///
(rarea sum7 sum8 balgroup if time==4) ///
(rarea sum8 sum9 balgroup if time==4) ///
(rarea sum9 sum10 balgroup if time==4) ///
, ///
xlabel(1(1)10) xtitle("Decile of balance") ///
ylabel(0(20)100) ytitle("Per cent") ///
title("2026") ///
legend(order(1 "WKP" 2 "Relatives" 3 "Labour" 4 "Pawnbroker" 5 "Shopkeeper" 6 "Moneylenders" 7 "Friends" 8 "Microcredit" 9 "Bank" 10 "Neighbor") pos(6) col(5)) ///
name(compo4, replace)

*
grc1leg compo1 compo2 compo3 compo4, col(2) name(bal, replace) title("By decile of balance")
graph export "graph/compo_lender_balance.png", as(png) replace

****************************************
* END












****************************************
* Compo lender income
****************************************
use"panel_v1", clear

drop if balance==0

* Decile
foreach i in 2010 2016 2020 2026 {
xtile incgrp`i'=inc_tot if year==`i', n(10)
}
gen incgroup=.
foreach i in 2010 2016 2020 2026 {
replace incgroup=incgrp`i' if year==`i'
drop incgrp`i' 
}

collapse (mean) s_balancelender_wkp s_balancelender_rel s_balancelender_lab s_balancelender_paw s_balancelender_sho s_balancelender_mon s_balancelender_fri s_balancelender_mic s_balancelender_ban s_balancelender_nei, by(time incgroup)

gen sum1=s_balancelender_wkp
gen sum2=sum1+s_balancelender_rel
gen sum3=sum2+s_balancelender_lab
gen sum4=sum3+s_balancelender_paw
gen sum5=sum4+s_balancelender_sho
gen sum6=sum5+s_balancelender_mon
gen sum7=sum6+s_balancelender_fri
gen sum8=sum7+s_balancelender_mic
gen sum9=sum8+s_balancelender_ban
gen sum10=sum9+s_balancelender_nei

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
(rarea sum8 sum9 incgroup if time==1) ///
(rarea sum9 sum10 incgroup if time==1) ///
, ///
xlabel(1(1)10) xtitle("Decile of income") ///
ylabel(0(20)100) ytitle("Per cent") ///
title("2010") ///
legend(order(1 "WKP" 2 "Relatives" 3 "Labour" 4 "Pawnbroker" 5 "Shopkeeper" 6 "Moneylenders" 7 "Friends" 8 "Microcredit" 9 "Bank" 10 "Neighbor") pos(6) col(5)) ///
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
(rarea sum8 sum9 incgroup if time==2) ///
(rarea sum9 sum10 incgroup if time==2) ///
, ///
xlabel(1(1)10) xtitle("Decile of income") ///
ylabel(0(20)100) ytitle("Per cent") ///
title("2016") ///
legend(order(1 "WKP" 2 "Relatives" 3 "Labour" 4 "Pawnbroker" 5 "Shopkeeper" 6 "Moneylenders" 7 "Friends" 8 "Microcredit" 9 "Bank" 10 "Neighbor") pos(6) col(5)) ///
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
(rarea sum8 sum9 incgroup if time==3) ///
(rarea sum9 sum10 incgroup if time==3) ///
, ///
xlabel(1(1)10) xtitle("Decile of income") ///
ylabel(0(20)100) ytitle("Per cent") ///
title("2020") ///
legend(order(1 "WKP" 2 "Relatives" 3 "Labour" 4 "Pawnbroker" 5 "Shopkeeper" 6 "Moneylenders" 7 "Friends" 8 "Microcredit" 9 "Bank" 10 "Neighbor") pos(6) col(5)) ///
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
(rarea sum8 sum9 incgroup if time==4) ///
(rarea sum9 sum10 incgroup if time==4) ///
, ///
xlabel(1(1)10) xtitle("Decile of income") ///
ylabel(0(20)100) ytitle("Per cent") ///
title("2026") ///
legend(order(1 "WKP" 2 "Relatives" 3 "Labour" 4 "Pawnbroker" 5 "Shopkeeper" 6 "Moneylenders" 7 "Friends" 8 "Microcredit" 9 "Bank" 10 "Neighbor") pos(6) col(5)) ///
name(compo4, replace)

*
grc1leg compo1 compo2 compo3 compo4, col(2) name(bal, replace) title("By decile of income")
graph export "graph/compo_lender_income.png", as(png) replace

****************************************
* END
















****************************************
* Compo lender wealth
****************************************
use"panel_v1", clear

drop if balance==0

* Decile
foreach i in 2010 2016 2020 2026 {
xtile assgrp`i'=assets_total if year==`i', n(10)
}
gen assgroup=.
foreach i in 2010 2016 2020 2026 {
replace assgroup=assgrp`i' if year==`i'
drop assgrp`i' 
}

collapse (mean) s_balancelender_wkp s_balancelender_rel s_balancelender_lab s_balancelender_paw s_balancelender_sho s_balancelender_mon s_balancelender_fri s_balancelender_mic s_balancelender_ban s_balancelender_nei, by(time assgroup)

gen sum1=s_balancelender_wkp
gen sum2=sum1+s_balancelender_rel
gen sum3=sum2+s_balancelender_lab
gen sum4=sum3+s_balancelender_paw
gen sum5=sum4+s_balancelender_sho
gen sum6=sum5+s_balancelender_mon
gen sum7=sum6+s_balancelender_fri
gen sum8=sum7+s_balancelender_mic
gen sum9=sum8+s_balancelender_ban
gen sum10=sum9+s_balancelender_nei

* By year
twoway ///
(area sum1 assgroup if time==1) ///
(rarea sum1 sum2 assgroup if time==1) ///
(rarea sum2 sum3 assgroup if time==1) ///
(rarea sum3 sum4 assgroup if time==1) ///
(rarea sum4 sum5 assgroup if time==1) ///
(rarea sum5 sum6 assgroup if time==1) ///
(rarea sum6 sum7 assgroup if time==1) ///
(rarea sum7 sum8 assgroup if time==1) ///
(rarea sum8 sum9 assgroup if time==1) ///
(rarea sum9 sum10 assgroup if time==1) ///
, ///
xlabel(1(1)10) xtitle("Decile of wealth") ///
ylabel(0(20)100) ytitle("Per cent") ///
title("2010") ///
legend(order(1 "WKP" 2 "Relatives" 3 "Labour" 4 "Pawnbroker" 5 "Shopkeeper" 6 "Moneylenders" 7 "Friends" 8 "Microcredit" 9 "Bank" 10 "Neighbor") pos(6) col(5)) ///
name(compo1, replace)

twoway ///
(area sum1 assgroup if time==2) ///
(rarea sum1 sum2 assgroup if time==2) ///
(rarea sum2 sum3 assgroup if time==2) ///
(rarea sum3 sum4 assgroup if time==2) ///
(rarea sum4 sum5 assgroup if time==2) ///
(rarea sum5 sum6 assgroup if time==2) ///
(rarea sum6 sum7 assgroup if time==2) ///
(rarea sum7 sum8 assgroup if time==2) ///
(rarea sum8 sum9 assgroup if time==2) ///
(rarea sum9 sum10 assgroup if time==2) ///
, ///
xlabel(1(1)10) xtitle("Decile of wealth") ///
ylabel(0(20)100) ytitle("Per cent") ///
title("2016") ///
legend(order(1 "WKP" 2 "Relatives" 3 "Labour" 4 "Pawnbroker" 5 "Shopkeeper" 6 "Moneylenders" 7 "Friends" 8 "Microcredit" 9 "Bank" 10 "Neighbor") pos(6) col(5)) ///
name(compo2, replace)

twoway ///
(area sum1 assgroup if time==3) ///
(rarea sum1 sum2 assgroup if time==3) ///
(rarea sum2 sum3 assgroup if time==3) ///
(rarea sum3 sum4 assgroup if time==3) ///
(rarea sum4 sum5 assgroup if time==3) ///
(rarea sum5 sum6 assgroup if time==3) ///
(rarea sum6 sum7 assgroup if time==3) ///
(rarea sum7 sum8 assgroup if time==3) ///
(rarea sum8 sum9 assgroup if time==3) ///
(rarea sum9 sum10 assgroup if time==3) ///
, ///
xlabel(1(1)10) xtitle("Decile of wealth") ///
ylabel(0(20)100) ytitle("Per cent") ///
title("2020") ///
legend(order(1 "WKP" 2 "Relatives" 3 "Labour" 4 "Pawnbroker" 5 "Shopkeeper" 6 "Moneylenders" 7 "Friends" 8 "Microcredit" 9 "Bank" 10 "Neighbor") pos(6) col(5)) ///
name(compo3, replace)

twoway ///
(area sum1 assgroup if time==4) ///
(rarea sum1 sum2 assgroup if time==4) ///
(rarea sum2 sum3 assgroup if time==4) ///
(rarea sum3 sum4 assgroup if time==4) ///
(rarea sum4 sum5 assgroup if time==4) ///
(rarea sum5 sum6 assgroup if time==4) ///
(rarea sum6 sum7 assgroup if time==4) ///
(rarea sum7 sum8 assgroup if time==4) ///
(rarea sum8 sum9 assgroup if time==4) ///
(rarea sum9 sum10 assgroup if time==4) ///
, ///
xlabel(1(1)10) xtitle("Decile of wealth") ///
ylabel(0(20)100) ytitle("Per cent") ///
title("2026") ///
legend(order(1 "WKP" 2 "Relatives" 3 "Labour" 4 "Pawnbroker" 5 "Shopkeeper" 6 "Moneylenders" 7 "Friends" 8 "Microcredit" 9 "Bank" 10 "Neighbor") pos(6) col(5)) ///
name(compo4, replace)

*
grc1leg compo1 compo2 compo3 compo4, col(2) name(bal, replace) title("By decile of wealth")
graph export "graph/compo_lender_wealth.png", as(png) replace

****************************************
* END

























****************************************
* Compo reason balance
****************************************
use"panel_v1", clear

drop if balance==0

* Decile
foreach i in 2010 2016 2020 2026 {
xtile balgrp`i'=balance if year==`i', n(10)
}
gen balgroup=.
foreach i in 2010 2016 2020 2026 {
replace balgroup=balgrp`i' if year==`i'
drop balgrp`i' 
}

collapse (mean) s_balancereason_econ s_balancereason_curr s_balancereason_huma s_balancereason_soci s_balancereason_hous, by(time balgroup)

gen sum1=s_balancereason_econ
gen sum2=sum1+s_balancereason_curr
gen sum3=sum2+s_balancereason_huma
gen sum4=sum3+s_balancereason_soci
gen sum5=sum4+s_balancereason_hous

* By year
twoway ///
(area sum1 balgroup if time==1) ///
(rarea sum1 sum2 balgroup if time==1) ///
(rarea sum2 sum3 balgroup if time==1) ///
(rarea sum3 sum4 balgroup if time==1) ///
(rarea sum4 sum5 balgroup if time==1) ///
, ///
xlabel(1(1)10) xtitle("Decile of balance") ///
ylabel(0(20)100) ytitle("Per cent") ///
title("2010") ///
legend(order(1 "Econ" 2 "Curr" 3 "HumCap" 4 "Social" 5 "Hous") pos(6) col(5)) ///
name(compo1, replace)

twoway ///
(area sum1 balgroup if time==2) ///
(rarea sum1 sum2 balgroup if time==2) ///
(rarea sum2 sum3 balgroup if time==2) ///
(rarea sum3 sum4 balgroup if time==2) ///
(rarea sum4 sum5 balgroup if time==2) ///
, ///
xlabel(1(1)10) xtitle("Decile of balance") ///
ylabel(0(20)100) ytitle("Per cent") ///
title("2016") ///
legend(order(1 "Econ" 2 "Curr" 3 "HumCap" 4 "Social" 5 "Hous") pos(6) col(5)) ///
name(compo2, replace)

twoway ///
(area sum1 balgroup if time==3) ///
(rarea sum1 sum2 balgroup if time==3) ///
(rarea sum2 sum3 balgroup if time==3) ///
(rarea sum3 sum4 balgroup if time==3) ///
(rarea sum4 sum5 balgroup if time==3) ///
, ///
xlabel(1(1)10) xtitle("Decile of balance") ///
ylabel(0(20)100) ytitle("Per cent") ///
title("2020") ///
legend(order(1 "Econ" 2 "Curr" 3 "HumCap" 4 "Social" 5 "Hous") pos(6) col(5)) ///
name(compo3, replace)

twoway ///
(area sum1 balgroup if time==4) ///
(rarea sum1 sum2 balgroup if time==4) ///
(rarea sum2 sum3 balgroup if time==4) ///
(rarea sum3 sum4 balgroup if time==4) ///
(rarea sum4 sum5 balgroup if time==4) ///
, ///
xlabel(1(1)10) xtitle("Decile of balance") ///
ylabel(0(20)100) ytitle("Per cent") ///
title("2026") ///
legend(order(1 "Econ" 2 "Curr" 3 "HumCap" 4 "Social" 5 "Hous") pos(6) col(5)) ///
name(compo4, replace)

*
grc1leg compo1 compo2 compo3 compo4, col(2) name(bal, replace) title("By decile of balance")
graph export "graph/compo_reason_balance.png", as(png) replace

****************************************
* END












****************************************
* Compo lender income
****************************************
use"panel_v1", clear

drop if balance==0

* Decile
foreach i in 2010 2016 2020 2026 {
xtile incgrp`i'=inc_tot if year==`i', n(10)
}
gen incgroup=.
foreach i in 2010 2016 2020 2026 {
replace incgroup=incgrp`i' if year==`i'
drop incgrp`i' 
}

collapse (mean) s_balancereason_econ s_balancereason_curr s_balancereason_huma s_balancereason_soci s_balancereason_hous, by(time incgroup)

gen sum1=s_balancereason_econ
gen sum2=sum1+s_balancereason_curr
gen sum3=sum2+s_balancereason_huma
gen sum4=sum3+s_balancereason_soci
gen sum5=sum4+s_balancereason_hous

* By year
twoway ///
(area sum1 incgroup if time==1) ///
(rarea sum1 sum2 incgroup if time==1) ///
(rarea sum2 sum3 incgroup if time==1) ///
(rarea sum3 sum4 incgroup if time==1) ///
(rarea sum4 sum5 incgroup if time==1) ///
, ///
xlabel(1(1)10) xtitle("Decile of income") ///
ylabel(0(20)100) ytitle("Per cent") ///
title("2010") ///
legend(order(1 "Econ" 2 "Curr" 3 "HumCap" 4 "Social" 5 "Hous") pos(6) col(5)) ///
name(compo1, replace)

twoway ///
(area sum1 incgroup if time==2) ///
(rarea sum1 sum2 incgroup if time==2) ///
(rarea sum2 sum3 incgroup if time==2) ///
(rarea sum3 sum4 incgroup if time==2) ///
(rarea sum4 sum5 incgroup if time==2) ///
, ///
xlabel(1(1)10) xtitle("Decile of income") ///
ylabel(0(20)100) ytitle("Per cent") ///
title("2016") ///
legend(order(1 "Econ" 2 "Curr" 3 "HumCap" 4 "Social" 5 "Hous") pos(6) col(5)) ///
name(compo2, replace)

twoway ///
(area sum1 incgroup if time==3) ///
(rarea sum1 sum2 incgroup if time==3) ///
(rarea sum2 sum3 incgroup if time==3) ///
(rarea sum3 sum4 incgroup if time==3) ///
(rarea sum4 sum5 incgroup if time==3) ///
, ///
xlabel(1(1)10) xtitle("Decile of income") ///
ylabel(0(20)100) ytitle("Per cent") ///
title("2020") ///
legend(order(1 "Econ" 2 "Curr" 3 "HumCap" 4 "Social" 5 "Hous") pos(6) col(5)) ///
name(compo3, replace)

twoway ///
(area sum1 incgroup if time==4) ///
(rarea sum1 sum2 incgroup if time==4) ///
(rarea sum2 sum3 incgroup if time==4) ///
(rarea sum3 sum4 incgroup if time==4) ///
(rarea sum4 sum5 incgroup if time==4) ///
, ///
xlabel(1(1)10) xtitle("Decile of income") ///
ylabel(0(20)100) ytitle("Per cent") ///
title("2026") ///
legend(order(1 "Econ" 2 "Curr" 3 "HumCap" 4 "Social" 5 "Hous") pos(6) col(5)) ///
name(compo4, replace)

*
grc1leg compo1 compo2 compo3 compo4, col(2) name(bal, replace) title("By decile of income")
graph export "graph/compo_reason_income.png", as(png) replace

****************************************
* END
















****************************************
* Compo lender wealth
****************************************
use"panel_v1", clear

drop if balance==0

* Decile
foreach i in 2010 2016 2020 2026 {
xtile assgrp`i'=assets_total if year==`i', n(10)
}
gen assgroup=.
foreach i in 2010 2016 2020 2026 {
replace assgroup=assgrp`i' if year==`i'
drop assgrp`i' 
}

collapse (mean) s_balancereason_econ s_balancereason_curr s_balancereason_huma s_balancereason_soci s_balancereason_hous, by(time assgroup)

gen sum1=s_balancereason_econ
gen sum2=sum1+s_balancereason_curr
gen sum3=sum2+s_balancereason_huma
gen sum4=sum3+s_balancereason_soci
gen sum5=sum4+s_balancereason_hous

* By year
twoway ///
(area sum1 assgroup if time==1) ///
(rarea sum1 sum2 assgroup if time==1) ///
(rarea sum2 sum3 assgroup if time==1) ///
(rarea sum3 sum4 assgroup if time==1) ///
(rarea sum4 sum5 assgroup if time==1) ///
, ///
xlabel(1(1)10) xtitle("Decile of wealth") ///
ylabel(0(20)100) ytitle("Per cent") ///
title("2010") ///
legend(order(1 "Econ" 2 "Curr" 3 "HumCap" 4 "Social" 5 "Hous") pos(6) col(5)) ///
name(compo1, replace)

twoway ///
(area sum1 assgroup if time==2) ///
(rarea sum1 sum2 assgroup if time==2) ///
(rarea sum2 sum3 assgroup if time==2) ///
(rarea sum3 sum4 assgroup if time==2) ///
(rarea sum4 sum5 assgroup if time==2) ///
, ///
xlabel(1(1)10) xtitle("Decile of wealth") ///
ylabel(0(20)100) ytitle("Per cent") ///
title("2016") ///
legend(order(1 "Econ" 2 "Curr" 3 "HumCap" 4 "Social" 5 "Hous") pos(6) col(5)) ///
name(compo2, replace)

twoway ///
(area sum1 assgroup if time==3) ///
(rarea sum1 sum2 assgroup if time==3) ///
(rarea sum2 sum3 assgroup if time==3) ///
(rarea sum3 sum4 assgroup if time==3) ///
(rarea sum4 sum5 assgroup if time==3) ///
, ///
xlabel(1(1)10) xtitle("Decile of wealth") ///
ylabel(0(20)100) ytitle("Per cent") ///
title("2020") ///
legend(order(1 "Econ" 2 "Curr" 3 "HumCap" 4 "Social" 5 "Hous") pos(6) col(5)) ///
name(compo3, replace)

twoway ///
(area sum1 assgroup if time==4) ///
(rarea sum1 sum2 assgroup if time==4) ///
(rarea sum2 sum3 assgroup if time==4) ///
(rarea sum3 sum4 assgroup if time==4) ///
(rarea sum4 sum5 assgroup if time==4) ///
, ///
xlabel(1(1)10) xtitle("Decile of wealth") ///
ylabel(0(20)100) ytitle("Per cent") ///
title("2026") ///
legend(order(1 "Econ" 2 "Curr" 3 "HumCap" 4 "Social" 5 "Hous") pos(6) col(5)) ///
name(compo4, replace)

*
grc1leg compo1 compo2 compo3 compo4, col(2) name(bal, replace) title("By decile of wealth")
graph export "graph/compo_reason_wealth.png", as(png) replace

****************************************
* END
















****************************************
* Gini decomposition
****************************************
use"panel_v1", clear


********** Source
global balance balance balancelender_wkp balancelender_rel balancelender_lab balancelender_paw balancelender_sho balancelender_mon balancelender_fri balancelender_mic balancelender_ban balancelender_nei

descogini $balance if year==2010
descogini $balance if year==2016
descogini $balance if year==2020
descogini $balance if year==2026

*
preserve
keep if year==2010 | year==2016
adecomp $balance, by(year) indicator(gini theil) equation(c1+c2+c3+c4+c5+c6+c7+c8+c9+c10)
restore

*
preserve
keep if year==2016 | year==2020
adecomp $balance, by(year) indicator(gini theil) equation(c1+c2+c3+c4+c5+c6+c7+c8+c9+c10)
restore

*
preserve
keep if year==2020 | year==2026
adecomp $balance, by(year) indicator(gini theil) equation(c1+c2+c3+c4+c5+c6+c7+c8+c9+c10)
restore

*
preserve
keep if year==2010 | year==2026
adecomp $balance, by(year) indicator(gini theil) equation(c1+c2+c3+c4+c5+c6+c7+c8+c9+c10)
restore


********** Reason
global balance balance balancereason_econ balancereason_curr balancereason_huma balancereason_soci balancereason_hous

descogini $balance if year==2010
descogini $balance if year==2016
descogini $balance if year==2020
descogini $balance if year==2026

*
preserve
keep if year==2010 | year==2016
adecomp $balance, by(year) indicator(gini theil) equation(c1+c2+c3+c4+c5)
restore

*
preserve
keep if year==2016 | year==2020
adecomp $balance, by(year) indicator(gini theil) equation(c1+c2+c3+c4+c5)
restore

*
preserve
keep if year==2020 | year==2026
adecomp $balance, by(year) indicator(gini theil) equation(c1+c2+c3+c4+c5)
restore

*
preserve
keep if year==2010 | year==2026
adecomp $balance, by(year) indicator(gini theil) equation(c1+c2+c3+c4+c5)
restore


****************************************
* END











****************************************
* Static
****************************************
import excel "stat.xlsx", sheet("dec_gini") firstrow clear
dropmiss, force

keep if stat=="percentchange"


********** Lender
twoway ///
(connected wkp year, yline(0)) ///
(connected rel year) ///
(connected lab year) ///
(connected paw year) ///
(connected sho year) ///
(connected mon year) ///
(connected fri year) ///
(connected mic year) ///
(connected ban year) ///
(connected nei year), ///
legend(order(1 "WKP" 2 "Relatives" 3 "Labour" 4 "Pawnbroker" 5 "Shopkeeper" 6 "Moneylenders" 7 "Friends" 8 "Microcredit" 9 "Bank" 10 "Neighbor") pos(6) col(5)) ///
name(decomp, replace)

graph export "graph/ginidecompostatic_lender.png", as(png) replace


********** Reason
twoway ///
(connected econ year, yline(0)) ///
(connected curr year) ///
(connected huma year) ///
(connected soci year) ///
(connected hous year), ///
legend(order(1 "Econ" 2 "Curr" 3 "HumCap" 4 "Social" 5 "Hous") pos(6) col(5)) ///
name(decomp, replace)

graph export "graph/ginidecompostatic_reason.png", as(png) replace

****************************************
* END

