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
* Growth incidence curve
****************************************
use"panel_v1", clear

keep HHID_panel year day_tot_income_pc_ppp
rename day_tot_income_pc_ppp income
reshape wide income, j(year) i(HHID_panel)

*
gicur income2010 income2016, xtitle("Percentiles") title("2010 - 2016-17") ///
ylabel(-1.5(.5)1.5) ///
legend(pos(6) col(3))
graph save g1, replace

*
gicur income2016 income2020, xtitle("Percentiles") title("2016-17 - 2020-21") ///
ylabel(-1.5(.5)1.5) ///
legend(pos(6) col(3))
graph save g2, replace

*
gicur income2020 income2026, xtitle("Percentiles") title("2020-21 - 2026") ///
ylabel(-1.5(.5)1.5) ///
legend(pos(6) col(3))
graph save g3, replace

*
gicur income2010 income2026, xtitle("Percentiles") title("2010 - 2026") ///
ylabel(-1.5(.5)1.5) ///
legend(pos(6) col(3))
graph save g4, replace

*
forvalues i=1/4 {
graph use g`i', name(g`i', replace)
}
grc1leg g1 g2 g3 g4, col(2) name(comb, replace)
graph export "graph/gic.png", as(png) replace

****************************************
* END













****************************************
* Cumulative distribution function (CDF)
****************************************
/*
x : percentile de la distribution en 2010
y : proportion cumulée de ménages en 2016 ayant un revenu inférieur ou égal au revenu correspondant au percentile de référence

Si CDF au dessus de la diagonale : Davantage de ménages sous le niveau de revenu de référence, donc détérioration distributionnelle des revenus au seuil considéré.

Si CDF sur la diagonale : Même proportion cumulée de ménages sous ce niveau de revenu

Si CDF en dessous de la diagonale : Moins de ménages sous le niveau de revenu de référence, donc amélioration distributionnelle des revenus au seuil considéré.

L'écart vertical à la diagonale représente une différence de proportions cumulées, exprimée en points de pourcentage. Plus la courbe est éloignée de la diagonale, plus le changement de proportion cumulée est important au niveau de revenu considéré.

Si la CDF est confondue avec la diagonale : stabilité de la distribution des revenus entre les deux périodes. Cela n'exclut pas une mobilité individuelle des ménages.
Si la CDF est complètement sous la diagonale : amélioration généralisée de la distribution des revenus. À chaque seuil, moins de ménages disposent d'un revenu inférieur à celui-ci.
Si la CDF est complètement au dessus de la diagonale : détérioration généralisée de la distribution des revenus. À chaque seuil, davantage de ménages disposent d'un revenu inférieur à celui-ci.
Si forme de S (au dessus puis en dessous) : détérioration dans le bas de la distribution et amélioration dans le haut. Profil compatible avec un accroissement de la dispersion des revenus et une polarisation.
Si forme de S inversé (en dessous puis au dessus) : amélioration dans le bas de la distribution et détérioration dans le haut. Profil compatible avec une compression des revenus et une réduction de leur dispersion.
*/

use"panel_v1", clear

*
preserve
keep if year==2010 | year==2016
reldist cdf day_tot_income_pc_ppp, by(year)
reldist graph, xtitle("Proportion of income 2010") ytitle("Proportion of income 2016-17") name(cdf1, replace) aspectratio() title("(a) 2010 / 2016-17")
restore

*
preserve
keep if year==2016 | year==2020
reldist cdf day_tot_income_pc_ppp, by(year)
reldist graph, xtitle("Proportion of income 2016-17") ytitle("Proportion of income 2020-21") name(cdf2, replace) aspectratio() title("(b) 2016-17 / 2020-21")
restore

*
preserve
keep if year==2020 | year==2026
reldist cdf day_tot_income_pc_ppp, by(year)
reldist graph, xtitle("Proportion of income 2020-21") ytitle("Proportion of income 2026") name(cdf3, replace) aspectratio() title("(c) 2020-21 / 2026")
restore

*
preserve
keep if year==2010 | year==2026
reldist cdf day_tot_income_pc_ppp, by(year)
reldist graph, xtitle("Proportion of income 2010") ytitle("Proportion of income 2026") name(cdf4, replace) aspectratio() title("(d) 2010 / 2026")
restore

