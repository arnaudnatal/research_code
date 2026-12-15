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
* Cumulative distribution function (CDF) pour DSR
****************************************
use"panel_v1", clear

*
preserve
keep if year==2010 | year==2016
reldist cdf dsr, by(year)
reldist graph, xtitle("Proportion of dsr 2010") ytitle("Proportion of dsr 2016-17") name(cdf1, replace) aspectratio() title("(a) 2010 / 2016-17")
restore

*
preserve
keep if year==2016 | year==2020
reldist cdf dsr, by(year)
reldist graph, xtitle("Proportion of dsr 2016-17") ytitle("Proportion of dsr 2020-21") name(cdf2, replace) aspectratio() title("(b) 2016-17 / 2020-21")
restore

*
preserve
keep if year==2020 | year==2026
reldist cdf dsr, by(year)
reldist graph, xtitle("Proportion of dsr 2020-21") ytitle("Proportion of dsr 2026") name(cdf3, replace) aspectratio() title("(c) 2020-21 / 2026")
restore

*
preserve
keep if year==2010 | year==2026
reldist cdf dsr, by(year)
reldist graph, xtitle("Proportion of dsr 2010") ytitle("Proportion of dsr 2026") name(cdf4, replace) aspectratio() title("(d) 2010 / 2026")
restore

*
graph combine cdf1 cdf2 cdf3 cdf4, col(2) name(cdf, replace)
graph export "graph/cdf_dsr.png", as(png) replace


****************************************
* END
















****************************************
* Cumulative distribution function (CDF) pour DAR
****************************************
use"panel_v1", clear

*
preserve
keep if year==2010 | year==2016
reldist cdf dar, by(year)
reldist graph, xtitle("Proportion of dsr 2010") ytitle("Proportion of dar 2016-17") name(cdf1, replace) aspectratio() title("(a) 2010 / 2016-17")
restore

*
preserve
keep if year==2016 | year==2020
reldist cdf dar, by(year)
reldist graph, xtitle("Proportion of dsr 2016-17") ytitle("Proportion of dar 2020-21") name(cdf2, replace) aspectratio() title("(b) 2016-17 / 2020-21")
restore

*
preserve
keep if year==2020 | year==2026
reldist cdf dar, by(year)
reldist graph, xtitle("Proportion of dsr 2020-21") ytitle("Proportion of dar 2026") name(cdf3, replace) aspectratio() title("(c) 2020-21 / 2026")
restore

*
preserve
keep if year==2010 | year==2026
reldist cdf dar, by(year)
reldist graph, xtitle("Proportion of dsr 2010") ytitle("Proportion of dar 2026") name(cdf4, replace) aspectratio() title("(d) 2010 / 2026")
restore

*
graph combine cdf1 cdf2 cdf3 cdf4, col(2) name(cdf, replace)
graph export "graph/cdf_dar.png", as(png) replace


****************************************
* END














****************************************
* Probability distribution function (PDF) pour DSR
**************************************** 
use"panel_v1", clear

*** 2010 / 2016
preserve
keep if year==2010 | year==2016
* Overall
reldist pdf dsr, by(year) histogram
reldist graph, title("Overall") ylabel(0(.5)3) xtitle("Proportion of dsr 2010") ytitle("") noci name(overall, replace)
* Location shift
reldist pdf dsr, by(year) adjust(:shape, multiplicative) histogram
reldist graph, title("Location shift") ylabel(0(.5)3) xtitle("Proportion of dsr 2010") ytitle("") noci name(location, replace)
* Shape shift
reldist pdf dsr, by(year) adjust(location, multiplicative) histogram
reldist graph, title("Shape shift") ylabel(0(.5)3) xtitle("Proportion of dsr 2010") ytitle("") noci name(shape, replace)
*
graph combine overall location shape, imargin(zero) col(3) name(pdf1, replace) title("(a) 2010 / 2016-17")
restore

