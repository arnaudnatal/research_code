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
* Attrition
****************************************
use"panel_v1", clear

keep HHID_panel year tot_income tot_weal tot_expe
rename tot_income income
rename tot_weal wealth
rename tot_expe expenses

reshape wide income wealth expenses, i(HHID_panel) j(year)

gen attrition2010=0
replace attrition2010=1 if income2010!=. & income2016==.
replace attrition2010=. if income2010==.
label define attrition2010 0"Recovered in 2016-2017" 1"Lost in 2016-2017"
label values attrition2010 attrition2010

gen attrition2016=0
replace attrition2016=1 if income2016!=. & income2020==.
replace attrition2016=. if income2016==.
label define attrition2016 0"Recovered in 2020-2021" 1"Lost in 2020-2021"
label values attrition2016 attrition2016

gen attrition2020=0
replace attrition2020=1 if income2020!=. & income2026==.
replace attrition2020=. if income2020==.
label define attrition2020 0"Recovered in 2026" 1"Lost in 2026"
label values attrition2020 attrition2020

* Income
tabstat income2010, stat(n mean median) by(attrition2010)
tabstat income2016, stat(n mean median) by(attrition2016)
tabstat income2020, stat(n mean median) by(attrition2020)
reg income2010 i.attrition2010
reg income2016 i.attrition2016
reg income2020 i.attrition2020

* Assets
tabstat wealth2010, stat(n mean median) by(attrition2010)
tabstat wealth2016, stat(n mean median) by(attrition2016)
tabstat wealth2020, stat(n mean median) by(attrition2020)
reg wealth2010 i.attrition2010
reg wealth2016 i.attrition2016
reg wealth2020 i.attrition2020

* Expenses
tabstat expenses2010, stat(n mean median) by(attrition2010)
tabstat expenses2016, stat(n mean median) by(attrition2016)
tabstat expenses2020, stat(n mean median) by(attrition2020)
reg expenses2010 i.attrition2010
reg expenses2016 i.attrition2016
reg expenses2020 i.attrition2020

****************************************
* END










****************************************
* Assets valuation
****************************************
use"panel_v1", clear

********** Land
tabstat land sizeownland if ownland==1, stat(n mean q) by(year)


********** Gold
tabstat gold goldquantity_HH, stat(n mean q) by(year)


/*
Le souci est que la terre et l'or ont pris de la valeur sans pour autant que la quantité augmente. Donc l'estimation de la richesse monétaire est délicate.

En outre, des grosses bases de données ont déjà la richesse (en score, pas en roupies) et les dépenses, mais pas les revenus. Donc, dans l'idée du papier pour l'ouvrage de l'IRD, un papier centré sur le revenu est le plus intéressant (et le plus facile cf le souci des actifs).
*/



****************************************
* END










****************************************
* Box plot
****************************************

********** Income
use"panel_v1", clear

*
tabstat tot_income, stat(p5 q p95 mean) by(time)

*
local var tot_income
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
ylabel(1/4, valuelabel angle(0) nogrid notick) xlabel(0(100)800) ///
xtitle("Total annual income (1,000 rupees)") ///
ytitle("") ///
scale(1) name(rel_h, replace) ///
note("{it:Note:} The lower whisker represents p5 and the upper whisker represents p95.", size(tiny))
drop med lqt uqt iqr mean l ls u us ls2 us2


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
ylabel(1/4, valuelabel angle(0) nogrid notick) xlabel(0(1000)10000) ///
xtitle("Total wealth (1,000 rupees)") ///
ytitle("") ///
scale(1) name(rel_h, replace) ///
note("{it:Note:} The lower whisker represents p5 and the upper whisker represents p95.", size(tiny))
drop med lqt uqt iqr mean l ls u us ls2 us2



********** Expenses
use"panel_v1", clear

*
tabstat tot_expe, stat(p5 q p95 mean) by(time)

*
local var tot_expe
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
ylabel(1/4, valuelabel angle(0) nogrid notick) xlabel(0(50)450) ///
xtitle("Annual expenses (1,000 rupees)") ///
ytitle("") ///
scale(1) name(rel_h, replace) ///
note("{it:Note:} The lower whisker represents p5 and the upper whisker represents p95.", size(tiny))
drop med lqt uqt iqr mean l ls u us ls2 us2



****************************************
* END
















****************************************
* Decile
****************************************

***** Income
use"panel_v1", clear

local var tot_income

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
legend(order(1 "2010" 2 "2016-17" 3 "2020-21" 4 "2025-26") pos(6) col(4)) name(inc, replace) scale(1.2)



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
legend(order(1 "2010" 2 "2016-17" 3 "2020-21" 4 "2025-26") pos(6) col(4)) name(weal, replace) scale(1.2)



***** Expenses
use"panel_v1", clear

local var tot_expe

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
, title("Share of total expenses by decile") ///
ytitle("Percent") ylabel(0(5)30) ///
xtitle("Decile of expenses") xlabel(1(1)10) ///
legend(order(1 "2010" 2 "2016-17" 3 "2020-21" 4 "2025-26") pos(6) col(4)) name(expe, replace) scale(1.2)


****************************************
* END




















****************************************
* Lorenz
****************************************

***** Income
use"panel_v1", clear

