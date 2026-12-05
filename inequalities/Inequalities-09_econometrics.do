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
* Econo non parametrique
****************************************
use"panel_v1", clear

* Selection
keep panelvar year ///
month_tot_income_pc ///

* Clean
rename month_tot_income_pc income
replace income=10 if income==0
gen logincome=log(income)
tabstat logincome, stat(min p1 p5 p95 p99 max) by(year)

* Reshape
reshape wide logincome income, i(panelvar) j(year)

* 2010 - 2016
lpoly logincome2016 logincome2010, kernel(epanechnikov) degree(4) ci noscatter ///
addplot(function y=x, range(6 10.5)) ///
bwidth() pwidth() ///
xtitle("Log income (2010)") ytitle("Log income (2016-17)") ///
note("Bandwidth=, Pilot bandwidth=", size(vsmall)) ///
legend(off) name(p1, replace) scale(1.1)

* 2016 - 2020
lpoly logincome2020 logincome2016, kernel(epanechnikov) degree(4) ci noscatter ///
addplot(function y=x, range(4.5 10.5)) ///
bwidth() pwidth() ///
xtitle("Log income (2016-17)") ytitle("Log income (2020-21)") ///
note("Bandwidth=, Pilot bandwidth=", size(vsmall)) ///
legend(off) name(p2, replace) scale(1.1)

* 2020 - 2026
lpoly logincome2020 logincome2026, kernel(epanechnikov) degree(4) ci noscatter ///
addplot(function y=x, range(4 11)) ///
bwidth() pwidth() ///
xtitle("Log income (2020-21)") ytitle("Log income (2026)") ///
note("Bandwidth=, Pilot bandwidth=", size(vsmall)) ///
legend(off) name(p3, replace) scale(1.1)

* Combine
graph combine p1 p2 p3, col(3) name(loc, replace)

****************************************
* END





/*
Plusieurs choses dont il faut tenir compte : 
- Besoin d'estimer des time invariants coefficients (caste)
- Panel non cylindré
- Espace entre chaque vague est différent
- Endogéneité de certaines variables (possession foncière, or, etc.)
*/





****************************************
* Prepa
****************************************
use"panel_v1", clear

* Selection
keep HHID_panel panelvar year ///
month_tot_income_pc ///
dalit ///
HHsize HH_count_child goldquantity_HH ownland ///
head_age head_sex head_edulevel ///
dummycovid dummydemonetisation dummymarriage ///
sexratio nonworkersratio

* 
rename month_tot_income_pc income
replace income=10 if income==0
gen logincome=log(income)

*
gen head_women=0
replace head_women=1 if head_sex==2
ta head_sex head_women, m
drop head_sex

*
fre head_edulevel
recode head_edulevel (5=3) (4=3)
fre head_edulevel
ta head_edulevel, gen(head_educ)
drop head_edulevel
drop head_educ1

* Cleaning
order HHID_panel panelvar year income logincome ///
ownland goldquantity_HH ///
HHsize HH_count_child nonworkersratio sexratio ///
head_age head_women head_educ2 head_educ3 head_educ4 ///
dummymarriage dummydemonetisation dummycovid ///
dalit
rename goldquantity_HH gold
rename HH_count_child hhchild
rename HHsize hhsize

* Time
gen time=.
replace time=1 if year==2010
replace time=2 if year==2016
replace time=3 if year==2020
replace time=4 if year==2026
order time, after(year)

* Save
save"econo_v1", replace
****************************************
* END
















****************************************
* Lag à la main
****************************************
use"econo_v1", clear

* Lag à la main
bys HHID_panel: gen n=_N
drop if n==1
xtset panelvar year
foreach x in ownland gold logincome {
gen lag_`x'=.
replace lag_`x'=L6.`x' if year==2016
replace lag_`x'=L4.`x' if year==2020
replace lag_`x'=L6.`x' if year==2026
order lag_`x', after(`x')
}
drop if lag_ownland==.
ta year

* Time var
replace time=time-1

*** panelvar year
xtset panelvar year

* Pooled OLS
reg logincome lag_logincome ///
hhsize hhchild sexratio ///
head_age head_women head_educ2 head_educ3 head_educ4 ///
dummymarriage lag_ownland lag_gold dalit
est store pooled

* FE
xtreg logincome lag_logincome ///
hhsize hhchild sexratio ///
head_age head_women head_educ2 head_educ3 head_educ4 ///
dummymarriage lag_ownland lag_gold dalit ///
, fe
est store fe


*** panelvar year
xtset panelvar time

* ML-SEM
xtdpdml logincome ///
hhsize hhchild sexratio ///
head_age head_women head_educ2 head_educ3 head_educ4 ///
dummymarriage ///
, pre(lag_ownland lag_gold) inv(dalit)
est store mlsem

****************************************
* END




















****************************************
* Avec L.
****************************************
use"econo_v1", clear


*** panelvar year
xtset panelvar time

* FE
xtreg logincome L.logincome ///
hhsize hhchild sexratio ///
head_age head_women head_educ2 head_educ3 head_educ4 ///
dummymarriage L.ownland L.gold dalit ///
, fe
est store fe2

* ML-SEM
xtdpdml logincome ///
hhsize hhchild sexratio ///
head_age head_women head_educ2 head_educ3 head_educ4 ///
dummymarriage ///
, pre(L.ownland L.gold) inv(dalit)
est store mlsem2

****************************************
* END









****************************************
* DiNardo
****************************************
use"econo_v1", clear

dfl ownland hhsize, outcome(logincome)




****************************************
* END







****************************************
* RIF
****************************************
use"econo_v1", clear

drop if year>2016
ta year
oaxaca_rif logincome ///
hhsize hhchild sexratio ///
head_age head_women head_educ2 head_educ3 head_educ4 ///
dummymarriage ownland gold dalit ///
,by(year) rif(gini)



****************************************
* END





****************************************
* Chernozhukov, Victor, Iván Fernández-Val, Blaise Melly. 2013. Inference on Counterfactual Distributions. Econometrica 81(6):2205–2268.
****************************************
use"econo_v1", clear

drop if year>2016
cdist logincome hhsize hhchild sexratio, by(year) statistics(mean variance iqr(10 90) gini) islog vce(bootstrap, seed(1))
cdist decomp, average


****************************************
* END




* set time
ta year

xtset panelvar time
*
xtreg logincome L.logincome ///
hhsize hhchild sexratio ///
head_age head_women head_educ2 head_educ3 head_educ4 ///
dummymarriage L.ownland L.gold dalit ///
, fe
est store fetime



* ML-SEM
xtdpdml logincome ///
hhsize hhchild sexratio ///
head_age head_women head_educ2 head_educ3 head_educ4 ///
dummymarriage ///
, pre(L.ownland L.gold) inv(dalit)
est store mlsem2



***** Autres méthodes
* Sasaki & Yin (2017)
/*
xtusreg 

Sasaki, Y. & Xin, Y. (2017): Unequal Spacing in Dynamic Panel Data: Identification and Estimation. Journal of Econometrics 196 (2), pp. 320-330.
Mais ne fonctionne pas car on ne satisfait pas US spacing.
*/


* Arellano-Bond
/*
Panel trop court pour ca
*/
/*
xtabond logincome ///
hhsize hhchild sexratio ///
head_age head_women head_educ2 head_educ3 head_educ4 ///
dummymarriage dalit ownland gold
est store abond
*/

****************************************
* END
