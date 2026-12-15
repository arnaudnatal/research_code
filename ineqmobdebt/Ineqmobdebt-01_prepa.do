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
* Debt 2010
****************************************
use"raw/RUME-loans_mainloans_new", clear

keep HHID2010 loanbalance2 imp1_debt_service imp1_interest_service lender4 loanreasongiven

rename imp1_interest_service interest_service
rename imp1_debt_service debt_service
rename lender4 lender
rename loanreasongiven reason
rename loanbalance2 balance


gen balancelender_wkp=balance if lender==1
gen balancelender_wkp=balance if lender==2
gen balancelender_wkp=balance if lender==3
gen balancelender_wkp=balance if lender==4
gen balancelender_wkp=balance if lender==5
gen balancelender_wkp=balance if lender==6
gen balancelender_wkp=balance if lender==7
gen balancelender_wkp=balance if lender==8
gen balancelender_wkp=balance if lender==9
gen balancelender_wkp=balance if lender==10


forvalues i=1/11 {
gen balancereason`i'=balance if reason==`i'
}

drop reason lender

collapse (sum) balance debt_service interest_service lender1 lender2 lender3 lender4 lender5 lender6 lender7 lender8 lender9 lender10 reason1 reason2 reason3 reason4 reason5 reason6 reason7 reason8 reason9 reason10 reason11 balancelender1 balancelender2 balancelender3 balancelender4 balancelender5 balancelender6 balancelender7 balancelender8 balancelender9 balancelender10 balancereason1 balancereason2 balancereason3 balancereason4 balancereason5 balancereason6 balancereason7 balancereason8 balancereason9 balancereason10 balancereason11, by(HHID2010)

*
rename lender1 lender_wkp
rename lender2 lender_rel
rename lender3 lender_lab
rename lender4 lender_paw
rename lender5 lender_mon
rename lender6 lender_fri
rename lender7 lender_mic
rename lender8 lender_ban
rename lender9 lender_mic
rename lender10 lender_ban

rename balancelender1 balancelender_wkp
rename balancelender2 balancelender_rel
rename balancelender3 balancelender_lab
rename balancelender4 balancelender_paw
rename balancelender5 balancelender_mon
rename balancelender6 balancelender_fri
rename balancelender7 balancelender_mic
rename balancelender8 balancelender_ban

*
rename reason1 reason_agr
rename reason2 reason_fam
rename reason3 reason_hea
rename reason4 reason_rep
rename reason5 reason_hou
rename reason6 reason_inv
rename reason7 reason_cer
rename reason8 reason_mar
rename reason9 reason_edu
rename reason10 reason_rel
rename reason11 reason_dea
rename reason12 reason_nor
rename reason13 reason_oth
rename balancereason1 balancereason_agr
rename balancereason2 balancereason_fam
rename balancereason3 balancereason_hea
rename balancereason4 balancereason_rep
rename balancereason5 balancereason_hou
rename balancereason6 balancereason_inv
rename balancereason7 balancereason_cer
rename balancereason8 balancereason_mar
rename balancereason9 balancereason_edu
rename balancereason10 balancereason_rel
rename balancereason11 balancereason_dea
rename balancereason12 balancereason_nor
rename balancereason13 balancereason_oth











save"_tempdebt2010", replace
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
merge 1:1 HHID2016 using "raw/NEEMSIS1-assets", keepusing(expenses_total expenses_food expenses_educ expenses_heal expenses_cere ///
assets_sizeownland assets_housevalue assets_livestock assets_goods assets_ownland assets_gold assets_total)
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

* Add debt
preserve
use"raw/NEEMSIS1-loans_mainloans_new", clear
keep HHID2016 loanbalance imp1_debt_service
collapse (sum) loanbalance imp1_debt_service, by(HHID2016)
save"_temp", replace
restore
merge 1:1 HHID2016 using "_temp"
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
merge 1:1 HHID2020 using "raw/NEEMSIS2-assets", keepusing(expenses_total expenses_food expenses_educ expenses_heal expenses_cere ///
assets_sizeownland assets_housevalue assets_livestock assets_goods assets_ownland assets_gold assets_total)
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

* Add debt
preserve
use"raw/NEEMSIS2-loans_mainloans_new", clear
keep HHID2020 loanbalance imp1_debt_service
collapse (sum) loanbalance imp1_debt_service, by(HHID2020)
save"_temp", replace
restore
merge 1:1 HHID2020 using "_temp"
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
merge 1:1 HHID2026 using "raw/NEEMSIS3-assets", keepusing(expenses_total expenses_food expenses_educ expenses_heal expenses_cere ///
assets_sizeownland assets_housevalue assets_livestock assets_goods assets_ownland assets_gold assets_total)
drop _merge
destring assets_sizeownland, replace

* Correction
*br expenses_food if HHID_panel=="MANAM33"
replace expenses_food=260000 if HHID_panel=="MANAM33"
replace expenses_total=expenses_educ+expenses_food+expenses_heal+expenses_cere if HHID_panel=="MANAM33"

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

* Add debt
preserve
use"raw/NEEMSIS3-loans_mainloans_new", clear
keep HHID2026 loanbalance imp1_debt_service
collapse (sum) loanbalance imp1_debt_service, by(HHID2026)
save"_temp", replace
restore
merge 1:1 HHID2026 using "_temp"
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
order expenses_total expenses_educ expenses_food expenses_heal expenses_cere, after(housetitle)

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

* Order
order d_educ d_food d_heal d_cere s_educ s_food s_heal s_cere, after(cere)




* Quanti deflate and round
global rupees ///
tot_income tot_labinc agrise agrica casual regula selfem mgnreg remitt pensio ///
tot_weal land hous gold good live savi ///
tot_expe educ food heal cere ///
loanbalance imp1_debt_service

foreach x in $rupees {
replace `x'=`x'*(100/53.28) if year==2010
replace `x'=`x'*(100/83.46) if year==2016
replace `x'=`x'*(100/124.19) if year==2026
replace `x'=round(`x',1)
replace `x'=`x'/1000
label var `x' "1k INR (2021)"
}

* Précision label
foreach x in tot_income tot_labinc agrise agrica casual regula selfem mgnreg remitt pensio tot_expe educ food heal cere {
label var `x' "Annual - 1k INR (2021)"
}

* Monthly income per capita
foreach x in tot_income tot_labinc agrise agrica casual regula selfem mgnreg remitt pensio {
gen month_`x'_pc=(`x'*1000)/(12*HHsize)
}

* Daily income per capita in PPP
foreach x in tot_income tot_labinc agrise agrica casual regula selfem mgnreg remitt pensio {
gen day_`x'_pc_ppp=(`x'*1000)/(365*HHsize*19.77)
}

order month_tot_income_pc month_tot_labinc_pc month_agrise_pc month_agrica_pc month_casual_pc month_regula_pc month_selfem_pc month_mgnreg_pc month_remitt_pc month_pensio_pc day_tot_income_pc_ppp day_tot_labinc_pc_ppp day_agrise_pc_ppp day_agrica_pc_ppp day_casual_pc_ppp day_regula_pc_ppp day_selfem_pc_ppp day_mgnreg_pc_ppp day_remitt_pc_ppp day_pensio_pc_ppp, after(s_remitt)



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
recode sizeownland goldquantity_HH dummymarriage loanbalance imp1_debt_service dummydemonetisation (.=0)
rename imp1_debt_service debtservice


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

*
save "panel_v1", replace
****************************************
* END














/*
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
*/








/*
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
*/






