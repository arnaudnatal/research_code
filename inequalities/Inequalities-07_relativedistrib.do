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
* Relative distribution
****************************************
/*
doi: 10.1177/1536867X211063147
*/
use"panel_v1", clear

keep HHID_panel year month_tot_income_pc dalit
rename month_tot_income_pc income
reshape wide income, i(HHID_panel) j(year)


********** Cumulative distribution function (CDF)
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

reldist cdf income2016 income2010
reldist graph, xtitle("Proportion of income 2010") ytitle("Proportion of income 2016") name(cdf1, replace) aspectratio(1.2)


reldist cdf income2020 income2016
reldist graph, xtitle("Proportion of income 2016") ytitle("Proportion of income 2020") name(cdf2, replace) aspectratio(1.2)


reldist cdf income2026 income2020
reldist graph, xtitle("Proportion of income 2020") ytitle("Proportion of income 2026") name(cdf3, replace) aspectratio(1.2)

graph combine cdf1 cdf2 cdf3, col(3) name(cdf, replace)
graph export "graph/cdf.png", as(png) replace

********** Probability distribution function (PDF)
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

/*
*** 2010 / 2016
* Overall
reldist pdf income2016 income2010
reldist graph, title("Overall") name(overall, replace)
* Location shift
reldist pdf income2016 income2010, adjust(:shape, multiplicative)
reldist graph, title("Location shift") name(location, replace)
* Shape shift
reldist pdf income2016 income2010, adjust(location, multiplicative)
reldist graph, title("Shape shift") name(shape, replace)
*
graph combine overall location shape, imargin(zero) col (3)
*/



********** Histogram
/*
Comme les PDF
*/
*** 2010 / 2016
* Overall
reldist pdf income2016 income2010, histogram
reldist graph, title("Overall") ylabel(0(.5)3) xtitle("Proportion of income 2010") ytitle("") noci name(overall, replace)
* Location shift
reldist pdf income2016 income2010, adjust(:shape, multiplicative) histogram
reldist graph, title("Location shift") ylabel(0(.5)3) xtitle("Proportion of income 2010") ytitle("") noci name(location, replace)
* Shape shift
reldist pdf income2016 income2010, adjust(location, multiplicative) histogram
reldist graph, title("Shape shift") ylabel(0(.5)3) xtitle("Proportion of income 2010") ytitle("") noci name(shape, replace)
*
graph combine overall location shape, imargin(zero) col(3) name(pdf1, replace)

*** 2016 / 2020
* Overall
reldist pdf income2020 income2016, histogram
reldist graph, title("Overall") ylabel(0(.5)2) xtitle("Proportion of income 2016") ytitle("") noci name(overall, replace)
* Location shift
reldist pdf income2020 income2016, adjust(:shape, multiplicative) histogram
reldist graph, title("Location shift") ylabel(0(.5)2) xtitle("Proportion of income 2016") ytitle("") noci name(location, replace)
* Shape shift
reldist pdf income2020 income2016, adjust(location, multiplicative) histogram
reldist graph, title("Shape shift") ylabel(0(.5)2) xtitle("Proportion of income 2016") ytitle("") noci name(shape, replace)
*
graph combine overall location shape, imargin(zero) col(3) name(pdf2, replace)

*** 2020 / 2026
* Overall
reldist pdf income2026 income2020, histogram
reldist graph, title("Overall") ylabel(0(.5)5) xtitle("Proportion of income 2020") ytitle("") noci name(overall, replace)
* Location shift
reldist pdf income2026 income2020, adjust(:shape, multiplicative) histogram
reldist graph, title("Location shift") ylabel(0(.5)5) xtitle("Proportion of income 2020") ytitle("") noci name(location, replace)
* Shape shift
reldist pdf income2026 income2020, adjust(location, multiplicative) histogram
reldist graph, title("Shape shift") ylabel(0(.5)5) xtitle("Proportion of income 2020") ytitle("") noci name(shape, replace)
*
graph combine overall location shape, imargin(zero) col(3) name(pdf3, replace)

