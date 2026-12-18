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



/*
Faire l'évolution des portefeuilles moyen, par terciles d'actifs, de revenu, etc.
*/


****************************************
* Debt level
****************************************
********** 2010
use"raw/RUME-loans_mainloans_new", clear

* Selection
drop if loansettled==1
keep HHID2010 loanid loanreasongiven loanlender lender4 reason_cat loanbalance2 loanamount2 imp1_debt_service imp1_interest_service

* Merging panel
merge m:m HHID2010 using "raw/keypanel-HH_wide", keepusing(HHID_panel)
drop if _merge==2
drop _merge

* To string
tostring loanid, replace

* Clean balance pawn broker
replace loanbalance2=loanamount2 if loanbalance2==. & lender4==4

* Rename
rename loanamount2 loanamount
rename loanbalance2 loanbalance
rename imp1_debt_service debt_service
rename imp1_interest_service interest_service
gen year=2010

* Decode
decode loanlender, gen(len)
drop loanlender
rename len loanlender
decode loanreasongiven, gen(rea)
drop loanreasongiven
rename rea loanreasongiven

* Order
order HHID_panel HHID2010 loanid year loanamount loanbalance loanlender lender4 loanreasongiven reason_cat debt_service interest_service

save"_temp2010", replace



********** 2016
use"raw/NEEMSIS1-loans_mainloans_new", clear

* Selection
drop if loansettled==1
keep if loan_database=="FINANCE" | loan_database=="GOLD"
keep HHID2016 INDID2016 loanid loanreasongiven loanlender lender4 reason_cat loanbalance2 loanamount2 imp1_debt_service imp1_interest_service

* Merging panel
merge m:m HHID2016 using "raw/keypanel-HH_wide", keepusing(HHID_panel)
drop if _merge==2
drop _merge
tostring INDID2016, replace
merge m:m HHID2016 INDID2016 using "raw/keypanel-Indiv_wide", keepusing(INDID_panel)
drop if _merge==2
drop _merge

* To string
tostring loanid, replace

* Clean balance pawn broker
replace loanbalance2=loanamount2 if loanbalance2==. & lender4==4

* Rename
rename loanamount2 loanamount
rename loanbalance2 loanbalance
rename imp1_debt_service debt_service
rename imp1_interest_service interest_service
gen year=2016

* Decode
decode loanlender, gen(len)
drop loanlender
rename len loanlender
decode loanreasongiven, gen(rea)
drop loanreasongiven
rename rea loanreasongiven

* Order
order HHID_panel INDID_panel HHID2016 INDID2016 loanid year loanamount loanbalance loanlender lender4 loanreasongiven reason_cat debt_service interest_service

save"_temp2016", replace



********** 2020
use"raw/NEEMSIS2-loans_mainloans_new", clear

* Selection
drop if loansettled==1
keep if loan_database=="FINANCE" | loan_database=="GOLD"
keep HHID2020 INDID2020 loanid loanreasongiven loanlender lender4 reason_cat loanbalance2 loanamount2 imp1_debt_service imp1_interest_service

* Merging panel
merge m:m HHID2020 using "raw/keypanel-HH_wide", keepusing(HHID_panel)
drop if _merge==2
drop _merge
tostring INDID2020, replace
merge m:m HHID2020 INDID2020 using "raw/keypanel-Indiv_wide", keepusing(INDID_panel)
drop if _merge==2
drop _merge

* To string
tostring loanid, replace

* Clean balance pawn broker
replace loanbalance2=loanamount2 if loanbalance2==. & lender4==4

* Rename
rename loanamount2 loanamount
rename loanbalance2 loanbalance
rename imp1_debt_service debt_service
rename imp1_interest_service interest_service
gen year=2020

* Decode
decode loanlender, gen(len)
drop loanlender
rename len loanlender
decode loanreasongiven, gen(rea)
drop loanreasongiven
rename rea loanreasongiven

* Order
order HHID_panel INDID_panel HHID2020 INDID2020 loanid year loanamount loanbalance loanlender lender4 loanreasongiven reason_cat debt_service interest_service

* HH selection
drop if HHID2020=="uuid:ff95bdde-6012-4cf6-b7e8-be866fbaa68b"
drop if HHID_panel=="GOV66"  
drop if HHID_panel=="KUV66"
drop if HHID_panel=="GOV64"
drop if HHID_panel=="GOV67"
drop if HHID_panel=="KUV67"
drop if HHID_panel=="GOV65"

save"_temp2020", replace



********** 2026
use"raw/NEEMSIS3-loans_mainloans_new", clear

* Selection
drop if loansettled==1
keep if loan_database=="FINANCE" | loan_database=="GOLD"
keep HHID2026 INDID2026 loanid loanreasongiven loanlender lender4 reason_cat loanbalance2 loanamount2 imp1_debt_service imp1_interest_service

* Merging panel
merge m:m HHID2026 INDID2026 using "raw/NEEMSIS3-HH", keepusing(HHID_panel INDID_panel)
keep if _merge==3
drop _merge

* To string
tostring loanid, replace

* Clean balance pawn broker
replace loanbalance2=loanamount2 if loanbalance2==. & lender4==4

* Rename
rename loanamount2 loanamount
rename loanbalance2 loanbalance
rename imp1_debt_service debt_service
rename imp1_interest_service interest_service
gen year=2026

* Decode
decode loanlender, gen(len)
drop loanlender
rename len loanlender
decode loanreasongiven, gen(rea)
drop loanreasongiven
rename rea loanreasongiven

* Order
order HHID_panel INDID_panel HHID2026 INDID2026 loanid year loanamount loanbalance loanlender lender4 loanreasongiven reason_cat debt_service interest_service

save"_temp2026", replace



********** Append
use"_temp2010", clear