*** 2016 / 2020
preserve
keep if year==2016 | year==2020
* Overall
reldist pdf dsr, by(year) histogram
reldist graph, title("Overall") ylabel(0(.5)3) xtitle("Proportion of dsr 2016-17") ytitle("") noci name(overall, replace)
* Location shift
reldist pdf dsr, by(year) adjust(:shape, multiplicative) histogram
reldist graph, title("Location shift") ylabel(0(.5)3) xtitle("Proportion of dsr 2016-17") ytitle("") noci name(location, replace)
* Shape shift
reldist pdf dsr, by(year) adjust(location, multiplicative) histogram
reldist graph, title("Shape shift") ylabel(0(.5)3) xtitle("Proportion of dsr 2016-17") ytitle("") noci name(shape, replace)
*
graph combine overall location shape, imargin(zero) col(3) name(pdf2, replace)title("(b) 2016-17 / 2020-21")
restore

*** 2020 / 2026
preserve
keep if year==2020 | year==2026
* Overall
reldist pdf dsr, by(year) histogram
reldist graph, title("Overall") ylabel(0(1)5) xtitle("Proportion of dsr 2020-21") ytitle("") noci name(overall, replace)
* Location shift
reldist pdf dsr, by(year) adjust(:shape, multiplicative) histogram
reldist graph, title("Location shift") ylabel(0(1)5) xtitle("Proportion of dsr 2020-21") ytitle("") noci name(location, replace)
* Shape shift
reldist pdf dsr, by(year) adjust(location, multiplicative) histogram
reldist graph, title("Shape shift") ylabel(0(1)5) xtitle("Proportion of dsr 2020-21") ytitle("") noci name(shape, replace)
*
graph combine overall location shape, imargin(zero) col(3) name(pdf3, replace) title("(c) 2020-21 / 2026")
restore

*** Combine
graph combine pdf1 pdf2 pdf3, col(1) name(pdf, replace)
graph export "graph/pdf_dsr.png", as(png) replace



*** 2010 / 2026
preserve
keep if year==2010 | year==2026
* Overall
reldist pdf dsr, by(year) histogram
reldist graph, title("Overall") ylabel(0(1)7.5) xtitle("Proportion of dsr 2010") ytitle("") noci name(overall, replace)
* Location shift
reldist pdf dsr, by(year) adjust(:shape, multiplicative) histogram
reldist graph, title("Location shift") ylabel(0(1)7.5) xtitle("Proportion of dsr 2010") ytitle("") noci name(location, replace)
* Shape shift
reldist pdf dsr, by(year) adjust(location, multiplicative) histogram
reldist graph, title("Shape shift") ylabel(0(1)7.5) xtitle("Proportion of dsr 2010") ytitle("") noci name(shape, replace)
*
graph combine overall location shape, imargin(zero) col(3) name(pdf4, replace) title("2010 / 2026")
graph export "graph/pdf1026_dsr.png", as(png) replace
restore


****************************************
* END
















****************************************
* Probability distribution function (PDF) pour DAR
**************************************** 
use"panel_v1", clear

*** 2010 / 2016
preserve
keep if year==2010 | year==2016
* Overall
reldist pdf dar, by(year) histogram
reldist graph, title("Overall") ylabel(0(.5)3) xtitle("Proportion of dar 2010") ytitle("") noci name(overall, replace)
* Location shift
reldist pdf dar, by(year) adjust(:shape, multiplicative) histogram
reldist graph, title("Location shift") ylabel(0(.5)3) xtitle("Proportion of dar 2010") ytitle("") noci name(location, replace)
* Shape shift
reldist pdf dar, by(year) adjust(location, multiplicative) histogram
reldist graph, title("Shape shift") ylabel(0(.5)3) xtitle("Proportion of dar 2010") ytitle("") noci name(shape, replace)
*
graph combine overall location shape, imargin(zero) col(3) name(pdf1, replace) title("(a) 2010 / 2016-17")
restore