*
graph combine cdf1 cdf2 cdf3 cdf4, col(2) name(cdf, replace)
graph export "graph/cdf.png", as(png) replace


****************************************
* END













****************************************
* Probability distribution function (PDF)
**************************************** 
/*
x : percentiles de la distribution des revenus en 2010
y : rapport entre la densité des revenus de 2016 et celle de 2010 aux niveaux de revenu correspondants

Donc quand x=0.2,on regarde ce qui se passe en 2016 autour du niveau de revenu correpondant au 20e percentile de 2010

Quand y<1, sous représentation
Quand y>1, surreprésentation
Donc :
y=0.25 --> densité inférieure de 75%
y=0.50 --> densité deux fois plus faible
y=0.80 --> densité inférieure de 20%
y=1.20 --> densité supérieure de 20%
y=1.50 --> densité supérieure de 50%

Si courbe horizontale à 1 : stabilité de la distribution, les différents niveaux de revenu sont représentés dans les mêmes proportions.

Si courbe croissante : moins de faibles revenus et davantage de hauts revenus, déplacement de la distribution vers des revenus plus élevés.

Si courbe décroissante : davantage de faibles revenus et moins de hauts revenus, déplacement de la distribution vers des revenus plus faibles.

Si courbe en U : surreprésentation des faibles et hauts revenus, sous-représentation des revenus intermédiaires, donc polarisation et érosion de la classe moyenne.

Si courbe en U inversé : sous-représentation des deux extrémités et surreprésentation des revenus intermédiaires, donc profil compatible avec un renforcement de la classe moyenne et une dépolarisation.

Si courbe en J : faibles revenus relativement stables ou sous-représentés, érosion des revenus intermédiaires et forte surreprésentation des hauts revenus.

MAIS ATTENTION : Mix effet de niveau et de structure.

Il faut donc compléter en neutralisant les effets de médiane.
*/

use"panel_v1", clear

*** 2010 / 2016
preserve
keep if year==2010 | year==2016
* Overall
reldist pdf day_tot_income_pc_ppp, by(year) histogram
reldist graph, title("Overall") ylabel(0(.5)3) xtitle("Proportion of income 2010") ytitle("") noci name(overall, replace)
* Location shift
reldist pdf day_tot_income_pc_ppp, by(year) adjust(:shape, multiplicative) histogram
reldist graph, title("Location shift") ylabel(0(.5)3) xtitle("Proportion of income 2010") ytitle("") noci name(location, replace)
* Shape shift
reldist pdf day_tot_income_pc_ppp, by(year) adjust(location, multiplicative) histogram
reldist graph, title("Shape shift") ylabel(0(.5)3) xtitle("Proportion of income 2010") ytitle("") noci name(shape, replace)
*
graph combine overall location shape, imargin(zero) col(3) name(pdf1, replace) title("(a) 2010 / 2016-17")
restore

*** 2016 / 2020
preserve
keep if year==2016 | year==2020
* Overall
reldist pdf day_tot_income_pc_ppp, by(year) histogram
reldist graph, title("Overall") ylabel(0(.5)3) xtitle("Proportion of income 2016-17") ytitle("") noci name(overall, replace)
* Location shift
reldist pdf day_tot_income_pc_ppp, by(year) adjust(:shape, multiplicative) histogram
reldist graph, title("Location shift") ylabel(0(.5)3) xtitle("Proportion of income 2016-17") ytitle("") noci name(location, replace)
* Shape shift
reldist pdf day_tot_income_pc_ppp, by(year) adjust(location, multiplicative) histogram
reldist graph, title("Shape shift") ylabel(0(.5)3) xtitle("Proportion of income 2016-17") ytitle("") noci name(shape, replace)
*
graph combine overall location shape, imargin(zero) col(3) name(pdf2, replace)title("(b) 2016-17 / 2020-21")
restore