append using "_temp2016"
append using "_temp2020"
append using "_temp2026"

ta year

order HHID_panel INDID_panel year loanid
drop HHID2010 HHID2016 INDID2016 HHID2020 INDID2020 HHID2026 INDID2026

*
gen len=.
order len, after(loanlender)
replace len=1 if loanlender=="WKP"
replace len=2 if loanlender=="Relatives"
replace len=3 if loanlender=="Employer"
replace len=4 if loanlender=="Maistry"
replace len=5 if loanlender=="Colleague"
replace len=6 if loanlender=="Pawn Broker"
replace len=6 if loanlender=="Pawn broker"
replace len=7 if loanlender=="Shop keeper"
replace len=8 if loanlender=="Finance (moneylenders)"
replace len=8 if loanlender=="Finance"
replace len=9 if loanlender=="Friends"
replace len=10 if loanlender=="SHG"
replace len=11 if loanlender=="Banks"
replace len=12 if loanlender=="Coop bank"
replace len=13 if loanlender=="Sugar mill loan"
replace len=13 if loanlender=="Sugar mills loan"
replace len=14 if loanlender=="Group finance"
replace len=15 if loanlender=="Thandal"
ta loanlender if len==.
drop loanlender
rename len loanlender
label define loanlender ///
1"WKP" 2"Relatives" 3"Employer" 4"Maistry" 5"Colleague" ///
6"Pawn broker" 7"Shop keeper" 8"Finance (moneylenders)" 9"Friends" 10"SHG" ///
11"Banks" 12"Coop bank" 13"Sugar mill loan" 14"Group finance" 15"Thandal", replace
label values loanlender loanlender

*
gen rea=.
order rea, after(loanreasongiven)
replace rea=1 if loanreasongiven=="Agriculture"
replace rea=2 if loanreasongiven=="Family"
replace rea=2 if loanreasongiven=="Family expenses"
replace rea=3 if loanreasongiven=="Health"
replace rea=3 if loanreasongiven=="Health expenses"
replace rea=4 if loanreasongiven=="Repay previous loan"
replace rea=5 if loanreasongiven=="House expenses"
replace rea=6 if loanreasongiven=="Investment"
replace rea=7 if loanreasongiven=="Ceremonies"
replace rea=8 if loanreasongiven=="Marriage"
replace rea=9 if loanreasongiven=="Education"
replace rea=10 if loanreasongiven=="Relatives"
replace rea=11 if loanreasongiven=="Death"
replace rea=12 if loanreasongiven=="No reason"
replace rea=77 if loanreasongiven=="Other"
ta loanreasongiven if rea==.
drop loanreasongiven
rename rea loanreasongiven
label define loanreasongiven ///
1"Agriculture" 2"Family" 3"Health" 4"Repay" 5"House" ///
6"Investment" 7"Ceremonies" 8"Marriage" 9"Education" 10"Relatives" ///
11"Death" 12"No reason" 77"Other", replace
label values loanreasongiven loanreasongiven

save "loans_v0", replace



********** Deflate + Time
use"loans_v0", clear

* Time
gen time=.
replace time=1 if year==2010
replace time=2 if year==2016
replace time=3 if year==2020
replace time=4 if year==2026
label define time 1"2010" 2"2016-17" 3"2020-21" 4"2025-26"
label values time time
order time, after(year)


* Deflate
foreach x in loanamount loanbalance debt_service interest_service {
replace `x'=`x'*(100/53.28) if year==2010
replace `x'=`x'*(100/83.46) if year==2016
replace `x'=`x'*(100/124.19) if year==2026
replace `x'=round(`x',1)
}

ta year

tabstat loanamount loanbalance if lender4==4, stat(n mean q)

save "loans_v1", replace

****************************************
* END





















****************************************
* Debt 2010 HH
****************************************
use"raw/RUME-loans_mainloans_new", clear

* Selection
drop if loansettled==1

replace loanbalance2=loanamount2 if loanbalance2==. & lender4==4
drop if loanbalance2==.
keep HHID2010 loanbalance2 imp1_debt_service imp1_interest_service lender4 loanreasongiven reason_cat

rename imp1_interest_service interest_service
rename imp1_debt_service debt_service
rename lender4 lender
rename loanreasongiven reason
rename loanbalance2 balance

********** Number
gen loan=1
fre lender
gen lender_wkp=1 if lender==1
gen lender_rel=1 if lender==2
gen lender_lab=1 if lender==3
gen lender_paw=1 if lender==4
gen lender_sho=1 if lender==5
gen lender_mon=1 if lender==6
gen lender_fri=1 if lender==7
gen lender_mic=1 if lender==8
gen lender_ban=1 if lender==9
gen lender_nei=1 if lender==10

fre reason
gen reason_agr=1 if reason==1
gen reason_fam=1 if reason==2
gen reason_hea=1 if reason==3
gen reason_rep=1 if reason==4
gen reason_hou=1 if reason==5
gen reason_inv=1 if reason==6
gen reason_cer=1 if reason==7
gen reason_mar=1 if reason==8
gen reason_edu=1 if reason==9
gen reason_rel=1 if reason==10
gen reason_dea=1 if reason==11

fre reason_cat
gen reason_econ=1 if reason_cat==1
gen reason_curr=1 if reason_cat==2
gen reason_huma=1 if reason_cat==3
gen reason_soci=1 if reason_cat==4
gen reason_hous=1 if reason_cat==5

********** Balance
fre lender
gen balancelender_wkp=balance if lender==1
gen balancelender_rel=balance if lender==2
gen balancelender_lab=balance if lender==3
gen balancelender_paw=balance if lender==4
gen balancelender_sho=balance if lender==5
gen balancelender_mon=balance if lender==6
gen balancelender_fri=balance if lender==7
gen balancelender_mic=balance if lender==8
gen balancelender_ban=balance if lender==9
gen balancelender_nei=balance if lender==10

