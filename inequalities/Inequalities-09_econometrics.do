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
cd"C:\Users\anatal\Documents\Ongoing_Inequalities\Analysis"
ssc install blindschemes, replace
set scheme plotplain, perm
*-------------------------







****************************************
* FE
****************************************
use"panel_v1", clear

xtset panelvar time

xtreg month_tot_income_pc ///
L.c.month_tot_income_pc##L.c.month_tot_income_pc ///
L.c.savi L.c.live L.c.good L.c.hous L.i.ownland L.c.goldquantity_HH ///
L.c.tot_expe ///
i.caste ///
i.dummycovid i.dummydemonetisation i.dummymarriage ///
, fe


*ssc install xtdpdml
xtdpdml month_tot_income_pc ///
L.savi L.live L.good L.hous L.ownland L.goldquantity_HH ///
L.tot_expe ///
dalit ///
dummycovid dummydemonetisation dummymarriage


****************************************
* END