*** 2020 / 2026
preserve
keep if year==2020 | year==2026
* Overall
reldist pdf day_tot_income_pc_ppp, by(year) histogram
reldist graph, title("Overall") ylabel(0(1)5) xtitle("Proportion of income 2020-21") ytitle("") noci name(overall, replace)
* Location shift
reldist pdf day_tot_income_pc_ppp, by(year) adjust(:shape, multiplicative) histogram
reldist graph, title("Location shift") ylabel(0(1)5) xtitle("Proportion of income 2020-21") ytitle("") noci name(location, replace)
* Shape shift
reldist pdf day_tot_income_pc_ppp, by(year) adjust(location, multiplicative) histogram
reldist graph, title("Shape shift") ylabel(0(1)5) xtitle("Proportion of income 2020-21") ytitle("") noci name(shape, replace)
*
graph combine overall location shape, imargin(zero) col(3) name(pdf3, replace) title("(c) 2020-21 / 2026")
restore

*** Combine
graph combine pdf1 pdf2 pdf3, col(1) name(pdf, replace)
graph export "graph/pdf.png", as(png) replace



*** 2010 / 2026
preserve
keep if year==2010 | year==2026
* Overall
reldist pdf day_tot_income_pc_ppp, by(year) histogram
reldist graph, title("Overall") ylabel(0(1)7.5) xtitle("Proportion of income 2010") ytitle("") noci name(overall, replace)
* Location shift
reldist pdf day_tot_income_pc_ppp, by(year) adjust(:shape, multiplicative) histogram
reldist graph, title("Location shift") ylabel(0(1)7.5) xtitle("Proportion of income 2010") ytitle("") noci name(location, replace)
* Shape shift
reldist pdf day_tot_income_pc_ppp, by(year) adjust(location, multiplicative) histogram
reldist graph, title("Shape shift") ylabel(0(1)7.5) xtitle("Proportion of income 2010") ytitle("") noci name(shape, replace)
*
graph combine overall location shape, imargin(zero) col(3) name(pdf4, replace) title("2010 / 2026")
graph export "graph/pdf1026.png", as(png) replace
restore


****************************************
* END













****************************************
* MRP
**************************************** 
/*
MRP = polarisation globale
LRP = polarisation dans la moitiée inférieure
URP = polarisation dans la moitée supérieure
.
−1		Concentration maximale autour de la médiane
−0,5	Dépolarisation
0		Absence de variation nette de polarisation selon l'indice
+0,5	Polarisation positive
+1		Polarisation maximale vers les extrémités
.
Donc : Plus l'indice est positif, plus les revenus s'éloignent du centre de la distribution de référence ajustée. Plus il est négatif, plus ils se concentrent autour de la médiane.

*/
cls
use"panel_v1", clear

*** 2010 / 2016
preserve
keep if year==2010 | year==2016
reldist mrp day_tot_income_pc_ppp, by(year) multiplicative
restore
/*
The results indicate that the 2016 distribution is indeed more polarized because the value of the MRP is positive, of substantial magnitude (the possible range of the MRP is between −1 and 1), and significantly different from 0. Furthermore, the breakup into polarization of the lower half (LRP) and the upper half (URP) of the distribution suggests that the degree of relative polarization is similar in both tails.
*/

*** 2016 / 2020
preserve
keep if year==2016 | year==2020
reldist mrp day_tot_income_pc_ppp, by(year) multiplicative
restore
/*
Rien
*/

*** 2020 / 2026
preserve
keep if year==2020 | year==2026
reldist mrp day_tot_income_pc_ppp, by(year) multiplicative
restore
/*
Depolarisation dans l'upper half of the distribution.
*/

*** 2010 / 2026
preserve
keep if year==2010 | year==2026
reldist mrp day_tot_income_pc_ppp, by(year) multiplicative
restore
/*
Depolarisation dans l'upper half of the distribution.
*/


********** Covariate balancing
*** 2010 / 2016
preserve
keep if year==2010 | year==2016
reldist hist head_edulevel, by(year) categorical
reldist graph, noci xtitle(Proportion of income 2010) ytitle(Relative density)
restore


preserve
keep if year==2010 | year==2016
reldist pdf month_tot_income_pc, by(year) histogram ///
balance(i.dalit i.ownland head_age i.head_sex i.head_edulevel HHsize)
reldist graph, noci
restore

 ///
head_age i.head_sex i.head_edulevel ///
i.dummydemonetisation i.dummymarriage ///
sexratio nonworkersratio)


****************************************
* END