fre reason
gen balancereason_agr=balance if reason==1
gen balancereason_fam=balance if reason==2
gen balancereason_hea=balance if reason==3
gen balancereason_rep=balance if reason==4
gen balancereason_hou=balance if reason==5
gen balancereason_inv=balance if reason==6
gen balancereason_cer=balance if reason==7
gen balancereason_mar=balance if reason==8
gen balancereason_edu=balance if reason==9
gen balancereason_rel=balance if reason==10
gen balancereason_dea=balance if reason==11

fre reason_cat
gen balancereason_econ=balance if reason_cat==1
gen balancereason_curr=balance if reason_cat==2
gen balancereason_huma=balance if reason_cat==3
gen balancereason_soci=balance if reason_cat==4
gen balancereason_hous=balance if reason_cat==5

count
***** Collapse
collapse (sum) loan balance debt_service interest_service ///
lender_wkp lender_rel lender_lab lender_paw lender_sho lender_mon lender_fri lender_mic lender_ban lender_nei ///
reason_agr reason_fam reason_hea reason_rep reason_hou reason_inv reason_cer reason_mar reason_edu reason_rel reason_dea ///
reason_econ reason_curr reason_huma reason_soci reason_hous ///
balancelender_wkp balancelender_rel balancelender_lab balancelender_paw balancelender_sho balancelender_mon balancelender_fri balancelender_mic balancelender_ban balancelender_nei ///
balancereason_agr balancereason_fam balancereason_hea balancereason_rep balancereason_hou balancereason_inv balancereason_cer balancereason_mar balancereason_edu balancereason_rel balancereason_dea ///
balancereason_econ balancereason_curr balancereason_huma balancereason_soci balancereason_hous ///
, by(HHID2010)

save"_tempdebt2010", replace
****************************************
* END









****************************************
* Debt 2016 HH
****************************************
use"raw/NEEMSIS1-loans_mainloans_new", clear

* Selection
drop if loansettled==1
keep if loan_database=="FINANCE" | loan_database=="GOLD"

replace loanbalance2=loanamount2 if loanbalance2==. & lender4==4
drop if loanbalance2==.
fre loanreasongiven
drop if loanreasongiven==12
drop if loanreasongiven==77
keep HHID2016 loanbalance2 imp1_debt_service imp1_interest_service lender4 loanreasongiven reason_cat

rename imp1_interest_service interest_service
rename imp1_debt_service debt_service
rename lender4 lender
rename loanreasongiven reason
rename loanbalance2 balance

********** Number
gen loan=1
fre lender
gen lender_wkp=1 if lender==1
gen lender_rel=1 if lender==2
gen lender_lab=1 if lender==3
gen lender_paw=1 if lender==4
gen lender_sho=1 if lender==5
gen lender_mon=1 if lender==6
gen lender_fri=1 if lender==7
gen lender_mic=1 if lender==8
gen lender_ban=1 if lender==9
gen lender_nei=1 if lender==10

fre reason
gen reason_agr=1 if reason==1
gen reason_fam=1 if reason==2
gen reason_hea=1 if reason==3
gen reason_rep=1 if reason==4
gen reason_hou=1 if reason==5
gen reason_inv=1 if reason==6
gen reason_cer=1 if reason==7
gen reason_mar=1 if reason==8
gen reason_edu=1 if reason==9
gen reason_rel=1 if reason==10
gen reason_dea=1 if reason==11

fre reason_cat
gen reason_econ=1 if reason_cat==1
gen reason_curr=1 if reason_cat==2
gen reason_huma=1 if reason_cat==3
gen reason_soci=1 if reason_cat==4
gen reason_hous=1 if reason_cat==5

********** Balance
fre lender
gen balancelender_wkp=balance if lender==1
gen balancelender_rel=balance if lender==2
gen balancelender_lab=balance if lender==3
gen balancelender_paw=balance if lender==4
gen balancelender_sho=balance if lender==5
gen balancelender_mon=balance if lender==6
gen balancelender_fri=balance if lender==7
gen balancelender_mic=balance if lender==8
gen balancelender_ban=balance if lender==9
gen balancelender_nei=balance if lender==10

fre reason
gen balancereason_agr=balance if reason==1
gen balancereason_fam=balance if reason==2
gen balancereason_hea=balance if reason==3
gen balancereason_rep=balance if reason==4
gen balancereason_hou=balance if reason==5
gen balancereason_inv=balance if reason==6
gen balancereason_cer=balance if reason==7
gen balancereason_mar=balance if reason==8
gen balancereason_edu=balance if reason==9
gen balancereason_rel=balance if reason==10
gen balancereason_dea=balance if reason==11

fre reason_cat
gen balancereason_econ=balance if reason_cat==1
gen balancereason_curr=balance if reason_cat==2
gen balancereason_huma=balance if reason_cat==3
gen balancereason_soci=balance if reason_cat==4
gen balancereason_hous=balance if reason_cat==5

count
***** Collapse
collapse (sum) loan balance debt_service interest_service ///
lender_wkp lender_rel lender_lab lender_paw lender_sho lender_mon lender_fri lender_mic lender_ban lender_nei ///
reason_agr reason_fam reason_hea reason_rep reason_hou reason_inv reason_cer reason_mar reason_edu reason_rel reason_dea ///
reason_econ reason_curr reason_huma reason_soci reason_hous ///
balancelender_wkp balancelender_rel balancelender_lab balancelender_paw balancelender_sho balancelender_mon balancelender_fri balancelender_mic balancelender_ban balancelender_nei ///
balancereason_agr balancereason_fam balancereason_hea balancereason_rep balancereason_hou balancereason_inv balancereason_cer balancereason_mar balancereason_edu balancereason_rel balancereason_dea ///
balancereason_econ balancereason_curr balancereason_huma balancereason_soci balancereason_hous ///
, by(HHID2016)