*** 2016 / 2020
preserve
keep if year==2016 | year==2020
* Overall
reldist pdf dar, by(year) histogram
reldist graph, title("Overall") ylabel(0(.5)3) xtitle("Proportion of dar 2016-17") ytitle("") noci name(overall, replace)
* Location shift
reldist pdf dar, by(year) adjust(:shape, multiplicative) histogram
reldist graph, title("Location shift") ylabel(0(.5)3) xtitle("Proportion of dar 2016-17") ytitle("") noci name(location, replace)
* Shape shift
reldist pdf dar, by(year) adjust(location, multiplicative) histogram
reldist graph, title("Shape shift") ylabel(0(.5)3) xtitle("Proportion of dar 2016-17") ytitle("") noci name(shape, replace)
*
graph combine overall location shape, imargin(zero) col(3) name(pdf2, replace)title("(b) 2016-17 / 2020-21")
restore

*** 2020 / 2026
preserve
keep if year==2020 | year==2026
* Overall
reldist pdf dar, by(year) histogram
reldist graph, title("Overall") ylabel(0(1)5) xtitle("Proportion of dar 2020-21") ytitle("") noci name(overall, replace)
* Location shift
reldist pdf dar, by(year) adjust(:shape, multiplicative) histogram
reldist graph, title("Location shift") ylabel(0(1)5) xtitle("Proportion of dar 2020-21") ytitle("") noci name(location, replace)
* Shape shift
reldist pdf dar, by(year) adjust(location, multiplicative) histogram
reldist graph, title("Shape shift") ylabel(0(1)5) xtitle("Proportion of dar 2020-21") ytitle("") noci name(shape, replace)
*
graph combine overall location shape, imargin(zero) col(3) name(pdf3, replace) title("(c) 2020-21 / 2026")
restore

*** Combine
graph combine pdf1 pdf2 pdf3, col(1) name(pdf, replace)
graph export "graph/pdf_dar.png", as(png) replace



*** 2010 / 2026
preserve
keep if year==2010 | year==2026
* Overall
reldist pdf dar, by(year) histogram
reldist graph, title("Overall") ylabel(0(1)7.5) xtitle("Proportion of dar 2010") ytitle("") noci name(overall, replace)
* Location shift
reldist pdf dar, by(year) adjust(:shape, multiplicative) histogram
reldist graph, title("Location shift") ylabel(0(1)7.5) xtitle("Proportion of dar 2010") ytitle("") noci name(location, replace)
* Shape shift
reldist pdf dar, by(year) adjust(location, multiplicative) histogram
reldist graph, title("Shape shift") ylabel(0(1)7.5) xtitle("Proportion of dar 2010") ytitle("") noci name(shape, replace)
*
graph combine overall location shape, imargin(zero) col(3) name(pdf4, replace) title("2010 / 2026")
graph export "graph/pdf1026_dar.png", as(png) replace
restore


****************************************
* END





















****************************************
* MRP pour DSR
**************************************** 
use"panel_v1", clear

*** 2010 / 2016
preserve
keep if year==2010 | year==2016
reldist mrp dsr, by(year) multiplicative
restore

*** 2016 / 2020
preserve
keep if year==2016 | year==2020
reldist mrp dsr, by(year) multiplicative
restore

*** 2020 / 2026
preserve
keep if year==2020 | year==2026
reldist mrp dsr, by(year) multiplicative
restore

*** 2010 / 2026
preserve
keep if year==2010 | year==2026
reldist mrp dsr, by(year) multiplicative
restore

****************************************
* END














****************************************
* MRP pour DAR
**************************************** 
use"panel_v1", clear

*** 2010 / 2016
preserve
keep if year==2010 | year==2016
reldist mrp dar, by(year) multiplicative
restore

*** 2016 / 2020
preserve
keep if year==2016 | year==2020
reldist mrp dar, by(year) multiplicative
restore

*** 2020 / 2026
preserve
keep if year==2020 | year==2026
reldist mrp dar, by(year) multiplicative
restore

*** 2010 / 2026
preserve
keep if year==2010 | year==2026
reldist mrp dar, by(year) multiplicative
restore

****************************************
* END