*** Combine
graph combine pdf1 pdf2 pdf3, col(1) name(pdf, replace)
graph export "graph/pdf.png", as(png) replace


********** MRP
/*
MRP = polarisation globale
LRP = polarisation dans la moitiée inférieure
URP = polarisation dans la moitée supérieure

−1		Concentration maximale autour de la médiane
−0,5	Dépolarisation
0		Absence de variation nette de polarisation selon l'indice
+0,5	Polarisation positive
+1		Polarisation maximale vers les extrémités

Donc : Plus l'indice est positif, plus les revenus s'éloignent du centre de la distribution de référence ajustée. Plus il est négatif, plus ils se concentrent autour de la médiane.

*/

reldist mrp income2016 income2010, multiplicative
reldist mrp income2020 income2016, multiplicative
reldist mrp income2026 income2020, multiplicative





****************************************
* END




























****************************************
* Relative distribution
****************************************
/*
doi: 10.1177/1536867X211063147
*/
use"panel_v1", clear

keep HHID_panel year loanbalance
rename loanbalance debt
reshape wide debt, i(HHID_panel) j(year)


********** Cumulative distribution function (CDF)
reldist cdf debt2016 debt2010
reldist graph, xtitle("Proportion of debt 2010") ytitle("Proportion of debt 2016") name(cdf1, replace) aspectratio(1.2)

reldist cdf debt2020 debt2016
reldist graph, xtitle("Proportion of debt 2016") ytitle("Proportion of debt 2020") name(cdf2, replace) aspectratio(1.2)

graph combine cdf1 cdf2, col(2) name(cdf, replace)
graph export "graph/cdf_debt.png", as(png) replace

********** Probability distribution function (PDF)
*** 2010 / 2016
* Overall
reldist pdf debt2016 debt2010, histogram
reldist graph, title("Overall") ylabel(0(.5)3) xtitle("Proportion of debt 2010") ytitle("") noci name(overall, replace)
* Location shift
reldist pdf debt2016 debt2010, adjust(:shape, multiplicative) histogram
reldist graph, title("Location shift") ylabel(0(.5)3) xtitle("Proportion of debt 2010") ytitle("") noci name(location, replace)
* Shape shift
reldist pdf debt2016 debt2010, adjust(location, multiplicative) histogram
reldist graph, title("Shape shift") ylabel(0(.5)3) xtitle("Proportion of debt 2010") ytitle("") noci name(shape, replace)
*
graph combine overall location shape, imargin(zero) col(3) name(pdf1, replace)

*** 2016 / 2020
* Overall
reldist pdf debt2020 debt2016, histogram
reldist graph, title("Overall") ylabel(0(.5)2) xtitle("Proportion of debt 2016") ytitle("") noci name(overall, replace)
* Location shift
reldist pdf debt2020 debt2016, adjust(:shape, multiplicative) histogram
reldist graph, title("Location shift") ylabel(0(.5)2) xtitle("Proportion of debt 2016") ytitle("") noci name(location, replace)
* Shape shift
reldist pdf debt2020 debt2016, adjust(location, multiplicative) histogram
reldist graph, title("Shape shift") ylabel(0(.5)2) xtitle("Proportion of debt 2016") ytitle("") noci name(shape, replace)
*
graph combine overall location shape, imargin(zero) col(3) name(pdf2, replace)

*** Combine
graph combine pdf1 pdf2, col(1) name(pdf, replace)
graph export "graph/pdf_debt.png", as(png) replace


********** MRP
/*
MRP = polarisation globale
LRP = polarisation dans la moitiée inférieure
URP = polarisation dans la moitée supérieure

−1		Concentration maximale autour de la médiane
−0,5	Dépolarisation
0		Absence de variation nette de polarisation selon l'indice
+0,5	Polarisation positive
+1		Polarisation maximale vers les extrémités

Donc : Plus l'indice est positif, plus les revenus s'éloignent du centre de la distribution de référence ajustée. Plus il est négatif, plus ils se concentrent autour de la médiane.

*/

reldist mrp debt2016 debt2010, multiplicative
reldist mrp debt2020 debt2016, multiplicative





****************************************
* END

