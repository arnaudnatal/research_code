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
* Cowell and Flachaire (2018, QE)
****************************************

********** Income

* 2010 - 2016-17
use"panel_v3", clear
keep HHID_panel year monthlyincome
rename monthlyincome inc
replace inc=inc*1000
replace year=1 if year==2010
replace year=2 if year==2016
replace year=3 if year==2020
replace year=4 if year==2026
reshape wide inc, i(HHID_panel) j(year)
rename HHID_panel hhid
drop inc3
drop if inc1==.
drop if inc2==.
rename inc1 var1
rename inc2 var2
export delimited using "C:\Users\Arnaud\Documents\GitHub\research_code\inequalities\incomehh1.txt", delimiter(tab) replace


* 2016-17 - 2020-21
use"panel_v3", clear
keep HHID_panel year monthlyincome
rename monthlyincome inc
replace inc=inc*1000
replace year=1 if year==2010
replace year=2 if year==2016
replace year=3 if year==2020
replace year=4 if year==2026
reshape wide inc, i(HHID_panel) j(year)
rename HHID_panel hhid
drop inc1
drop if inc2==.
drop if inc3==.
rename inc2 var1
rename inc3 var2
export delimited using "C:\Users\Arnaud\Documents\GitHub\research_code\inequalities\incomehh2.txt", delimiter(tab) replace


* 2020 - 2026
use"panel_v3", clear
keep HHID_panel year monthlyincome
rename monthlyincome inc
replace inc=inc*1000
replace year=1 if year==2010
replace year=2 if year==2016
replace year=3 if year==2020
replace year=4 if year==2026
reshape wide inc, i(HHID_panel) j(year)
rename HHID_panel hhid
drop inc1
drop if inc3==.
drop if inc4==.
rename inc3 var1
rename inc4 var2
export delimited using "C:\Users\Arnaud\Documents\GitHub\research_code\inequalities\incomehh3.txt", delimiter(tab) replace


********** Assets

* 2010 - 2016-17
use"panel_v3", clear
keep HHID_panel year assets_total
rename assets_total ass
replace ass=ass*1000
replace year=1 if year==2010
replace year=2 if year==2016
replace year=3 if year==2020
replace year=4 if year==2026
reshape wide ass, i(HHID_panel) j(year)
rename HHID_panel hhid
drop ass3
drop if ass1==.
drop if ass2==.
drop if ass1==0
drop if ass2==0
rename ass1 var1
rename ass2 var2
export delimited using "C:\Users\Arnaud\Documents\GitHub\research_code\inequalities\wealthhh1.txt", delimiter(tab) replace


* 2016-17 - 2020-21
use"panel_v3", clear
keep HHID_panel year assets_total
rename assets_total ass
replace ass=ass*1000
replace year=1 if year==2010
replace year=2 if year==2016
replace year=3 if year==2020
replace year=4 if year==2026
reshape wide ass, i(HHID_panel) j(year)
rename HHID_panel hhid
drop ass1
drop if ass2==.
drop if ass3==.
rename ass2 var1
rename ass3 var2
drop if var1==0
drop if var2==0
export delimited using "C:\Users\Arnaud\Documents\GitHub\research_code\inequalities\wealthhh2.txt", delimiter(tab) replace


* 2020 - 2026
use"panel_v3", clear
keep HHID_panel year assets_total
rename assets_total ass
replace ass=ass*1000
replace year=1 if year==2010
replace year=2 if year==2016
replace year=3 if year==2020
replace year=4 if year==2026
reshape wide ass, i(HHID_panel) j(year)
rename HHID_panel hhid
drop ass1
drop if ass3==.
drop if ass4==.
rename ass3 var1
rename ass4 var2
drop if var1==0
drop if var2==0
export delimited using "C:\Users\Arnaud\Documents\GitHub\research_code\inequalities\wealthhh3.txt", delimiter(tab) replace

****************************************
* END















****************************************
* Graph CF
****************************************

********** INCOME RANK
import excel "CF_income.xlsx", sheet("rank_HH") firstrow clear
label define timeframe 1"2010 - 2016-2017" 2"2016-2017 - 2020-2021" 3"2020-2021 - 2026"
label values timeframe timeframe
label define sample 1"Overall" 2"Downward" 3"Upward"
label values sample sample
keep if sample==1
drop if alpha==-1
drop if alpha==2
*
twoway ///
(connected index alpha if timeframe==1, color(plg1)) ///
(rarea CI_upper CI_lower alpha if timeframe==1, color(plg1%10)) ///
(connected index alpha if timeframe==2, color(plr1)) ///
(rarea CI_upper CI_lower alpha if timeframe==2, color(plr1%10)) ///
(connected index alpha if timeframe==3, color(plr1)) ///
(rarea CI_upper CI_lower alpha if timeframe==3, color(plr1%10)) ///
, title("Monthly income rank mobility") ///
ytitle("") ylabel(.2(.1).8) ///
xtitle("α") xlabel(-.5(.5)1.5) ///
legend(order(1 "2010 to 2016" 3 "2016 to 2020" 5 "2020 to 2026") pos(6) col(2)) ///
scale(1.2) name(incrank, replace)




