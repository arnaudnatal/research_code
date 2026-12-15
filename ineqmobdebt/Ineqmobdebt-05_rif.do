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
* Cleaning
****************************************
use"panel_v1", clear

* Rename
drop land gold
rename goldquantity_HH gold
rename day_tot_income_pc_ppp income
rename ownland land
rename HHsize hhsize
rename HH_count_child nbchild
rename savi saving

* Debt
rename loanbalance debtbalance

* Head sex
gen head_women=0
replace head_women=1 if head_sex==2
ta head_sex head_women, m
drop head_sex

* Head educ
fre head_edulevel
recode head_edulevel (5=3) (4=3)
fre head_edulevel
ta head_edulevel, gen(head_educ)
drop head_edulevel

* Head age sq
gen head_agesq=head_age*head_age

* Head age cat
ta head_age
gen head_agecat=.
label define head_agecat 1"Less than 30" 2"30 to 40" 3"40 to 50" 4"50 to 60" 5"60 to 70" 6"70 or more"
label values head_agecat head_agecat
replace head_agecat=1 if head_age<30
replace head_agecat=2 if head_age>=30 & head_age<40
replace head_agecat=3 if head_age>=40 & head_age<50
replace head_agecat=4 if head_age>=50 & head_age<60
replace head_agecat=5 if head_age>=60 & head_age<70
replace head_agecat=6 if head_age>=70
ta head_age head_agecat, m
ta head_agecat year, col nofreq
ta head_agecat, gen(head_agecat)

* Head married
fre head_maritalstatus
gen head_nonmarried=.
replace head_nonmarried=0 if head_maritalstatus==1
replace head_nonmarried=1 if head_maritalstatus==2
replace head_nonmarried=1 if head_maritalstatus==3
replace head_nonmarried=1 if head_maritalstatus==4
ta head_maritalstatus head_nonmarried

* House owner
gen nohouseowner=.
replace nohouseowner=0 if house==1
replace nohouseowner=0 if house==2
replace nohouseowner=0 if house==3
replace nohouseowner=1 if house==4
replace nohouseowner=0 if house==77
ta house nohouseowner

* Villageid
ta villageid, gen(loc_)

* Caste
ta caste, gen(caste_)

* Lag
xtset panelvar year
foreach x in land gold income debtbalance saving {
gen lag_`x'=.
replace lag_`x'=L6.`x' if year==2016
replace lag_`x'=L4.`x' if year==2020
replace lag_`x'=L6.`x' if year==2026
order lag_`x', after(`x')
}

*
keep panelvar time year nbwave income ///
lag_land land lag_gold gold lag_income lag_debtbalance debtbalance lag_saving saving ///
dummymarriage dummydemonetisation dummycovid ///
head_agecat1 head_agecat2 head_agecat3 head_agecat4 head_agecat5 head_agecat6 head_women head_educ1 head_educ2 head_educ3 head_educ4 head_nonmarried ///
nohouseowner nonworkersratio dependencyratio sexratio hhsize nbchild ///
loc_1 loc_2 loc_3 loc_4 loc_5 loc_6 loc_7 loc_8 loc_9 loc_10 ///
caste_1 caste_2 caste_3

mdesc

xtset, clear


save"rif_analysis_v1", replace
****************************************
* END












	

/*
****************************************
* RIF cross section
****************************************
use"rif_analysis_v1", clear

global head 
global HH hhsize nbchild sexratio nonworkersratio caste_2 caste_3
global shocks dummymarriage dummydemonetisation dummycovid
global lagecon lag_land lag_gold lag_dsr lag_saving nohouseowner
global econ land gold dsr saving nohouseowner
global loc normalize(loc_1 loc_2 loc_3 loc_4 loc_5 loc_6 loc_7 loc_8 loc_9 loc_10)


********** Gini	
foreach y in 2010 2016 2020 2026 {
rifhdreg income ///
head_age head_agesq head_women head_nonmarried  ///
if year==`y', ///
rif(gini)
}


********** Theil	
foreach y in 2010 2016 2020 2026 {
rifhdreg income $HH $head $econ $shocks $loc if year==`y', rif(entropy(1))
}


****************************************
* END
*/