save"_tempdebt2016", replace
****************************************
* END









****************************************
* Debt 2020 HH
****************************************
use"raw/NEEMSIS2-loans_mainloans_new", clear

* Selection
drop if loansettled==1
keep if loan_database=="FINANCE" | loan_database=="GOLD"

replace loanbalance2=loanamount2 if loanbalance2==. & lender4==4
drop if loanbalance2==.
fre loanreasongiven
drop if loanreasongiven==12
drop if loanreasongiven==77
keep HHID2020 loanbalance2 imp1_debt_service imp1_interest_service lender4 loanreasongiven reason_cat

rename imp1_interest_service interest_service
rename imp1_debt_service debt_service
rename lender4 lender
rename loanreasongiven reason
rename loanbalance2 balance

********** Number
gen loan=1
fre lender
gen lender_wkp=1 if lender==1
gen lender_rel=1 if lender==2
gen lender_lab=1 if lender==3
gen lender_paw=1 if lender==4
gen lender_sho=1 if lender==5
gen lender_mon=1 if lender==6
gen lender_fri=1 if lender==7
gen lender_mic=1 if lender==8
gen lender_ban=1 if lender==9
gen lender_nei=1 if lender==10

fre reason
gen reason_agr=1 if reason==1
gen reason_fam=1 if reason==2
gen reason_hea=1 if reason==3
gen reason_rep=1 if reason==4
gen reason_hou=1 if reason==5
gen reason_inv=1 if reason==6
gen reason_cer=1 if reason==7
gen reason_mar=1 if reason==8
gen reason_edu=1 if reason==9
gen reason_rel=1 if reason==10
gen reason_dea=1 if reason==11

fre reason_cat
gen reason_econ=1 if reason_cat==1
gen reason_curr=1 if reason_cat==2
gen reason_huma=1 if reason_cat==3
gen reason_soci=1 if reason_cat==4
gen reason_hous=1 if reason_cat==5

********** Balance
fre lender
gen balancelender_wkp=balance if lender==1
gen balancelender_rel=balance if lender==2
gen balancelender_lab=balance if lender==3
gen balancelender_paw=balance if lender==4
gen balancelender_sho=balance if lender==5
gen balancelender_mon=balance if lender==6
gen balancelender_fri=balance if lender==7
gen balancelender_mic=balance if lender==8
gen balancelender_ban=balance if lender==9
gen balancelender_nei=balance if lender==10

fre reason
gen balancereason_agr=balance if reason==1
gen balancereason_fam=balance if reason==2
gen balancereason_hea=balance if reason==3
gen balancereason_rep=balance if reason==4
gen balancereason_hou=balance if reason==5
gen balancereason_inv=balance if reason==6
gen balancereason_cer=balance if reason==7
gen balancereason_mar=balance if reason==8
gen balancereason_edu=balance if reason==9
gen balancereason_rel=balance if reason==10
gen balancereason_dea=balance if reason==11

fre reason_cat
gen balancereason_econ=balance if reason_cat==1
gen balancereason_curr=balance if reason_cat==2
gen balancereason_huma=balance if reason_cat==3
gen balancereason_soci=balance if reason_cat==4
gen balancereason_hous=balance if reason_cat==5

count
***** Collapse
collapse (sum) loan balance debt_service interest_service ///
lender_wkp lender_rel lender_lab lender_paw lender_sho lender_mon lender_fri lender_mic lender_ban lender_nei ///
reason_agr reason_fam reason_hea reason_rep reason_hou reason_inv reason_cer reason_mar reason_edu reason_rel reason_dea ///
reason_econ reason_curr reason_huma reason_soci reason_hous ///
balancelender_wkp balancelender_rel balancelender_lab balancelender_paw balancelender_sho balancelender_mon balancelender_fri balancelender_mic balancelender_ban balancelender_nei ///
balancereason_agr balancereason_fam balancereason_hea balancereason_rep balancereason_hou balancereason_inv balancereason_cer balancereason_mar balancereason_edu balancereason_rel balancereason_dea ///
balancereason_econ balancereason_curr balancereason_huma balancereason_soci balancereason_hous ///
, by(HHID2020)

save"_tempdebt2020", replace
****************************************
* END








****************************************
* Debt 2026 HH
****************************************
use"raw/NEEMSIS3-loans_mainloans_new", clear

* Selection
drop if loansettled==1
keep if loan_database=="FINANCE" | loan_database=="GOLD"

replace loanbalance2=loanamount2 if loanbalance2==. & lender4==4
drop if loanbalance2==.
fre loanreasongiven
drop if loanreasongiven==12
drop if loanreasongiven==77
keep HHID2026 loanbalance2 imp1_debt_service imp1_interest_service lender4 loanreasongiven reason_cat

rename imp1_interest_service interest_service
rename imp1_debt_service debt_service
rename lender4 lender
rename loanreasongiven reason
rename loanbalance2 balance

********** Number
gen loan=1
fre lender
gen lender_wkp=1 if lender==1
gen lender_rel=1 if lender==2
gen lender_lab=1 if lender==3
gen lender_paw=1 if lender==4
gen lender_sho=1 if lender==5
gen lender_mon=1 if lender==6
gen lender_fri=1 if lender==7
gen lender_mic=1 if lender==8
gen lender_ban=1 if lender==9
gen lender_nei=1 if lender==10

fre reason
gen reason_agr=1 if reason==1
gen reason_fam=1 if reason==2
gen reason_hea=1 if reason==3
gen reason_rep=1 if reason==4
gen reason_hou=1 if reason==5
gen reason_inv=1 if reason==6
gen reason_cer=1 if reason==7
gen reason_mar=1 if reason==8
gen reason_edu=1 if reason==9
gen reason_rel=1 if reason==10
gen reason_dea=1 if reason==11

