*-------------------------
cls
*Arnaud NATAL
*arnaud.natal@u-bordeaux.fr
*August 8, 2024
*-----
gl link = "inequalities"
*Prepa HH
*-----
*do "https://raw.githubusercontent.com/arnaudnatal/folderanalysis/main/$link.do"
do"C:\Users\Arnaud\Documents\GitHub\folderanalysis\inequalities.do"
*-------------------------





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
merge 1:1 HHID2010 using "raw/RUME-assets", keepusing(expenses_total expenses_food expenses_educ expenses_heal expenses_cere ///
assets_sizeownland assets_housevalue assets_livestock assets_goods assets_ownland assets_gold assets_total)
drop _merge

* Add income
merge 1:1 HHID2010 using "raw/RUME-occup_HH", keepusing(incomeagri_HH incomenonagri_HH annualincome_HH ///
incagrise_HH incagricasual_HH incnonagricasual_HH incnonagriregnonquali_HH incnonagriregquali_HH incnonagrise_HH incnrega_HH)
drop _merge

* Add remittances
merge 1:1 HHID2010 using "raw/RUME-transferts_HH", keepusing(remreceived_HH pension_HH)
drop _merge

* Gold
merge 1:1 HHID2010 using "raw/RUME-gold_HH", keepusing(goldquantity_HH)
drop _merge

* Panel
merge 1:m HHID2010 using"raw/keypanel-HH_wide", keepusing(HHID_panel)
keep if _merge==3
drop _merge
rename HHID2010 HHID

*Year
gen year=2010


* Nouvelles estimations des biens de consommation durables en 2010
/*
rename assets_goods assets_goodsold
rename assets_total assets_totalold
rename assets_totalnoland assets_totalnolandold
rename assets_totalnoprop assets_totalnopropold
rename assets_total1000 assets_totalold1000
rename assets_totalnoland1000 assets_totalnolandold1000
rename assets_totalnoprop1000 assets_totalnopropold1000

rename assets_goodsbis assets_goods
rename assets_totalbis assets_total
rename assets_totalnolandbis assets_totalnoland
rename assets_totalnopropbis assets_totalnoprop
rename assets_totalbis1000 assets_total1000
rename assets_totalnolandbis1000 assets_totalnoland1000
rename assets_totalnopropbis1000 assets_totalnoprop1000
*/


save"_temp_RUME", replace
****************************************
* END














****************************************
* Estimation consumer good prices 2010
****************************************

* 2016-17
use"raw/NEEMSIS1-HH", clear

foreach x in car cookgas computer antenna bike fridge furniture tailormach phone landline DVD camera {
gen `x'=(goodtotalamount_`x'/numbergoods_`x')*(100/158)
}
keep HHID2016 car cookgas computer antenna bike fridge furniture tailormach phone landline DVD camera
duplicates drop
rename HHID2016 HHID
gen year=2016
order HHID year, first

save"_temp1", replace


* 2020-21
use"raw/NEEMSIS2-HH", clear

foreach x in car cookgas computer antenna bike fridge furniture tailormach phone landline camera {
gen `x'=(goodtotalamount_`x'/numbergoods_`x')*(100/184)
}
keep HHID2020 car cookgas computer antenna bike fridge furniture tailormach phone landline camera
duplicates drop
rename HHID2020 HHID
gen year=2020
order HHID year, first

save"_temp2", replace

* Pooled
use"_temp1", clear

append using "_temp2"
ta year

save"_temp3", replace


* Stat
use"_temp3", clear

tabstat car cookgas computer antenna bike fridge furniture tailormach phone landline camera DVD, stat(n mean p50) by(year)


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
drop dummymarriage area dummydemonetisation
foreach x in house housetitle {
decode `x', gen(`x'_str)
drop `x'
rename `x'_str `x'
}

* Drop
duplicates drop
count

* Add assets and expenses
merge 1:1 HHID2016 using "raw/NEEMSIS1-assets", keepusing(expenses_total expenses_food expenses_educ expenses_heal expenses_cere ///
assets_sizeownland assets_housevalue assets_livestock assets_goods assets_ownland assets_gold assets_total)
drop _merge

* Add income
merge 1:1 HHID2016 using "raw/NEEMSIS1-occup_HH", keepusing(incomeagri_HH incomenonagri_HH annualincome_HH ///
incagrise_HH incagricasual_HH incnonagricasual_HH incnonagriregnonquali_HH incnonagriregquali_HH incnonagrise_HH incnrega_HH)
drop _merge

* Add remittances
merge 1:1 HHID2016 using "raw/NEEMSIS1-transferts_HH", keepusing(remreceived_HH pension_HH)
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
drop compensation compensationamount dummymarriage area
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
merge 1:1 HHID2020 using "raw/NEEMSIS2-assets", keepusing(expenses_total expenses_food expenses_educ expenses_heal expenses_cere ///
assets_sizeownland assets_housevalue assets_livestock assets_goods assets_ownland assets_gold assets_total)
drop _merge

* Add income
merge 1:1 HHID2020 using "raw/NEEMSIS2-occup_HH", keepusing(incomeagri_HH incomenonagri_HH annualincome_HH ///
incagrise_HH incagricasual_HH incnonagricasual_HH incnonagriregnonquali_HH incnonagriregquali_HH incnonagrise_HH incnrega_HH)
drop _merge

* Add remittances
merge 1:1 HHID2020 using "raw/NEEMSIS2-transferts_HH", keepusing(remreceived_HH pension_HH)
drop _merge 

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

