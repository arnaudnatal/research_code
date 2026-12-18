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
* Time serie clust avec Stata
****************************************
use"panel_v1", clear

* https://doi.org/10.1093/qje/qjad054

* Var
rename balancereason_curr var

* Selection
keep HHID_panel time var

* Only panel
bys HHID_panel: gen  n=_N
ta n
keep if n==4
drop n
count

* inverse hyperbolic sine
gen asinh_var=asinh(var)
drop var

* Reshape
reshape wide asinh_var, i(HHID_panel) j(time)

********** CAH sur log income
cluster wardslinkage asinh_var1 asinh_var2 asinh_var3 asinh_var4, measure(L2squared)
cluster dendrogram, cutnumber(100)
graph export "graph/dendro.png", as(png) replace
cluster gen cluster=groups(5)
tab cluster


********** Reformatage des données
* Reshape
keep HHID_panel asinh_var* cluster
reshape long asinh_var, j(time) i(HHID_panel)
*
gen year=.
replace year=2010 if time==1
replace year=2016 if time==2
replace year=2020 if time==3
replace year=2026 if time==4


********** Graph cluster
* Median
bysort cluster year: egen med=median(asinh_var)
egen tag=tag(cluster year)
sort cluster HHID_panel year

* Graph with each HH
set graph off
forvalues i=1/5 {
preserve
keep if cluster==`i'
twoway ///
(line asinh_var year, connect(L) lcolor(black%5)) ///
(connected med year if tag==1, sort lcolor(black) mcolor(black) msymbol(O) msize(small) lwidth(medium)), ///
xlabel(2010 2016 2020 2026) ///
xtitle("") ///
ytitle("asinh") ylabel() ///
title("Cluster `i'") ///
legend(order(1 "Households" 2 "Median") col(3) pos(6) off) ///
name(clust`i', replace)
restore
}

set graph on
graph combine clust1 clust2 clust3 clust4 clust5, col(2) name(dsr, replace)
graph export "graph/trends.png", as(png) replace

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

ta cluster

ta caste cluster, col nofreq chi2
ta ownland cluster, col nofreq chi2

****************************************
* END