fre reason_cat
gen reason_econ=1 if reason_cat==1
gen reason_curr=1 if reason_cat==2
gen reason_huma=1 if reason_cat==3
gen reason_soci=1 if reason_cat==4
gen reason_hous=1 if reason_cat==5

********** Balance
fre lender
gen balancelender_wkp=balance if lender==1
gen balancelender_rel=balance if lender==2
gen balancelender_lab=balance if lender==3
gen balancelender_paw=balance if lender==4
gen balancelender_sho=balance if lender==5
gen balancelender_mon=balance if lender==6
gen balancelender_fri=balance if lender==7
gen balancelender_mic=balance if lender==8
gen balancelender_ban=balance if lender==9
gen balancelender_nei=balance if lender==10

fre reason
gen balancereason_agr=balance if reason==1
gen balancereason_fam=balance if reason==2
gen balancereason_hea=balance if reason==3
gen balancereason_rep=balance if reason==4
gen balancereason_hou=balance if reason==5
gen balancereason_inv=balance if reason==6
gen balancereason_cer=balance if reason==7
gen balancereason_mar=balance if reason==8
gen balancereason_edu=balance if reason==9
gen balancereason_rel=balance if reason==10
gen balancereason_dea=balance if reason==11

fre reason_cat
gen balancereason_econ=balance if reason_cat==1
gen balancereason_curr=balance if reason_cat==2
gen balancereason_huma=balance if reason_cat==3
gen balancereason_soci=balance if reason_cat==4
gen balancereason_hous=balance if reason_cat==5

count
***** Collapse
collapse (sum) loan balance debt_service interest_service ///
lender_wkp lender_rel lender_lab lender_paw lender_sho lender_mon lender_fri lender_mic lender_ban lender_nei ///
reason_agr reason_fam reason_hea reason_rep reason_hou reason_inv reason_cer reason_mar reason_edu reason_rel reason_dea ///
reason_econ reason_curr reason_huma reason_soci reason_hous ///
balancelender_wkp balancelender_rel balancelender_lab balancelender_paw balancelender_sho balancelender_mon balancelender_fri balancelender_mic balancelender_ban balancelender_nei ///
balancereason_agr balancereason_fam balancereason_hea balancereason_rep balancereason_hou balancereason_inv balancereason_cer balancereason_mar balancereason_edu balancereason_rel balancereason_dea ///
balancereason_econ balancereason_curr balancereason_huma balancereason_soci balancereason_hous ///
, by(HHID2026)

save"_tempdebt2026", replace
****************************************
* END











****************************************
* 2010
****************************************
use"raw/RUME-HH", clear

* Savings
sort HHID2010 INDID2010
egen savings_indiv=rowtotal(savingsamount1 savingsamount2 savingsamount3)
bysort HHID2010: egen savings_HH=sum(savings_indiv)

* To keep
keep HHID2010 village villagearea ownland house housetitle savings_HH
fre house housetitle
gen livingarea=1
foreach x in house housetitle {
decode `x', gen(`x'_str)
drop `x'
rename `x'_str `x'
}
replace house="Other" if house==""

* Clean
decode village, gen(villageid)
drop village
rename villageid village
replace village="ELA" if village=="ELANTHALMPATTU"
replace village="GOV" if village=="GOVULAPURAM"
replace village="KOR" if village=="KORATTORE"
replace village="KAR" if village=="KARUMBUR"
replace village="KUV" if village=="KUVAGAM"
replace village="ORA" if village=="ORAIYURE"
replace village="SEM" if village=="SEMAKOTTAI"
replace village="MAN" if village=="MANAPAKKAM"
replace village="MANAM" if village=="MANAMTHAVIZHINTHAPUTHUR"
replace village="NAT" if village=="NATHAM"

decode villagearea, gen(vi)
drop villagearea
rename vi area
gen villageid=village
drop livingarea village

* Uniq HH
duplicates drop
count

* Add assets and expenses
merge 1:1 HHID2010 using "raw/RUME-assets", keepusing(assets_sizeownland assets_housevalue assets_livestock assets_goods assets_ownland assets_gold assets_total)
drop _merge

* Add debt
merge 1:1 HHID2010 using "_tempdebt2010"
drop if _merge==2
drop _merge

* Add income
merge 1:1 HHID2010 using "raw/RUME-occup_HH", keepusing(incomeagri_HH incomenonagri_HH annualincome_HH ///
incagrise_HH incagricasual_HH incnonagricasual_HH incnonagriregnonquali_HH incnonagriregquali_HH incnonagrise_HH incnrega_HH nbworker_HH nbnonworker_HH nonworkersratio)
drop _merge

* Add remittances
merge 1:1 HHID2010 using "raw/RUME-transferts_HH", keepusing(remreceived_HH pension_HH)
drop _merge

* Add head and HH characteristics
merge 1:1 HHID2010 using "raw/RUME-family", keepusing(HHsize HH_count_child head_sex head_age head_mocc_occupation head_edulevel sexratio dependencyratio)
drop _merge
gen head_maritalstatus=1

* Gold
merge 1:1 HHID2010 using "raw/RUME-gold_HH", keepusing(goldquantity_HH)
drop _merge

* Panel
merge 1:m HHID2010 using"raw/keypanel-HH_wide", keepusing(HHID_panel)
keep if _merge==3
drop _merge
rename HHID2010 HHID

* Year
gen year=2010

* Caste
merge 1:1 HHID_panel year using "raw/JatisCastePanel"
keep if _merge==3
drop _merge
rename jatisn jatis
rename casten caste

