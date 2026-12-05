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
* Time serie clust avec Stata
****************************************
use"panel_v1", clear

* Selection
keep HHID_panel time month_tot_income_pc
rename month_tot_income_pc income
replace income=1 if income==0

* Only panel
bys HHID_panel: gen  n=_N
ta n
keep if n==4
drop n
count

* Log
gen logincome=log(income)

* Reshape
reshape wide income logincome, i(HHID_panel) j(time)
order HHID_panel income1 income2 income3 income4


********** CAH sur log income
/*
gen verif=0
replace verif=1 if HHID_panel=="KAR27"
replace verif=1 if HHID_panel=="KOR1"
replace verif=1 if HHID_panel=="KOR24"
replace verif=1 if HHID_panel=="KOR44"
replace verif=1 if HHID_panel=="KUV4"
replace verif=1 if HHID_panel=="MAN52"
replace verif=1 if HHID_panel=="ORA8"
drop if verif==1
*Avec ou sans ca ne change rien
*/
cluster wardslinkage logincome1 logincome2 logincome3 logincome4, measure(L2squared)
cluster dendrogram, cutnumber(100)
graph export "graph/dendro.png", as(png) replace
cluster gen cluster=groups(4)
tab cluster


********** Reformatage des données
* Reshape
keep HHID_panel logincome* cluster
reshape long logincome, j(time) i(HHID_panel)
*
gen year=.
replace year=2010 if time==1
replace year=2016 if time==2
replace year=2020 if time==3
replace year=2026 if time==4


********** Graph cluster
* Median
bysort cluster year: egen med=median(logincome)
egen tag=tag(cluster year)
sort cluster HHID_panel year

/*
Poverty threshold :
- Extreme pauvreté à 3 USD --> 7.5 (ln monthly per capita)
- LMIC (Inde) à 4.2 USD --> 7.83 (ln monthly per capita)
*/

* Graph with each HH
set graph off
forvalues i=1/4 {
preserve
keep if cluster==`i'
twoway ///
(line logincome year, connect(L) lcolor(black%5)) ///
(connected med year if tag==1, sort lcolor(black) mcolor(black) msymbol(O) msize(small) lwidth(medium) yline(7.5 7.83, lcolor(red) lpattern(dash))), ///
xlabel(2010 2016 2020 2026) ///
xtitle("") ///
ytitle("Log income") ylabel() ///
title("Cluster `i'") ///
legend(order(1 "Households" 2 "Median") col(3) pos(6) off) ///
name(clust`i', replace)
restore
}

set graph on
graph combine clust1 clust2 clust3 clust4, col(2) name(inc, replace)
graph export "graph/trends.png", as(png) replace

/*
* Graph with median
twoway ///
(connected med year if tag & cluster==1, sort yline(7.5 7.83, lcolor(red) lpattern(dash))) ///
(connected med year if tag & cluster==2, sort) ///
(connected med year if tag & cluster==3, sort) ///
(connected med year if tag & cluster==4, sort), ///
xtitle("") xlabel(2010 2016 2020 2026) ///
ytitle("Log income relative to 2010") ///
legend(order(1 "Cluster 1" 2 "Cluster 2" 3 "Cluster 3") col(3) pos(6)) name(med, replace)
*/


keep HHID_panel cluster
duplicates drop
save "_tempclust", replace

****************************************
* END









****************************************
* Cluster X characteristics of 2010
****************************************
use"panel_v1", clear

* Selection
keep if year==2010
dropmiss, force

* Merging
merge 1:1 HHID_panel using "_tempclust"
keep if _merge==3
drop _merge

* Save
save "statclust", replace

********** Stat
use"statclust", clear

ta caste cluster, col nofreq m chi2
ta ownland cluster, col nofreq m chi2
ta house cluster, col nofreq m chi2
tabstat goldquantity_HH, stat(n mean) by(cluster)


****************************************
* END