****************************************
* RIF longitudinal Gini
****************************************
use"rif_analysis_v1", clear

/*
The default number of bootstrap replications is sometimes set at 50 to minimize computation time, but this is typically too low for results in a paper. Cameron & Trivedi (2005) suggest 400 replications when the bootstrap is used to calculate standard errors, though for other uses (e.g., confidence intervals), more replications are typically needed. While very large numbers of replications are theoretically beneficial, since the procedure assumes an infinite number of observations and replications, in practice the bootstrap converges in terms of the number of replications quickly and a finite number of replications is sufficient.

Cameron, A. Colin, and Pravin K. Trivedi. 2005. “Microeconometrics: Methods and Applications.” Cambridge: Cambridge University Press.
*/

********** 2010 / 2016
preserve
keep if year==2010 | year==2016
local name Gini_1016
*
bootstrap, reps(400) seed(123) cluster(panelvar) idcluster(bootid): ///
oaxaca_rif income ///
hhsize nbchild sexratio nonworkersratio ///
(Caste: normalize(caste_1 caste_2 caste_3)) ///
(Age: normalize(head_agecat1 head_agecat2 head_agecat3 head_agecat4 head_agecat5 head_agecat6)) head_women head_nonmarried (Edu: normalize(head_educ1 head_educ2 head_educ3 head_educ4)) ///
land gold saving ///
debtbalance ///
(Village: normalize(loc_1 loc_2 loc_3 loc_4 loc_5 loc_6 loc_7 loc_8 loc_9 loc_10)) ///
, by(year) rif(gini) swap relax
*
estimates store `name'
*
*set graph off
coefplot ///
(`name', keep(explained:*) asequation(Effects) label("Composition effect")) ///
(`name', keep(unexplained:*) asequation(Effects) label("Structure effect")), ///
horizontal noeqlabels levels(95) rescale(100) xline(0, lcolor(gs8) lpattern(dash)) ///
drop(*:_cons) ///
order(hhsize nbchild sexratio nonworkersratio Caste Age head_women head_nonmarried Edu land gold saving debtbalance Village) ///
coeflabels(hhsize="Household size" nbchild="Nb children" sexratio="Sex ratio" nonworkersratio="Non-workers ratio" Caste="Caste" Age="Head age" head_women="Head women" head_nonmarried="Head non-married" Edu="Head education" land="Landowner" gold="Gold quantity" saving="Saving amount" debtbalance="Debt balance" Village="Village") ///
legend(rows(1) position(6)) ///
xtitle("Contribution") ///
title("`name'") ///
graphregion(color(white)) ///
bgcolor(white) ///
name(g_`name', replace)
restore



********** 2016 / 2020
preserve
keep if year==2016 | year==2020
local name Gini_1620
*
bootstrap, reps(400) seed(123) cluster(panelvar) idcluster(bootid): ///
oaxaca_rif income ///
hhsize nbchild sexratio nonworkersratio ///
(Caste: normalize(caste_1 caste_2 caste_3)) ///
(Age: normalize(head_agecat1 head_agecat2 head_agecat3 head_agecat4 head_agecat5 head_agecat6)) head_women head_nonmarried (Edu: normalize(head_educ1 head_educ2 head_educ3 head_educ4)) ///
land gold saving ///
debtbalance ///
(Village: normalize(loc_1 loc_2 loc_3 loc_4 loc_5 loc_6 loc_7 loc_8 loc_9 loc_10)) ///
, by(year) rif(gini) swap relax
*
estimates store `name'
*
*set graph off
coefplot ///
(`name', keep(explained:*) asequation(Effects) label("Composition effect")) ///
(`name', keep(unexplained:*) asequation(Effects) label("Structure effect")), ///
horizontal noeqlabels levels(95) rescale(100) xline(0, lcolor(gs8) lpattern(dash)) ///
drop(*:_cons) ///
order(hhsize nbchild sexratio nonworkersratio Caste Age head_women head_nonmarried Edu land gold saving debtbalance Village) ///
coeflabels(hhsize="Household size" nbchild="Nb children" sexratio="Sex ratio" nonworkersratio="Non-workers ratio" Caste="Caste" Age="Head age" head_women="Head women" head_nonmarried="Head non-married" Edu="Head education" land="Landowner" gold="Gold quantity" saving="Saving amount" debtbalance="Debt balance" Village="Village") ///
legend(rows(1) position(6)) ///
xtitle("Contribution") ///
title("`name'") ///
graphregion(color(white)) ///
bgcolor(white) ///
name(g_`name', replace)
restore




********** 2020 / 2026
preserve
keep if year==2020 | year==2026
local name Gini_2026
*
bootstrap, reps(400) seed(123) cluster(panelvar) idcluster(bootid): ///
oaxaca_rif income ///
hhsize nbchild sexratio nonworkersratio ///
(Caste: normalize(caste_1 caste_2 caste_3)) ///
(Age: normalize(head_agecat1 head_agecat2 head_agecat3 head_agecat4 head_agecat5 head_agecat6)) head_women head_nonmarried (Edu: normalize(head_educ1 head_educ2 head_educ3 head_educ4)) ///
land gold saving ///
debtbalance ///
(Village: normalize(loc_1 loc_2 loc_3 loc_4 loc_5 loc_6 loc_7 loc_8 loc_9 loc_10)) ///
, by(year) rif(gini) swap relax
*
estimates store `name'
*
*set graph off
coefplot ///
(`name', keep(explained:*) asequation(Effects) label("Composition effect")) ///
(`name', keep(unexplained:*) asequation(Effects) label("Structure effect")), ///
horizontal noeqlabels levels(95) rescale(100) xline(0, lcolor(gs8) lpattern(dash)) ///
drop(*:_cons) ///
order(hhsize nbchild sexratio nonworkersratio Caste Age head_women head_nonmarried Edu land gold saving debtbalance Village) ///
coeflabels(hhsize="Household size" nbchild="Nb children" sexratio="Sex ratio" nonworkersratio="Non-workers ratio" Caste="Caste" Age="Head age" head_women="Head women" head_nonmarried="Head non-married" Edu="Head education" land="Landowner" gold="Gold quantity" saving="Saving amount" debtbalance="Debt balance" Village="Village") ///
legend(rows(1) position(6)) ///
xtitle("Contribution") ///
title("`name'") ///
graphregion(color(white)) ///
bgcolor(white) ///
name(g_`name', replace)
restore




********** 2010 / 2026
preserve
keep if year==2010 | year==2026
local name Gini_1026
*
bootstrap, reps(400) seed(123) cluster(panelvar) idcluster(bootid): ///
oaxaca_rif income ///
hhsize nbchild sexratio nonworkersratio ///
(Caste: normalize(caste_1 caste_2 caste_3)) ///
(Age: normalize(head_agecat1 head_agecat2 head_agecat3 head_agecat4 head_agecat5 head_agecat6)) head_women head_nonmarried (Edu: normalize(head_educ1 head_educ2 head_educ3 head_educ4)) ///
land gold saving ///
debtbalance ///
(Village: normalize(loc_1 loc_2 loc_3 loc_4 loc_5 loc_6 loc_7 loc_8 loc_9 loc_10)) ///
, by(year) rif(gini) swap relax
*
estimates store `name'
*
*set graph off
coefplot ///
(`name', keep(explained:*) asequation(Effects) label("Composition effect")) ///
(`name', keep(unexplained:*) asequation(Effects) label("Structure effect")), ///
horizontal noeqlabels levels(95) rescale(100) xline(0, lcolor(gs8) lpattern(dash)) ///
drop(*:_cons) ///
order(hhsize nbchild sexratio nonworkersratio Caste Age head_women head_nonmarried Edu land gold saving debtbalance Village) ///
coeflabels(hhsize="Household size" nbchild="Nb children" sexratio="Sex ratio" nonworkersratio="Non-workers ratio" Caste="Caste" Age="Head age" head_women="Head women" head_nonmarried="Head non-married" Edu="Head education" land="Landowner" gold="Gold quantity" saving="Saving amount" debtbalance="Debt balance" Village="Village") ///
legend(rows(1) position(6)) ///
xtitle("Contribution") ///
title("`name'") ///
graphregion(color(white)) ///
bgcolor(white) ///
name(g_`name', replace)
restore


grc1leg g_Gini_1026 g_Gini_1016 g_Gini_1620 g_Gini_2026, col(2) name(comb_gini, replace)

****************************************
* END















****************************************
* RIF longitudinal general entropy -1
****************************************
cls
use"rif_analysis_v1", clear

*ge(-1)

********** 2010 / 2016
preserve
keep if year==2010 | year==2016
local name GE_1_1016
*
bootstrap, reps(400) seed(123) cluster(panelvar) idcluster(bootid): ///
oaxaca_rif income ///
hhsize nbchild sexratio nonworkersratio ///
(Caste: normalize(caste_1 caste_2 caste_3)) ///
(Age: normalize(head_agecat1 head_agecat2 head_agecat3 head_agecat4 head_agecat5 head_agecat6)) head_women head_nonmarried (Edu: normalize(head_educ1 head_educ2 head_educ3 head_educ4)) ///
land gold saving ///
debtbalance ///
(Village: normalize(loc_1 loc_2 loc_3 loc_4 loc_5 loc_6 loc_7 loc_8 loc_9 loc_10)) ///
, by(year) rif(entropy(-1)) swap relax
*
estimates store `name'
*
*set graph off
coefplot ///
(`name', keep(explained:*) asequation(Effects) label("Composition effect")) ///
(`name', keep(unexplained:*) asequation(Effects) label("Structure effect")), ///
horizontal noeqlabels levels(95) rescale(100) xline(0, lcolor(gs8) lpattern(dash)) ///
drop(*:_cons) ///
order(hhsize nbchild sexratio nonworkersratio Caste Age head_women head_nonmarried Edu land gold saving debtbalance Village) ///
coeflabels(hhsize="Household size" nbchild="Nb children" sexratio="Sex ratio" nonworkersratio="Non-workers ratio" Caste="Caste" Age="Head age" head_women="Head women" head_nonmarried="Head non-married" Edu="Head education" land="Landowner" gold="Gold quantity" saving="Saving amount" debtbalance="Debt balance" Village="Village") ///
legend(rows(1) position(6)) ///
xtitle("Contribution") ///
title("`name'") ///
graphregion(color(white)) ///
bgcolor(white) ///
name(g_`name', replace)
restore



********** 2016 / 2020
preserve
keep if year==2016 | year==2020
local name GE_1_1620
*
bootstrap, reps(400) seed(123) cluster(panelvar) idcluster(bootid): ///
oaxaca_rif income ///
hhsize nbchild sexratio nonworkersratio ///
(Caste: normalize(caste_1 caste_2 caste_3)) ///
(Age: normalize(head_agecat1 head_agecat2 head_agecat3 head_agecat4 head_agecat5 head_agecat6)) head_women head_nonmarried (Edu: normalize(head_educ1 head_educ2 head_educ3 head_educ4)) ///
land gold saving ///
debtbalance ///
(Village: normalize(loc_1 loc_2 loc_3 loc_4 loc_5 loc_6 loc_7 loc_8 loc_9 loc_10)) ///
, by(year) rif(entropy(-1)) swap relax
*
estimates store `name'
*
*set graph off
coefplot ///
(`name', keep(explained:*) asequation(Effects) label("Composition effect")) ///
(`name', keep(unexplained:*) asequation(Effects) label("Structure effect")), ///
horizontal noeqlabels levels(95) rescale(100) xline(0, lcolor(gs8) lpattern(dash)) ///
drop(*:_cons) ///
order(hhsize nbchild sexratio nonworkersratio Caste Age head_women head_nonmarried Edu land gold saving debtbalance Village) ///
coeflabels(hhsize="Household size" nbchild="Nb children" sexratio="Sex ratio" nonworkersratio="Non-workers ratio" Caste="Caste" Age="Head age" head_women="Head women" head_nonmarried="Head non-married" Edu="Head education" land="Landowner" gold="Gold quantity" saving="Saving amount" debtbalance="Debt balance" Village="Village") ///
legend(rows(1) position(6)) ///
xtitle("Contribution") ///
title("`name'") ///
graphregion(color(white)) ///
bgcolor(white) ///
name(g_`name', replace)
restore




********** 2020 / 2026
preserve
keep if year==2020 | year==2026
local name GE_1_2026
*
bootstrap, reps(400) seed(123) cluster(panelvar) idcluster(bootid): ///
oaxaca_rif income ///
hhsize nbchild sexratio nonworkersratio ///
(Caste: normalize(caste_1 caste_2 caste_3)) ///
(Age: normalize(head_agecat1 head_agecat2 head_agecat3 head_agecat4 head_agecat5 head_agecat6)) head_women head_nonmarried (Edu: normalize(head_educ1 head_educ2 head_educ3 head_educ4)) ///
land gold saving ///
debtbalance ///
(Village: normalize(loc_1 loc_2 loc_3 loc_4 loc_5 loc_6 loc_7 loc_8 loc_9 loc_10)) ///
, by(year) rif(entropy(-1)) swap relax
*
estimates store `name'
*
*set graph off
coefplot ///
(`name', keep(explained:*) asequation(Effects) label("Composition effect")) ///
(`name', keep(unexplained:*) asequation(Effects) label("Structure effect")), ///
horizontal noeqlabels levels(95) rescale(100) xline(0, lcolor(gs8) lpattern(dash)) ///
drop(*:_cons) ///
order(hhsize nbchild sexratio nonworkersratio Caste Age head_women head_nonmarried Edu land gold saving debtbalance Village) ///
coeflabels(hhsize="Household size" nbchild="Nb children" sexratio="Sex ratio" nonworkersratio="Non-workers ratio" Caste="Caste" Age="Head age" head_women="Head women" head_nonmarried="Head non-married" Edu="Head education" land="Landowner" gold="Gold quantity" saving="Saving amount" debtbalance="Debt balance" Village="Village") ///
legend(rows(1) position(6)) ///
xtitle("Contribution") ///
title("`name'") ///
graphregion(color(white)) ///
bgcolor(white) ///
name(g_`name', replace)
restore




********** 2010 / 2026
preserve
keep if year==2010 | year==2026
local name GE_1_1026
*
bootstrap, reps(400) seed(123) cluster(panelvar) idcluster(bootid): ///
oaxaca_rif income ///
hhsize nbchild sexratio nonworkersratio ///
(Caste: normalize(caste_1 caste_2 caste_3)) ///
(Age: normalize(head_agecat1 head_agecat2 head_agecat3 head_agecat4 head_agecat5 head_agecat6)) head_women head_nonmarried (Edu: normalize(head_educ1 head_educ2 head_educ3 head_educ4)) ///
land gold saving ///
debtbalance ///
(Village: normalize(loc_1 loc_2 loc_3 loc_4 loc_5 loc_6 loc_7 loc_8 loc_9 loc_10)) ///
, by(year) rif(entropy(-1)) swap relax
*
estimates store `name'
*
*set graph off
coefplot ///
(`name', keep(explained:*) asequation(Effects) label("Composition effect")) ///
(`name', keep(unexplained:*) asequation(Effects) label("Structure effect")), ///
horizontal noeqlabels levels(95) rescale(100) xline(0, lcolor(gs8) lpattern(dash)) ///
drop(*:_cons) ///
order(hhsize nbchild sexratio nonworkersratio Caste Age head_women head_nonmarried Edu land gold saving debtbalance Village) ///
coeflabels(hhsize="Household size" nbchild="Nb children" sexratio="Sex ratio" nonworkersratio="Non-workers ratio" Caste="Caste" Age="Head age" head_women="Head women" head_nonmarried="Head non-married" Edu="Head education" land="Landowner" gold="Gold quantity" saving="Saving amount" debtbalance="Debt balance" Village="Village") ///
legend(rows(1) position(6)) ///
xtitle("Contribution") ///
title("`name'") ///
graphregion(color(white)) ///
bgcolor(white) ///
name(g_`name', replace)
restore


grc1leg g_GE_1_1026 g_GE_1_1016 g_GE_1_1620 g_GE_1_2026, col(2) name(comb_ge_1, replace)

****************************************
* END

























****************************************
* RIF longitudinal general entropy
****************************************
use"rif_analysis_v1", clear

forvalues i=2/2 {

********** 2010 / 2016
preserve
keep if year==2010 | year==2016
local name GE`i'_1016
*
bootstrap, reps(400) seed(123) cluster(panelvar) idcluster(bootid): ///
oaxaca_rif income ///
hhsize nbchild sexratio nonworkersratio ///
(Caste: normalize(caste_1 caste_2 caste_3)) ///
(Age: normalize(head_agecat1 head_agecat2 head_agecat3 head_agecat4 head_agecat5 head_agecat6)) head_women head_nonmarried (Edu: normalize(head_educ1 head_educ2 head_educ3 head_educ4)) ///
land gold saving ///
debtbalance ///
(Village: normalize(loc_1 loc_2 loc_3 loc_4 loc_5 loc_6 loc_7 loc_8 loc_9 loc_10)) ///
, by(year) rif(entropy(`i')) swap relax
*
estimates store `name'
*
*set graph off
coefplot ///
(`name', keep(explained:*) asequation(Effects) label("Composition effect")) ///
(`name', keep(unexplained:*) asequation(Effects) label("Structure effect")), ///
horizontal noeqlabels levels(95) rescale(100) xline(0, lcolor(gs8) lpattern(dash)) ///
drop(*:_cons) ///
order(hhsize nbchild sexratio nonworkersratio Caste Age head_women head_nonmarried Edu land gold saving debtbalance Village) ///
coeflabels(hhsize="Household size" nbchild="Nb children" sexratio="Sex ratio" nonworkersratio="Non-workers ratio" Caste="Caste" Age="Head age" head_women="Head women" head_nonmarried="Head non-married" Edu="Head education" land="Landowner" gold="Gold quantity" saving="Saving amount" debtbalance="Debt balance" Village="Village") ///
legend(rows(1) position(6)) ///
xtitle("Contribution") ///
title("`name'") ///
graphregion(color(white)) ///
bgcolor(white) ///
name(g_`name', replace)
restore



********** 2016 / 2020
preserve
keep if year==2016 | year==2020
local name GE`i'_1620
*
bootstrap, reps(400) seed(123) cluster(panelvar) idcluster(bootid): ///
oaxaca_rif income ///
hhsize nbchild sexratio nonworkersratio ///
(Caste: normalize(caste_1 caste_2 caste_3)) ///
(Age: normalize(head_agecat1 head_agecat2 head_agecat3 head_agecat4 head_agecat5 head_agecat6)) head_women head_nonmarried (Edu: normalize(head_educ1 head_educ2 head_educ3 head_educ4)) ///
land gold saving ///
debtbalance ///
(Village: normalize(loc_1 loc_2 loc_3 loc_4 loc_5 loc_6 loc_7 loc_8 loc_9 loc_10)) ///
, by(year) rif(entropy(`i')) swap relax
*
estimates store `name'
*
*set graph off
coefplot ///
(`name', keep(explained:*) asequation(Effects) label("Composition effect")) ///
(`name', keep(unexplained:*) asequation(Effects) label("Structure effect")), ///
horizontal noeqlabels levels(95) rescale(100) xline(0, lcolor(gs8) lpattern(dash)) ///
drop(*:_cons) ///
order(hhsize nbchild sexratio nonworkersratio Caste Age head_women head_nonmarried Edu land gold saving debtbalance Village) ///
coeflabels(hhsize="Household size" nbchild="Nb children" sexratio="Sex ratio" nonworkersratio="Non-workers ratio" Caste="Caste" Age="Head age" head_women="Head women" head_nonmarried="Head non-married" Edu="Head education" land="Landowner" gold="Gold quantity" saving="Saving amount" debtbalance="Debt balance" Village="Village") ///
legend(rows(1) position(6)) ///
xtitle("Contribution") ///
title("`name'") ///
graphregion(color(white)) ///
bgcolor(white) ///
name(g_`name', replace)
restore




********** 2020 / 2026
preserve
keep if year==2020 | year==2026
local name GE`i'_2026
*
bootstrap, reps(400) seed(123) cluster(panelvar) idcluster(bootid): ///
oaxaca_rif income ///
hhsize nbchild sexratio nonworkersratio ///
(Caste: normalize(caste_1 caste_2 caste_3)) ///
(Age: normalize(head_agecat1 head_agecat2 head_agecat3 head_agecat4 head_agecat5 head_agecat6)) head_women head_nonmarried (Edu: normalize(head_educ1 head_educ2 head_educ3 head_educ4)) ///
land gold saving ///
debtbalance ///
(Village: normalize(loc_1 loc_2 loc_3 loc_4 loc_5 loc_6 loc_7 loc_8 loc_9 loc_10)) ///
, by(year) rif(entropy(`i')) swap relax
*
estimates store `name'
*
*set graph off
coefplot ///
(`name', keep(explained:*) asequation(Effects) label("Composition effect")) ///
(`name', keep(unexplained:*) asequation(Effects) label("Structure effect")), ///
horizontal noeqlabels levels(95) rescale(100) xline(0, lcolor(gs8) lpattern(dash)) ///
drop(*:_cons) ///
order(hhsize nbchild sexratio nonworkersratio Caste Age head_women head_nonmarried Edu land gold saving debtbalance Village) ///
coeflabels(hhsize="Household size" nbchild="Nb children" sexratio="Sex ratio" nonworkersratio="Non-workers ratio" Caste="Caste" Age="Head age" head_women="Head women" head_nonmarried="Head non-married" Edu="Head education" land="Landowner" gold="Gold quantity" saving="Saving amount" debtbalance="Debt balance" Village="Village") ///
legend(rows(1) position(6)) ///
xtitle("Contribution") ///
title("`name'") ///
graphregion(color(white)) ///
bgcolor(white) ///
name(g_`name', replace)
restore




********** 2010 / 2026
preserve
keep if year==2010 | year==2026
local name GE`i'_1026
*
bootstrap, reps(400) seed(123) cluster(panelvar) idcluster(bootid): ///
oaxaca_rif income ///
hhsize nbchild sexratio nonworkersratio ///
(Caste: normalize(caste_1 caste_2 caste_3)) ///
(Age: normalize(head_agecat1 head_agecat2 head_agecat3 head_agecat4 head_agecat5 head_agecat6)) head_women head_nonmarried (Edu: normalize(head_educ1 head_educ2 head_educ3 head_educ4)) ///
land gold saving ///
debtbalance ///
(Village: normalize(loc_1 loc_2 loc_3 loc_4 loc_5 loc_6 loc_7 loc_8 loc_9 loc_10)) ///
, by(year) rif(entropy(`i')) swap relax
*
estimates store `name'
*
*set graph off
coefplot ///
(`name', keep(explained:*) asequation(Effects) label("Composition effect")) ///
(`name', keep(unexplained:*) asequation(Effects) label("Structure effect")), ///
horizontal noeqlabels levels(95) rescale(100) xline(0, lcolor(gs8) lpattern(dash)) ///
drop(*:_cons) ///
order(hhsize nbchild sexratio nonworkersratio Caste Age head_women head_nonmarried Edu land gold saving debtbalance Village) ///
coeflabels(hhsize="Household size" nbchild="Nb children" sexratio="Sex ratio" nonworkersratio="Non-workers ratio" Caste="Caste" Age="Head age" head_women="Head women" head_nonmarried="Head non-married" Edu="Head education" land="Landowner" gold="Gold quantity" saving="Saving amount" debtbalance="Debt balance" Village="Village") ///
legend(rows(1) position(6)) ///
xtitle("Contribution") ///
title("`name'") ///
graphregion(color(white)) ///
bgcolor(white) ///
name(g_`name', replace)
restore


grc1leg g_GE`i'_1026 g_GE`i'_1016 g_GE`i'_1620 g_GE`i'_2026, col(2) name(comb_ge`i', replace)
}

****************************************
* END
















****************************************
* Graph export
****************************************

*
graph display comb_gini
graph export "graph/comb_gini.png", as(png) replace
*
graph display comb_ge_1
graph export "graph/comb_ge_1.png", as(png) replace
*
graph display comb_ge0
graph export "graph/comb_ge0.png", as(png) replace
*
graph display comb_ge1
graph export "graph/comb_ge1.png", as(png) replace
*
graph display comb_ge2
graph export "graph/comb_ge2.png", as(png) replace


****************************************
* END