* Gold not pledge
/*
gen test=assets_gold-(goldquantity_HH*2700)
ta test
drop test
gen goldreadyamount=(goldquantity_HH-goldquantitypledge_HH)*2700
tabstat assets_gold goldreadyamount, stat(n mean cv q)
*/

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
keep HHID2026 HHID_panel villagearea villageid dummymarriage ownland ownland house housetitle savings_HH caste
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
drop dummymarriage caste area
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
merge 1:1 HHID2026 using "raw/NEEMSIS3-assets", keepusing(expenses_total expenses_food expenses_educ expenses_heal expenses_cere ///
assets_sizeownland assets_housevalue assets_livestock assets_goods assets_ownland assets_gold assets_total)
drop _merge
destring assets_sizeownland, replace

* Correction
br expenses_food if HHID_panel=="MANAM33"
replace expenses_food=260000 if HHID_panel=="MANAM33"
replace expenses_total=expenses_educ+expenses_food+expenses_heal+expenses_cere if HHID_panel=="MANAM33"

* Add income
merge 1:1 HHID2026 using "raw/NEEMSIS3-occup_HH", keepusing(incomeagri_HH incomenonagri_HH annualincome_HH ///
incagrise_HH incagricasual_HH incnonagricasual_HH incnonagriregnonquali_HH incnonagriregquali_HH incnonagrise_HH incnrega_HH)
drop _merge

* Add remittances
merge 1:1 HHID2026 using "raw/NEEMSIS3-transferts_HH", keepusing(remreceived_HH pension_HH)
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

* Quanti defalte and round
global quanti ///
annualincome_HH incagrise_HH incagricasual_HH incnonagricasual_HH incnonagriregnonquali_HH incnonagriregquali_HH incnonagrise_HH incnrega_HH remreceived_HH pension_HH assets_total assets_ownland assets_housevalue assets_gold assets_goods assets_livestock savings_HH expenses_educ expenses_total expenses_food expenses_heal expenses_cere

foreach x in $quanti {
replace `x'=`x'*(100/40) if year==2010
replace `x'=`x'*(100/63.2) if year==2016
replace `x'=`x'*(100/73.6) if year==2020
replace `x'=round(`x',1)
}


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
* Rename
rename annualincome_HH tot_labinc
rename incagrise_HH agrise
rename incagricasual_HH agrica
rename incnonagricasual_HH casual
rename incnonagriregnonquali_HH regnqu
rename incnonagriregquali_HH regqua
rename incnonagrise_HH selfem
rename incnrega_HH mgnreg
rename pension_HH pensio
rename remreceived_HH remitt

* Regular
gen regula=regnqu+regqua
order regula, before(selfem)
drop regnqu regqua

* Income
gen tot_income=agrise+agrica+casual+regula+selfem+mgnreg+pensio+remitt
order tot_income, before(tot_labinc)

* Dummies occupation
foreach x in agrise agrica casual regula selfem mgnreg pensio remitt {
gen d_`x'=0
}
foreach x in agrise agrica casual regula selfem mgnreg pensio remitt {
replace d_`x'=1 if `x'!=0 & `x'!=.
}

* Share
foreach x in agrise agrica casual regula selfem mgnreg pensio remitt {
gen s_`x'=`x'*100/tot_income
}

* Order
order d_agrise d_agrica d_casual d_regula d_selfem d_mgnreg d_pensio d_remitt s_agrise s_agrica s_casual s_regula s_selfem s_mgnreg s_pensio s_remitt, after(pensio)



********** Wealth
* Rename
rename savings_HH savi
rename assets_ownland land
rename assets_housevalue hous
rename assets_livestock live
rename assets_goods good
rename assets_gold gold

* Dummy ownland
recode ownland (.=0)
ta ownland year, col nofreq
label define ownland 0"Own land: No" 1"Own land: Yes", replace
label values ownland ownland

* Housing
replace hous=0 if house==4

* Total
drop assets_total
foreach x in land hous gold good live savi {
replace `x'=0 if `x'==.
}
gen tot_weal=land+hous+gold+good+live+savi
order tot_weal, before(land)

* Dummies
foreach x in land hous gold good live savi {
gen d_`x'=0
}
foreach x in land hous gold good live savi {
replace d_`x'=1 if `x'!=0 & `x'!=.
}

* Share
foreach x in land hous gold good live savi {
g s_`x'=`x'*100/tot_weal
}

* Order
order d_land d_hous d_gold d_good d_live d_savi s_land s_hous s_gold s_good s_live s_savi, after(savi)



********** Expenses
* Rename
rename expenses_educ educ
rename expenses_food food
rename expenses_heal heal
rename expenses_cere cere

* Total
drop expenses_total
foreach x in educ food heal cere {
replace `x'=0 if `x'==.
}
gen tot_expe=educ+food+heal+cere
order tot_expe, before(educ)

* Dummies
foreach x in educ food heal cere {
gen d_`x'=0
}
foreach x in educ food heal cere {
replace d_`x'=1 if `x'!=0 & `x'!=.
}

* Share
foreach x in educ food heal cere {
g s_`x'=`x'*100/tot_expe
}


********** For 1,000 rupees
global rupees ///
tot_income tot_labinc agrise agrica casual regula selfem mgnreg remitt pensio ///
tot_weal land hous gold good live savi ///
tot_expe educ food heal cere

foreach x in $rupees {
replace `x'=`x'/1000
label var `x' "1k INR (2026)"
}


save "panel_v1", replace
****************************************
* END