save"_temp_RUME", replace
****************************************
* END



















****************************************
* 2016-17
****************************************
use"raw/NEEMSIS1-HH", clear

* Drop migrants
fre livinghome
drop if livinghome==3
drop if livinghome==4

* Savings
egen savings_indiv=rowtotal(savingsamount1 savingsamount2 savingsamount3 savingsamount4)
bysort HHID2016: egen savings_HH=sum(savings_indiv)

* To keep
keep HHID2016 villagearea villageid dummydemonetisation dummymarriage ownland house housetitle savings_HH
fre house housetitle
duplicates drop
decode villagearea, gen(vi)
drop villagearea
rename vi area
decode villageid, gen(vi)
drop villageid
rename vi villageid
drop area 
foreach x in house housetitle {
decode `x', gen(`x'_str)
drop `x'
rename `x'_str `x'
}

* Drop
duplicates drop
count

* Add assets and expenses
merge 1:1 HHID2016 using "raw/NEEMSIS1-assets", keepusing(assets_sizeownland assets_housevalue assets_livestock assets_goods assets_ownland assets_gold assets_total)
drop _merge

* Add debt
merge 1:1 HHID2016 using "_tempdebt2016"
drop if _merge==2
drop _merge

* Add income
merge 1:1 HHID2016 using "raw/NEEMSIS1-occup_HH", keepusing(incomeagri_HH incomenonagri_HH annualincome_HH ///
incagrise_HH incagricasual_HH incnonagricasual_HH incnonagriregnonquali_HH incnonagriregquali_HH incnonagrise_HH incnrega_HH nbworker_HH nbnonworker_HH nonworkersratio)
drop _merge

* Add remittances
merge 1:1 HHID2016 using "raw/NEEMSIS1-transferts_HH", keepusing(remreceived_HH pension_HH)
drop _merge

* Add head and HH characteristics
merge 1:1 HHID2016 using "raw/NEEMSIS1-family", keepusing(HHsize HH_count_child head_sex head_age head_maritalstatus head_mocc_occupation head_edulevel sexratio dependencyratio)
drop _merge

* Gold
merge 1:1 HHID2016 using "raw/NEEMSIS1-gold_HH", keepusing(goldquantity_HH)
drop _merge

* Panel
merge 1:m HHID2016 using"raw/keypanel-HH_wide", keepusing(HHID_panel)
keep if _merge==3
drop _merge
rename HHID2016 HHID

* Year
gen year=2016

* Caste
merge 1:1 HHID_panel year using "raw/JatisCastePanel"
keep if _merge==3
drop _merge
rename jatisn jatis
rename casten caste

save"_temp_NEEMSIS1", replace
****************************************
* END



















****************************************
* 2020-21
****************************************
use"raw/NEEMSIS2-HH", clear

* Savings
egen savings_indiv=rowtotal(savingsamount1 savingsamount2 savingsamount3 savingsamount4)
bysort HHID2020: egen savings_HH=sum(savings_indiv)

* Drop migrants
fre livinghome
drop if livinghome==3
drop if livinghome==4
drop if dummylefthousehold==1
fre house
preserve
keep if house==""
ta dummyeverland2010
ta dummyeverhadland
restore

* To keep
keep HHID2020 villagearea villageid dummymarriage ownland ownland house housetitle compensation compensationamount savings_HH
fre house housetitle
destring house housetitle, replace
destring ownland, replace
duplicates drop
decode villagearea, gen(vi)
drop villagearea
rename vi area
decode villageid, gen(vi)
drop villageid
rename vi villageid
drop compensation compensationamount area
destring house, replace
label define house 1"Own house" 2"Joint property between wife and husband families" 3"Family property inherited at a parents death" 4"Rental"
label values house house
destring housetitle, replace
label define housetitle 0"No" 1"Yes"
label values housetitle housetitle
foreach x in house housetitle {
decode `x', gen(`x'_str)
drop `x'
rename `x'_str `x'
}

* Drop
duplicates drop
count

* Add assets and expenses
merge 1:1 HHID2020 using "raw/NEEMSIS2-assets", keepusing(assets_sizeownland assets_housevalue assets_livestock assets_goods assets_ownland assets_gold assets_total)
drop _merge

* Add debt
merge 1:1 HHID2020 using "_tempdebt2020"
drop if _merge==2
drop _merge

* Add income
merge 1:1 HHID2020 using "raw/NEEMSIS2-occup_HH", keepusing(incomeagri_HH incomenonagri_HH annualincome_HH ///
incagrise_HH incagricasual_HH incnonagricasual_HH incnonagriregnonquali_HH incnonagriregquali_HH incnonagrise_HH incnrega_HH nbworker_HH nbnonworker_HH nonworkersratio)
drop _merge

* Add remittances
merge 1:1 HHID2020 using "raw/NEEMSIS2-transferts_HH", keepusing(remreceived_HH pension_HH)
drop _merge 

* Add head and HH characteristics
merge 1:1 HHID2020 using "raw/NEEMSIS2-family", keepusing(HHsize HH_count_child head_sex head_age head_maritalstatus head_mocc_occupation head_edulevel sexratio dependencyratio)
drop _merge

* Add covid
merge 1:1 HHID2020 using "raw/NEEMSIS2-covid", keepusing(secondlockdownexposure)
drop _merge
rename secondlockdownexposure dummycovid

* Add gold
merge 1:1 HHID2020 using "raw/NEEMSIS2-gold_HH", keepusing(goldquantity_HH)
drop _merge

* Panel
merge 1:m HHID2020 using"raw/keypanel-HH_wide", keepusing(HHID_panel)
keep if _merge==3
drop _merge
rename HHID2020 HHID

* Year
gen year=2020