********** WEALTH RANK
import excel "CF_wealth.xlsx", sheet("rank_HH") firstrow clear
label define timeframe 1"2010 - 2016-17" 2"2016-17 - 2020-21" 3"2020 - 2026"
label values timeframe timeframe
label define sample 1"Overall" 2"Downward" 3"Upward"
label values sample sample
keep if sample==1
drop if alpha==-1
drop if alpha==2
*
twoway ///
(connected index alpha if timeframe==1, color(plg1)) ///
(rarea CI_upper CI_lower alpha if timeframe==1, color(plg1%10)) ///
(connected index alpha if timeframe==2, color(plr1)) ///
(rarea CI_upper CI_lower alpha if timeframe==2, color(plr1%10)) ///
(connected index alpha if timeframe==3, color(plr1)) ///
(rarea CI_upper CI_lower alpha if timeframe==3, color(plr1%10)) ///
, title("Wealth rank mobility") ///
ytitle("") ylabel(.2(.1).8) ///
xtitle("α") xlabel(-.5(.5)1.5) ///
legend(order(1 "2010 to 2016-17" 3 "2016-17 to 2020-21" 5 "2020 to 2026") pos(6) col(2)) ///
scale(1.2) name(assrank, replace)




********** INCOME VALUE
import excel "CF_income.xlsx", sheet("inc_HH") firstrow clear
label define timeframe 1"2010 - 2016-17" 2"2016-17 - 2020-21" 3"2020 to 2026"
label values timeframe timeframe
label define sample 1"Overall" 2"Downward" 3"Upward"
label values sample sample
keep if sample==1
drop if alpha==-1
drop if alpha==2
*
twoway ///
(connected index alpha if timeframe==1, color(plg1)) ///
(rarea CI_upper CI_lower alpha if timeframe==1, color(plg1%10)) ///
(connected index alpha if timeframe==2, color(plr1)) ///
(rarea CI_upper CI_lower alpha if timeframe==2, color(plr1%10)) ///
(connected index alpha if timeframe==3, color(plr1)) ///
(rarea CI_upper CI_lower alpha if timeframe==3, color(plr1%10)) ///
, title("Monthly income mobility") ///
ytitle("") ylabel(0(1)3) ///
xtitle("α") xlabel(-.5(.5)1.5) ///
legend(order(1 "2010 to 2016-17" 3 "2016-17 to 2020-21" 5 "2020 to 2026") pos(6) col(2)) ///
scale(1.2) name(incval, replace)







********** WEALTH VALUE
import excel "CF_wealth.xlsx", sheet("ass_HH") firstrow clear
label define timeframe 1"2010 - 2016-17" 2"2016-17 - 2020-21" 3"2020 to 2026"
label values timeframe timeframe
label define sample 1"Overall" 2"Downward" 3"Upward"
label values sample sample
keep if sample==1
drop if alpha==-1
drop if alpha==2
*
twoway ///
(connected index alpha if timeframe==1, color(plg1)) ///
(rarea CI_upper CI_lower alpha if timeframe==1, color(plg1%10)) ///
(connected index alpha if timeframe==2, color(plr1)) ///
(rarea CI_upper CI_lower alpha if timeframe==2, color(plr1%10)) ///
(connected index alpha if timeframe==3, color(plr1)) ///
(rarea CI_upper CI_lower alpha if timeframe==3, color(plr1%10)) ///
, title("Wealth mobility") ///
ytitle("") ylabel(0(1)3) ///
xtitle("α") xlabel(-.5(.5)1.5) ///
legend(order(1 "2010 to 2016-17" 3 "2016-17 to 2020-21" 5 "2020 to 2026") pos(6) col(2)) ///
scale(1.2) name(assval, replace)






********** Combine
grc1leg incrank assrank incval assval, col(2) name(combcomb, replace) note("{it:Note:} For 388 households in 2010 and 2016-2017, and 485 in 2016-2017 and 2020-2021.", size(vsmall))
graph export "graph_HH/CFgraph_HH.png", as(png) replace

****************************************
* END