keep HHID_panel year tot_income
reshape wide tot_income, i(HHID_panel) j(year)
lorenz estimate tot_income2010 tot_income2016 tot_income2020 tot_income2026, gini
lorenz graph, overlay


***** Wealth
use"panel_v1", clear

keep HHID_panel year tot_weal
reshape wide tot_weal, i(HHID_panel) j(year)
lorenz estimate tot_weal2010 tot_weal2016 tot_weal2020 tot_weal2026, gini
lorenz graph, overlay



***** Expenses
use"panel_v1", clear

keep HHID_panel year tot_expe
reshape wide tot_expe, i(HHID_panel) j(year)
lorenz estimate tot_expe2010 tot_expe2016 tot_expe2020 tot_expe2026, gini
lorenz graph, overlay

****************************************
* END









****************************************
* Corr between measures
****************************************

********** 2010
use"panel_v1", clear
keep if year==2010
*
pwcorr tot_income tot_weal tot_expe, sig
spearman tot_income tot_weal tot_expe, stats(rho p)



********** 2016
use"panel_v1", clear
keep if year==2016
*
pwcorr tot_income tot_weal tot_expe, sig
spearman tot_income tot_weal tot_expe, stats(rho p)



********** 2020
use"panel_v1", clear
keep if year==2020
*
pwcorr tot_income tot_weal tot_expe, sig
spearman tot_income tot_weal tot_expe, stats(rho p)



********** 2026
use"panel_v1", clear
keep if year==2026
*
pwcorr tot_income tot_weal tot_expe, sig
spearman tot_income tot_weal tot_expe, stats(rho p)


****************************************
* END








/*
À partir des boxplots :
- Hausse des inégalités de revenu
- Baisse des inégalités de patrimoine
- Hausse des inégalités de dépense


Gini:
- Revenu : hausse jusqu'en 2020 puis baisse
- Patrimoine : hausse jusqu'en 2016 puis baisse
- Dépenses : hausse
*/











****************************************
* Time serie clust
****************************************

********** Prepa
use"panel_v1", clear

* Selection
keep HHID_panel time tot_income
rename tot_income income
replace income=1 if income==0

* Only panel
bys HHID_panel: gen  n=_N
ta n
keep if n==4
drop n

* Log
gen logincome=log(income)

* Reshape
reshape wide income logincome, i(HHID_panel) j(time)
order HHID_panel income1 income2 income3 income4

* Export
export delimited using "income", replace

********** R

********** Import
import delimited "indextrend.csv", clear
rename hhid_panel HHID_panel
drop v1
ta res


****************************************
* END














****************************************
* Time serie clust avec Stata
****************************************
use"panel_v1", clear

* Selection
keep HHID_panel time tot_income
rename tot_income income
replace income=1 if income==0

* Only panel
bys HHID_panel: gen  n=_N
ta n
keep if n==4
drop n

* Log
gen logincome=log(income)

* Reshape
reshape wide income logincome, i(HHID_panel) j(time)
order HHID_panel income1 income2 income3 income4

* CAH
cluster wardslinkage logincome1 logincome2 logincome3 logincome4, measure(L2squared)
*cluster dendrogram, cutnumber(100)
cluster gen cluster5=groups(5)
tab cluster5
br HHID_panel if cluster5==4
/*
Cluster 4 qui plonge
HHID_panel
ELA2
GOV32
GOV44
KAR27
KAR36
KOR1
KOR24
KOR37
KOR41
KOR44
KUV4
MAN52
NAT44
ORA8
ORA9
SEM40
*/


* Reshape
keep HHID_panel logincome* cluster5
reshape long logincome, j(time) i(HHID_panel)

gen year=.
replace year=2010 if time==1
replace year=2016 if time==2
replace year=2020 if time==3
replace year=2026 if time==4

* CI
bysort cluster5 year: egen med=median(logincome)
bysort cluster5 year: egen p25=pctile(logincome), p(25)
bysort cluster5 year: egen p75=pctile(logincome), p(75)
egen tag=tag(cluster5 year)
sort cluster5 HHID_panel year

* Graph with each HH
set graph off
forvalues i=1/5 {
preserve
keep if cluster5==`i'
twoway ///
(line logincome year, connect(L) lcolor(black%10)) ///
(connected med year if tag==1, sort lcolor(black) mcolor(black) msymbol(O) msize(small) lwidth(medium)), ///
xlabel(2010 2016 2020 2026) ///
xtitle("") ytitle("Log income") ///
title("Cluster `i'") ///
legend(order(1 "Households" 2 "Median") col(3) pos(6) off) ///
name(clust`i', replace)
restore
}

set graph on
graph combine clust1 clust2 clust3 clust4 clust5


* Graph with median
twoway ///
(connected med year if tag & cluster5==1, sort) ///
(connected med year if tag & cluster5==2, sort) ///
(connected med year if tag & cluster5==3, sort) ///
(connected med year if tag & cluster5==4, sort) ///
(connected med year if tag & cluster5==5, sort), ///
xtitle("") xlabel(2010 2016 2020 2026) ///
ytitle("Log income relative to 2010") ///
legend(order(1 "Cluster 1" 2 "Cluster 2" 3 "Cluster 3" 4 "Cluster 4" 5 "Cluster 5") col(3) pos(6)) 



****************************************
* END