* Caste
merge 1:1 HHID_panel year using "raw/JatisCastePanel"
keep if _merge==3
drop _merge
rename jatisn jatis
rename casten caste

* Selection
drop if HHID=="uuid:ff95bdde-6012-4cf6-b7e8-be866fbaa68b" & year==2020
drop if HHID_panel=="GOV66" & year==2020  
drop if HHID_panel=="KUV66" & year==2020
drop if HHID_panel=="GOV64" & year==2020
drop if HHID_panel=="GOV67" & year==2020
drop if HHID_panel=="KUV67" & year==2020
drop if HHID_panel=="GOV65" & year==2020

save"_temp_NEEMSIS2", replace
****************************************
* END
















****************************************
* 2026
****************************************
use"raw/NEEMSIS3-HH", clear

*
drop if livinghome==3
drop if livinghome==4
drop if dummylefthousehold==1
drop if age==.
fre catindiv

* Savings
egen savings_indiv=rowtotal(savingsamount1 savingsamount2 savingsamount3)
bysort HHID2026: egen savings_HH=sum(savings_indiv)

* To keep
keep HHID2026 HHID_panel villagename dummymarriage ownland ownland house housetitle savings_HH caste
fre house housetitle
destring house housetitle, replace
destring ownland, replace
duplicates drop

* Clean
rename villagename village
ta village
gen villageid=""
replace villageid="ELA" if village=="Elanthalmpattu"
replace villageid="GOV" if village=="Govulapuram"
replace villageid="KOR" if village=="Korattore"
replace villageid="KAR" if village=="Karumbur"
replace villageid="KUV" if village=="Kuvagam"
replace villageid="ORA" if village=="Oraiyure"
replace villageid="SEM" if village=="Semakottai"
replace villageid="MAN" if village=="Manapakkam"
replace villageid="MANAM" if village=="Manamthavizhinthaputhur"
replace villageid="NAT" if village=="Natham"
drop village

decode caste, gen(jatis)
drop caste
drop if villageid==""
foreach x in house housetitle {
decode `x', gen(`x'_str)
drop `x'
rename `x'_str `x'
}

* Drop
duplicates drop
count

* Add assets and expenses
merge 1:1 HHID2026 using "raw/NEEMSIS3-assets", keepusing(assets_sizeownland assets_housevalue assets_livestock assets_goods assets_ownland assets_gold assets_total)
drop _merge
destring assets_sizeownland, replace

* Add debt
merge 1:1 HHID2026 using "_tempdebt2026"
drop if _merge==2
drop _merge

* Add income
merge 1:1 HHID2026 using "raw/NEEMSIS3-occup_HH", keepusing(incomeagri_HH incomenonagri_HH annualincome_HH ///
incagrise_HH incagricasual_HH incnonagricasual_HH incnonagriregnonquali_HH incnonagriregquali_HH incnonagrise_HH incnrega_HH nbworker_HH nbnonworker_HH nonworkersratio)
drop _merge

* Add remittances
merge 1:1 HHID2026 using "raw/NEEMSIS3-transferts_HH", keepusing(remreceived_HH pension_HH)
drop _merge 

* Add head and HH characteristics
merge 1:1 HHID2026 using "raw/NEEMSIS3-family", keepusing(HHsize HH_count_child head_sex head_age head_maritalstatus head_mocc_occupation head_edulevel sexratio dependencyratio)
drop _merge

* Add gold
merge 1:1 HHID2026 using "raw/NEEMSIS3-gold_HH", keepusing(goldquantity_HH)
drop _merge

* Year
gen year=2026
rename HHID2026 HHID

save"_temp_NEEMSIS3", replace
****************************************
* END






















****************************************
* Panel
****************************************
use"_temp_NEEMSIS3", clear

* Append
append using "_temp_NEEMSIS2"
append using "_temp_NEEMSIS1"
append using "_temp_RUME"

* House
ta house
gen house_code=.
replace house_code=1 if strpos(house,"Own house")
replace house_code=2 if strpos(house,"Joint")
replace house_code=3 if strpos(house,"Family")
replace house_code=4 if strpos(house,"Rental")
replace house_code=77 if strpos(house,"Other")
ta house house_code, m
drop house
rename house_code house
label define house 1"Own house" 2"Joint house" 3"Family property" 4"Rental" 77"Other"
label values house house
ta house, m

* House title
ta housetitle
gen housetitle_code=.
replace housetitle_code=0 if housetitle=="No"
replace housetitle_code=1 if housetitle=="Yes"
ta housetitle housetitle_code, m
drop housetitle
rename housetitle_code housetitle
label define housetitle 0"No" 1"Yes"
label values housetitle housetitle
ta housetitle, m

* Dummy panel
bysort HHID_panel: gen nbwave=_N

* Cleaning
order HHID_panel HHID year nbwave villageid
drop area incomeagri_HH incomenonagri_HH
order annualincome_HH incagrise_HH incagricasual_HH incnonagricasual_HH incnonagriregnonquali_HH incnonagriregquali_HH incnonagrise_HH incnrega_HH remreceived_HH pension_HH, after(villageid)
order assets_total assets_ownland assets_housevalue assets_gold assets_goods assets_livestock savings_HH ownland assets_sizeownland goldquantity_HH house housetitle, after(pension_HH)

rename assets_sizeownland sizeownland
order villageid, last

* HH
encode HHID_panel, gen(panelvar)
order panelvar, after(HHID_panel)

* Time
gen time=.
replace time=1 if year==2010
replace time=2 if year==2016
replace time=3 if year==2020
replace time=4 if year==2026
label define time 1"2010" 2"2016-17" 3"2020-21" 4"2025-26"
label values time time
order time, after(year)

save"panel_v0", replace
****************************************
* END











****************************************
* Totaux
****************************************
use"panel_v0", clear


