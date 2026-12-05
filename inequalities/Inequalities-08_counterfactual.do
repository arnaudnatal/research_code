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


*Chernozhukov, Victor, Iván Fernández-Val, Blaise Melly. 2013. Inference on Counterfactual Distributions. Econometrica 81(6):2205–2268.







****************************************
* Counterfactual 
****************************************
use"econo_v1", clear

drop if year>2016
cdist logincome hhsize hhchild sexratio, by(year) statistics(mean variance iqr(10 90) gini) islog vce(bootstrap, seed(1))
cdist decomp, average


****************************************
* END




use"econo_v1", clear
drop if year>2016


cdist logincome hhsize hhchild sexratio ownland gold head_age head_women head_educ2 head_educ3 head_educ4 dalit, by(year) pooled decomp pdf(#99)
coefplot (., keep(Delta:)) (., keep(Coefs:)), noci at(_coef) recast(line) ///
    ylabel(-.4(.1).4) yline(0) ytitle("Density") xtitle("ln(wage)") ///
    plotlabels("Overall difference" "Composition adjusted difference")


	
	
	

