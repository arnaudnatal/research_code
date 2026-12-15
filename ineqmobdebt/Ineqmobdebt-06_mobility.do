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
* DSR - Social mobility
****************************************
use"panel_v1", clear

keep HHID_panel year dsr
reshape wide dsr, i(HHID_panel) j(year)

foreach x in 2010 2016 2020 2026 {
xtile quint`x'=dsr`x', n(5)
}

* Diff quintile for stat
gen diffq1=quint2016-quint2010
gen absdiffq1=abs(diffq1)
gen catdiffq1=.
label define catdiffq1 1"Immobility" 2"Upward" 3"Downward" 
label values catdiffq1 catdiffq1
replace catdiffq1=1 if diffq1==0 & diffq1!=.
replace catdiffq1=2 if diffq1>0 & diffq1!=.
replace catdiffq1=3 if diffq1<0 & diffq1!=.

gen diffq2=quint2020-quint2016
gen absdiffq2=abs(diffq2)
gen catdiffq2=.
label define catdiffq2 1"Immobility" 2"Upward" 3"Downward" 
label values catdiffq2 catdiffq2
replace catdiffq2=1 if diffq2==0 & diffq2!=.
replace catdiffq2=2 if diffq2>0 & diffq2!=.
replace catdiffq2=3 if diffq2<0 & diffq2!=.

gen diffq3=quint2026-quint2020
gen absdiffq3=abs(diffq3)
gen catdiffq3=.
label define catdiffq3 1"Immobility" 2"Upward" 3"Downward" 
label values catdiffq3 catdiffq3
replace catdiffq3=1 if diffq3==0 & diffq3!=.
replace catdiffq3=2 if diffq3>0 & diffq3!=.
replace catdiffq3=3 if diffq3<0 & diffq3!=.

gen diffq4=quint2026-quint2010
gen absdiffq4=abs(diffq4)
gen catdiffq4=.
label define catdiffq4 1"Immobility" 2"Upward" 3"Downward" 
label values catdiffq4 catdiffq4
replace catdiffq4=1 if diffq4==0 & diffq4!=.
replace catdiffq4=2 if diffq4>0 & diffq4!=.
replace catdiffq4=3 if diffq4<0 & diffq4!=.

* Transition matrix
ta quint2010 quint2016, row nofreq chi2
ta quint2016 quint2020, row nofreq chi2
ta quint2020 quint2026, row nofreq chi2
ta quint2010 quint2026, row nofreq chi2

* Immobility and upward and downward mobility
ta catdiffq1
ta catdiffq2
ta catdiffq3
ta catdiffq4

ta catdiffq1 catdiffq2, row nofreq
ta catdiffq1 catdiffq2, chi2 exp cchi2

ta catdiffq2 catdiffq3, row nofreq
ta catdiffq2 catdiffq3, chi2 exp cchi2

tabstat absdiffq1 if catdiffq1!=1, stat(n mean) by(catdiffq1)
tabstat absdiffq2 if catdiffq2!=1, stat(n mean) by(catdiffq2)
tabstat absdiffq3 if catdiffq3!=1, stat(n mean) by(catdiffq3)
tabstat absdiffq4 if catdiffq4!=1, stat(n mean) by(catdiffq4)

****************************************
* END