********** Income
gen inc_agri=incagrise_HH+incagricasual_HH
gen inc_nonagri=incnonagricasual_HH+incnonagriregnonquali_HH+incnonagriregquali_HH+incnonagrise_HH+incnrega_HH
gen inc_other=remreceived_HH+pension_HH

drop incagrise_HH incagricasual_HH incnonagricasual_HH incnonagriregnonquali_HH incnonagriregquali_HH incnonagrise_HH incnrega_HH remreceived_HH pension_HH annualincome_HH

gen inc_totlab=inc_agri+inc_nonagri
gen inc_tot=inc_totlab+inc_other


********** Wealth
* Dummy ownland
recode ownland (.=0)
ta ownland year, col nofreq
label define ownland 0"Own land: No" 1"Own land: Yes", replace
label values ownland ownland

* 
drop assets_ownland assets_housevalue assets_gold assets_goods assets_livestock house housetitle

********** Debt
* Share lenders
foreach x in ///
balancelender_wkp balancelender_rel balancelender_lab balancelender_paw balancelender_sho balancelender_mon balancelender_fri balancelender_mic balancelender_ban balancelender_nei ///
balancereason_agr balancereason_fam balancereason_hea balancereason_rep balancereason_hou balancereason_inv balancereason_cer balancereason_mar balancereason_edu balancereason_rel balancereason_dea ///
balancereason_econ balancereason_curr balancereason_huma balancereason_soci balancereason_hous ///
{
gen s_`x'=`x'*100/balance
}

********** Quanti deflate and round
global rupees ///
assets_total savings_HH balance debt_service interest_service balancelender_wkp balancelender_rel balancelender_lab balancelender_paw balancelender_sho balancelender_mon balancelender_fri balancelender_mic balancelender_ban balancelender_nei balancereason_agr balancereason_fam balancereason_hea balancereason_rep balancereason_hou balancereason_inv balancereason_cer balancereason_mar balancereason_edu balancereason_rel balancereason_dea balancereason_econ balancereason_curr balancereason_huma balancereason_soci balancereason_hous inc_agri inc_nonagri inc_other inc_totlab inc_tot

foreach x in $rupees {
replace `x'=`x'*(100/53.28) if year==2010
replace `x'=`x'*(100/83.46) if year==2016
replace `x'=`x'*(100/124.19) if year==2026
replace `x'=round(`x',1)
replace `x'=`x'/1000
label var `x' "1k INR (2021)"
}


********** Caste en 2026
label define caste 1"Dalits" 2"Middle castes" 3"Upper castes", replace

* Moyenne
bys HHID_panel: egen meancaste=mean(caste)

* Verif
ta caste meancaste if year!=2026
ta meancaste if year==2026

* Label
label values meancaste caste
ta meancaste

* Clean
drop caste
rename meancaste caste

* Pour les missings
ta jatis if caste==.

replace caste=1 if jatis=="Adi Dravidar" & caste==.
replace caste=3 if jatis=="Maduliar" & caste==.
replace caste=2 if jatis=="Padayachi" & caste==.
replace caste=2 if jatis=="Vanniyar" & caste==.

* Dalits
gen dalit=.
replace dalit=1 if caste==1
replace dalit=0 if caste==2
replace dalit=0 if caste==3
ta dalit caste, m


********** Missings
mdesc 
recode sizeownland goldquantity_HH dummymarriage dummydemonetisation (.=0)
recode loan balance debt_service interest_service lender_wkp lender_rel lender_lab lender_paw lender_sho lender_mon lender_fri lender_mic lender_ban lender_nei reason_agr reason_fam reason_hea reason_rep reason_hou reason_inv reason_cer reason_mar reason_edu reason_rel reason_dea reason_econ reason_curr reason_huma reason_soci reason_hous balancelender_wkp balancelender_rel balancelender_lab balancelender_paw balancelender_sho balancelender_mon balancelender_fri balancelender_mic balancelender_ban balancelender_nei balancereason_agr balancereason_fam balancereason_hea balancereason_rep balancereason_hou balancereason_inv balancereason_cer balancereason_mar balancereason_edu balancereason_rel balancereason_dea balancereason_econ balancereason_curr balancereason_huma balancereason_soci balancereason_hous s_balancelender_wkp s_balancelender_rel s_balancelender_lab s_balancelender_paw s_balancelender_sho s_balancelender_mon s_balancelender_fri s_balancelender_mic s_balancelender_ban s_balancelender_nei s_balancereason_agr s_balancereason_fam s_balancereason_hea s_balancereason_rep s_balancereason_hou s_balancereason_inv s_balancereason_cer s_balancereason_mar s_balancereason_edu s_balancereason_rel s_balancereason_dea s_balancereason_econ s_balancereason_curr s_balancereason_huma s_balancereason_soci s_balancereason_hous (.=0)

*
fre dummycovid
rename dummycovid covidexp
gen dummycovid=0
replace dummycovid=1 if covidexp==3
label define dummycovid 0"Before" 1"After"
label values dummycovid dummycovid
ta dummycovid covidexp, m
ta dummycovid
drop covidexp

*
mdesc if year==2010
mdesc if year==2016
mdesc if year==2020
mdesc if year==2026

*
fre head_mocc_occupation
recode head_mocc_occupation (.=0)
fre head_mocc_occupation
rename head_mocc_occupation head_occupation

*
fre head_edulevel
recode head_edulevel (.=0)

mdesc

* Rename
rename HHsize hhsize
rename HH_count_child nbchild

* Ratio
gen dsr=debt_service*100/inc_tot
gen isr=interest_service*100/inc_tot
gen dar=balance*100/assets_total
gen dir=balance*100/inc_tot

tabstat dsr isr dar dir, stat(n mean q min max) by(year)


*
save "panel_v1", replace
****************************************
* END

