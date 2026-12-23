

set maxvar 15000

log using "C:\Users\rmjdshc\OneDrive - University College London\Learning\Papers\Domestic fuel burning\outputs\log_files\01. FEV1.log", replace

clear
*add wave 11.
do "C:/Users/rmjdshc/OneDrive - University College London/Learning/Papers/Domestic fuel burning/code/02a. Diagnosed_lung_disease.do"
do "C:/Users/rmjdshc/OneDrive - University College London/Learning/Papers/Domestic fuel burning/code/02a. Fuel_poverty.do"
do "C:/Users/rmjdshc/OneDrive - University College London/Learning/Papers/Domestic fuel burning/code/02a. urban.do"
do "C:/Users/rmjdshc/OneDrive - University College London/Learning/Papers/Domestic fuel burning/code/02a. wealth.do"
do "C:/Users/rmjdshc/OneDrive - University College London/Learning/Papers/Domestic fuel burning/code/02a. IMD_quintiles.do"
do "C:/Users/rmjdshc/OneDrive - University College London/Learning/Papers/Domestic fuel burning/code/02a. Home_features.do"
do "C:/Users/rmjdshc/OneDrive - University College London/Learning/Papers/Domestic fuel burning/code/02a. Smoking.do"
do "C:/Users/rmjdshc/OneDrive - University College London/Learning/Papers/Domestic fuel burning/code/02a. SolidFuelUse.do"


***Lung function
*Wave 2.
use "C:\Users\rmjdshc\OneDrive - University College London\ELSA\UKDS\EUL\5050 - ELSA\UKDA-5050-stata\stata\stata13_se\wave_2_nurse_data_v2.dta", clear
keep idauniq fev1 fev2 fev3 htfev fvc1 fvc2 fvc3 htfvc htval w2wtnur sex confage wtval
drop fev1 fev2 fev3 fvc1 fvc2 fvc3  // focus on maximum value
keep if w2wtnur!=.
svyset [pw=w2wtnur]
*maximum
mvdecode htfev htfvc htval wtval,mv(-1)
summ htfev htfvc   // 7024
rename htfev htfev2
rename htfvc htfvc2
rename htval htval2
rename confage age2
rename sex sex2
summ age2
replace age2=90 if age2==99
summ age2
gen wave2=1

*ethnicity.
sort idauniq
merge 1:1 idauniq using "C:\Users\rmjdshc\OneDrive - University College London\ELSA\UKDS\EUL\5050 - ELSA\UKDA-5050-stata\stata\stata13_se\wave_2_core_data_v4.dta", keepusing(fqethn)
keep if _m==3
drop _m
rename fqethn fqethn2

*education and tenure.
sort idauniq
merge 1:1 idauniq using "C:\Users\rmjdshc\OneDrive - University College London\ELSA\UKDS\EUL\5050 - ELSA (latest download)\5050\UKDA-5050-stata\stata\stata13_se\wave_2_ifs_derived_variables.dta", keepusing(tenure edqual)
rename tenure tenure2
rename edqual edqual2

rename wtval wtval2
summ htval2 wtval2


keep idauniq w2wtnur wtval2 htfev2 htfvc2 htval2 sex2 age2 wave2 fqethn2 tenure2 edqual2
sort idauniq
save "N:\Temp\Tempw2.dta", replace



*Wave4.
use "C:\Users\rmjdshc\OneDrive - University College London\ELSA\UKDS\EUL\5050 - ELSA\UKDA-5050-stata\stata\stata13_se\wave_4_nurse_data.dta", clear
keep idauniq fev1 fev2 fev3 htfev fvc1 fvc2 fvc3 htfvc htval dhsex confage wtval
drop fev1 fev2 fev3 fvc1 fvc2 fvc3  // focus on maximum value
*maximum
mvdecode htfev htfvc htval wtval,mv(-1)
summ htfev htfvc htval   // 7024
rename htfev htfev4
rename htfvc htfvc4
rename htval htval4
rename confage age4
rename dhsex sex4
summ age4
*replace age4=92 if age4==99
summ age4
gen wave4=1
rename wtval wtval4
summ htval4 wtval4

keep idauniq htfev4 htfvc4 wtval4 htval4 sex4 age4 wave4
sort idauniq
save "N:\Temp\Tempw4.dta", replace


*Wave6.
use "C:\Users\rmjdshc\OneDrive - University College London\ELSA\UKDS\EUL\5050 - ELSA\UKDA-5050-stata\stata\stata13_se\wave_6_elsa_nurse_data_v2.dta", clear
renvars, lower
keep idauniq htfvc prfvc pcfvc htfev prfev pcfev htval w6nurwt sex htok indager wtval
drop prfvc pcfvc prfev pcfev  // focus on maximum value
*maximum
mvdecode htfev htfvc htval wtval,mv(-1)
summ htfev htfvc htval   // 7024
rename htfev htfev6
rename htfvc htfvc6
rename htval htval6
rename indager age6
rename sex sex6
summ age6
*replace age6=94 if age6==-7
summ age6
gen wave6=1
rename wtval wtval6
summ htval6 wtval6

keep idauniq htfev6 htfvc6 htval6 wtval6 sex6 age6 wave6
sort idauniq
save "N:\Temp\Tempw6.dta", replace


*w11.
use "S:\FPHS_EPH_ELSA_Shared\W11\Final_archive_files and collaborator file\Wave 11 UKDS\Nurse\wave_11_elsa_nurse_data_eul.dta", clear
renvars, lower
keep idauniq htfvc prfvc pcfvc htfev prfev pcfev htval sex htok indager wtval quality
drop prfvc pcfvc prfev pcfev  // focus on maximum value
*maximum
mvdecode htfev htfvc htval wtval,mv(-9 -1)
summ htfev htfvc htval   // 4210
rename htfev htfev11
rename htfvc htfvc11
rename htval htval11
rename indager age11
rename sex sex11
summ age11
*replace age11=96 if age11==-7
gen wave11=1
rename wtval wtval11
summ htval11 wtval11 htfev11 htfvc11

tab1 quality if !missing(htfev)
keep idauniq htfev11 htfvc11 wtval11 htval11 sex11 age11 wave11
sort idauniq
save "N:\Temp\Tempw11.dta", replace


************************.
*Put the files together.
************************.

use "N:\Temp\Tempw2.dta", clear
sort idauniq 
merge 1:1 idauniq using "N:\Temp\Tempw4.dta"
drop if _m==2
drop _m
sort idauniq 
merge 1:1 idauniq using "N:\Temp\Tempw6.dta"
drop if _m==2
drop _m
merge 1:1 idauniq using "N:\Temp\Tempw11.dta"
drop if _m==2
drop _m

tab1 wave*

*******************************************.
*condition on having measured LF at wave 2.
*******************************************.

summ htfev2
keep if !missing(htfev2)
keep if !missing(w2wtnur) 
count  // 7024

sort idauniq
merge 1:1 idauniq using "N:\Temp\chronic2.dta",keepusing(lung2 asthma2) nogen
merge 1:1 idauniq using "N:\Temp\chronic4.dta",keepusing(lung4 asthma4) nogen
merge 1:1 idauniq using "N:\Temp\chronic6.dta",keepusing(lung6 asthma6) nogen
merge 1:1 idauniq using "N:\Temp\chronic11.dta",keepusing(lung11 asthma11) nogen

merge 1:1 idauniq using "N:\Temp\Housing_vars2.dta",keepusing(exposure2 coal2 wood2) nogen
merge 1:1 idauniq using "N:\Temp\Housing_vars4.dta",keepusing(exposure4 coal4 wood4) nogen
merge 1:1 idauniq using "N:\Temp\Housing_vars6.dta",keepusing(exposure6 coal6 wood6) nogen
merge 1:1 idauniq using "N:\Temp\Housing_vars11.dta",keepusing(exposure11 coal11 wood11) nogen

merge 1:1 idauniq using "N:\Temp\wealth2.dta", nogen
merge 1:1 idauniq using "N:\Temp\wealth4.dta", nogen
merge 1:1 idauniq using "N:\Temp\wealth6.dta", nogen
merge 1:1 idauniq using "N:\Temp\wealth11.dta", nogen

merge 1:1 idauniq using "N:\Temp\hf2.dta", keepusing(nrooms2 hooldm2 npeople2) nogen
merge 1:1 idauniq using "N:\Temp\hf4.dta", keepusing(nrooms4 hooldm4 npeople4) nogen
merge 1:1 idauniq using "N:\Temp\hf6.dta", keepusing(nrooms6 hooldm6 npeople6) nogen
merge 1:1 idauniq using "N:\Temp\hf11.dta", keepusing(nrooms11 hooldm11 npeople11) nogen

merge 1:1 idauniq using "N:\Temp\smoke2.dta", keepusing(smokerstat2) nogen
merge 1:1 idauniq using "N:\Temp\smoke4.dta", keepusing(smokerstat4) nogen
merge 1:1 idauniq using "N:\Temp\smoke6.dta", keepusing(smokerstat6) nogen
merge 1:1 idauniq using "N:\Temp\smoke11.dta", keepusing(smokerstat11) nogen

merge 1:1 idauniq using "N:\Temp\urban2.dta", keepusing(urban2) nogen
merge 1:1 idauniq using "N:\Temp\urban4.dta", keepusing(urban4) nogen
merge 1:1 idauniq using "N:\Temp\urban6.dta", keepusing(urban6) nogen
*merge 1:1 idauniq using "N:\Temp\urban11.dta", keepusing(urban11) nogen
merge 1:1 idauniq using "C:\Users\rmjdshc\OneDrive - University College London\Learning\Papers\Domestic fuel burning\outputs\urban_w1_w11.dta",keepusing(urban11) nogen

merge 1:1 idauniq using "N:\Temp\imdq_w2.dta", keepusing(imdq_w2) nogen

merge 1:1 idauniq using "N:\Temp\Fuel_poverty2.dta", keepusing(fuel_pov2) nogen
merge 1:1 idauniq using "N:\Temp\Fuel_poverty4.dta", keepusing(fuel_pov4) nogen
merge 1:1 idauniq using "N:\Temp\Fuel_poverty6.dta", keepusing(fuel_pov6) nogen
merge 1:1 idauniq using "N:\Temp\Fuel_poverty11.dta", keepusing(fuel_pov11) nogen

*Self-reported.
egen SResp2 = anymatch(lung2 asthma2),values(1)
egen SResp4 = anymatch(lung4 asthma4),values(1)
egen SResp6 = anymatch(lung6 asthma6),values(1)
egen SResp11 = anymatch(lung11 asthma11),values(1)
tab1 SResp*
tab1 exposure*

summ htfev*

drop if htfev2<1
count if htfev2==1



*(Wave 2 report: p.150)
*Owing to a training error, some nurses reported FEV1/FVC ratio instead of
*FEV1. Since it was not possible to detect where this error had occurred, any
*FEV1 that was less than 1.00 was disregarded.
count if htfev4<1
count if htfev6<1
count if htfev11<1

*6524
count if !missing(htfev2) & !missing(htfev4) // 4096
count if !missing(htfev2) & !missing(htfev6) // 3324
count if !missing(htfev2) & !missing(htfev11) // 1110
di (6524+4096+3324+1110)

egen LFwaves =  rownonmiss(htfev2 htfev4 htfev6 htfev11)
tab1 LFwaves if !missing(htfev2)
di (1919)+(2*1535)+(3*2215)+(4*855)

/*
This left an analytical sample of 6,524, who provided a total of 15,054 person-wave observations over the four nurse visits. 
A total of 855 participants provided lung function data at each wave; 1,919 provided data only at baseline (wave 2); 1,535 and 2215 
provided lung function data for two and three of the four waves, respectively. 
*/

*use of solid fuel (affluent [19.5%] and fuel-poor [19.4%]).
preserve
keep if !missing(htfev2)
tab wealth2 exposure2, row
tab fuel_pov2 exposure2, row
restore

tab1 edqual2

*edqual_4C.
recode edqual2 (1=1) (2/3=2) (4/5=3) (6=3) (7=4) (-9/-1=4), gen(edqual2_4C)  // 
mvdecode edqual2_4C,mv(-9 -8/-1)
label define educlbl 1 "degree" 2 "a level/below deg" 3 "o level/cse/foreign/other" 4 "no qual" 
label values  edqual2_4C  educlbl
tab1 edqual2_4C

*ethnicity
tab1 fqethn2
recode fqethn2 (-9/-8=1)
tab1 fqethn2

*tenure
tab1 tenure2
recode tenure2 (1=1) (2=2) (3 4 5 6 = 3)
recode tenure2 (-9/-1=1)
tab1 tenure2

summ age2 age4 age6 age11

replace age2 = 90 if age2==99
replace age4 = age2+4 if age4==99
replace age6 = age2+8 if age6==-7
replace age11 = age2+19 if age11==-7

keep idauniq htfev* wtval* htval* sex* age* SResp* exposure* coal* wood* wealth* smokerstat* nrooms* hooldm* npeople* urban* w2wtnur imdq_w2 edqual2_4C fqethn2 fuel_pov2 tenure2
mvdecode imdq_w2,mv(-55 -1)



reshape long htfev wtval htval sex age SResp exposure coal wood wealth smokerstat nrooms hooldm npeople urban, i(idauniq) j(time)
replace htfev = round(htfev,.01) if time==6
*set baseline to 0.
*replace time = time-2
*replace time = 0 if time==2
*replace time = 2 if time==4
*replace time = 4 if time==6
*replace time = 9 if time==11

replace time = 0 if time==2
replace time = 4 if time==4
replace time = 8 if time==6
replace time = 19 if time==11
tab1 time


gen age_c = age-52
*for MI purposes (coding for logit has be 0/1).
recode urban (2=1) (1=0)
*age as categorical.
recode age (50/59=1 "50-59") (60/69=2 "60-69") (70/79=3 "70-79") (80/max=4 "80+"), gen(agegrp)
tab1 agegrp
*do not impute outcome.
drop if missing(htfev)
unique idauniq
*2 (0)
*4 (2)
*6 (4)
*7 (5)
*8 (6)
*9 (7)
*10 (8)
*11 (9)
unique idauniq

*Number of unique values of idauniq is 6524
*Number of records is 15054

**************************.
*centre ht at the average
**************************.

*replace htval=htval-165.55

tab1 npeople
recode npeople (3/10=3)
tab1 fuel_pov2


*************************
*MI.
*************************

set seed 358347988

mi set mlong
mi register imputed wtval htval SResp exposure wealth smokerstat nrooms hooldm urban imdq_w2    // variables to impute



mi impute chained ///
(regress) htval wtval ///
(logit) urban ///
(mlogit) wealth smokerstat imdq_w2 SResp exposure nrooms hooldm = sex age htfev edqual2_4C npeople, add(10)

mi convert flong, clear

*Main model.
mi estimate,saving("N:\Temp\S1.ster",replace) esample(esampleS1): mixed htfev i.sex c.time i.agegrp c.htval i.exposure i.agegrp##c.htval##i.sex i.agegrp#c.time i.sex#c.time i.exposure#c.time i.smokerstat i.smokerstat#c.time i.urban i.urban#c.time i.wealth ///
i.edqual2_4C i.fqethn2 i.imd i.tenure2 i.npeople i.nrooms i.hooldm i.fuel_pov2 c.wtval || idauniq: time, mle var

*FEV1 trajectories by exposure
mimrgns using "N:\Temp\S1.ster", esample(esampleS1) at(time=(0(1)19) exposure=(0) agegrp==2)
mimrgns using "N:\Temp\S1.ster", esample(esampleS1) at(time=(0(1)19) exposure=(1) agegrp==2)

*3-way interactions
mi estimate,saving("N:\Temp\m1.ster",replace) esample(esamplem1): mixed htfev i.sex c.time i.agegrp c.htval i.exposure i.agegrp##c.htval##i.sex i.agegrp#c.time i.sex#c.time i.exposure#c.time i.smokerstat i.smokerstat#c.time i.urban i.urban#c.time i.wealth ///
i.edqual2_4C i.fqethn2 i.imd i.tenure2 i.npeople i.nrooms i.hooldm i.fuel_pov2 ///
i.exposure##c.time##i.urban i.exposure##c.time##i.sex c.wtval || idauniq:, mle var
mimrgns using "N:\Temp\m1.ster", esample(esamplem1) at(time=(0(1)19) exposure=(0 1) sex=(1) agegrp==2)
mimrgns using "N:\Temp\m1.ster", esample(esamplem1) at(time=(0(1)19) exposure=(0 1) sex=(2) agegrp==2)
*difference in slope (-0.0038) - different for men and women? (stronger for men, no difference in women).

di "finished main analysis"

*****************************
*Stratified analyses
*****************************

clear all
use "N:\Temp\Tempw2.dta", clear
sort idauniq 
merge 1:1 idauniq using "N:\Temp\Tempw4.dta"
drop if _m==2
drop _m
sort idauniq 
merge 1:1 idauniq using "N:\Temp\Tempw6.dta"
drop if _m==2
drop _m
merge 1:1 idauniq using "N:\Temp\Tempw11.dta"
drop if _m==2
drop _m

tab1 wave*

*******************************************.
*condition on having measured LF at wave 2.
*******************************************.

summ htfev2
keep if !missing(htfev2)
keep if !missing(w2wtnur) 
count  // 7024

sort idauniq
merge 1:1 idauniq using "N:\Temp\chronic2.dta",keepusing(lung2 asthma2) nogen
merge 1:1 idauniq using "N:\Temp\chronic4.dta",keepusing(lung4 asthma4) nogen
merge 1:1 idauniq using "N:\Temp\chronic6.dta",keepusing(lung6 asthma6) nogen
merge 1:1 idauniq using "N:\Temp\chronic11.dta",keepusing(lung11 asthma11) nogen

merge 1:1 idauniq using "N:\Temp\Housing_vars2.dta",keepusing(exposure2 coal2 wood2) nogen
merge 1:1 idauniq using "N:\Temp\Housing_vars4.dta",keepusing(exposure4 coal4 wood4) nogen
merge 1:1 idauniq using "N:\Temp\Housing_vars6.dta",keepusing(exposure6 coal6 wood6) nogen
merge 1:1 idauniq using "N:\Temp\Housing_vars11.dta",keepusing(exposure11 coal11 wood11) nogen

merge 1:1 idauniq using "N:\Temp\wealth2.dta", nogen
merge 1:1 idauniq using "N:\Temp\wealth4.dta", nogen
merge 1:1 idauniq using "N:\Temp\wealth6.dta", nogen
merge 1:1 idauniq using "N:\Temp\wealth11.dta", nogen

merge 1:1 idauniq using "N:\Temp\hf2.dta", keepusing(nrooms2 hooldm2 npeople2) nogen
merge 1:1 idauniq using "N:\Temp\hf4.dta", keepusing(nrooms4 hooldm4 npeople4) nogen
merge 1:1 idauniq using "N:\Temp\hf6.dta", keepusing(nrooms6 hooldm6 npeople6) nogen
merge 1:1 idauniq using "N:\Temp\hf11.dta", keepusing(nrooms11 hooldm11 npeople11) nogen

merge 1:1 idauniq using "N:\Temp\smoke2.dta", keepusing(smokerstat2) nogen
merge 1:1 idauniq using "N:\Temp\smoke4.dta", keepusing(smokerstat4) nogen
merge 1:1 idauniq using "N:\Temp\smoke6.dta", keepusing(smokerstat6) nogen
merge 1:1 idauniq using "N:\Temp\smoke11.dta", keepusing(smokerstat11) nogen

merge 1:1 idauniq using "N:\Temp\urban2.dta", keepusing(urban2) nogen
merge 1:1 idauniq using "N:\Temp\urban4.dta", keepusing(urban4) nogen
merge 1:1 idauniq using "N:\Temp\urban6.dta", keepusing(urban6) nogen
*merge 1:1 idauniq using "N:\Temp\urban11.dta", keepusing(urban11) nogen
merge 1:1 idauniq using "C:\Users\rmjdshc\OneDrive - University College London\Learning\Papers\Domestic fuel burning\outputs\urban_w1_w11.dta",keepusing(urban11) nogen

merge 1:1 idauniq using "N:\Temp\imdq_w2.dta", keepusing(imdq_w2) nogen

merge 1:1 idauniq using "N:\Temp\Fuel_poverty2.dta", keepusing(fuel_pov2) nogen
merge 1:1 idauniq using "N:\Temp\Fuel_poverty4.dta", keepusing(fuel_pov4) nogen
merge 1:1 idauniq using "N:\Temp\Fuel_poverty6.dta", keepusing(fuel_pov6) nogen
merge 1:1 idauniq using "N:\Temp\Fuel_poverty11.dta", keepusing(fuel_pov11) nogen

*Self-reported.
egen SResp2 = anymatch(lung2 asthma2),values(1)
egen SResp4 = anymatch(lung4 asthma4),values(1)
egen SResp6 = anymatch(lung6 asthma6),values(1)
egen SResp11 = anymatch(lung11 asthma11),values(1)
tab1 SResp*
tab1 exposure*

summ htfev*

drop if htfev2<1
count if htfev2==1



*(Wave 2 report: p.150)
*Owing to a training error, some nurses reported FEV1/FVC ratio instead of
*FEV1. Since it was not possible to detect where this error had occurred, any
*FEV1 that was less than 1.00 was disregarded.
count if htfev4<1
count if htfev6<1
count if htfev11<1

*6524
count if !missing(htfev2) & !missing(htfev4) // 4096
count if !missing(htfev2) & !missing(htfev6) // 3324
count if !missing(htfev2) & !missing(htfev11) // 1110
di (6524+4096+3324+1110)

egen LFwaves =  rownonmiss(htfev2 htfev4 htfev6 htfev11)
tab1 LFwaves if !missing(htfev2)
di (1919)+(2*1535)+(3*2215)+(4*855)

/*
This left an analytical sample of 6,524, who provided a total of 15,054 person-wave observations over the four nurse visits. 
A total of 855 participants provided lung function data at each wave; 1,919 provided data only at baseline (wave 2); 1,535 and 2215 
provided lung function data for two and three of the four waves, respectively. 
*/

*use of solid fuel (affluent [19.5%] and fuel-poor [19.4%]).
preserve
keep if !missing(htfev2)
tab wealth2 exposure2, row
tab fuel_pov2 exposure2, row
restore

tab1 edqual2

*edqual_4C.
recode edqual2 (1=1) (2/3=2) (4/5=3) (6=3) (7=4) (-9/-1=4), gen(edqual2_4C)  // 
mvdecode edqual2_4C,mv(-9 -8/-1)
label define educlbl 1 "degree" 2 "a level/below deg" 3 "o level/cse/foreign/other" 4 "no qual" 
label values  edqual2_4C  educlbl
tab1 edqual2_4C

*ethnicity
tab1 fqethn2
recode fqethn2 (-9/-8=1)
tab1 fqethn2

*tenure
tab1 tenure2
recode tenure2 (1=1) (2=2) (3 4 5 6 = 3)
recode tenure2 (-9/-1=1)
tab1 tenure2

summ age2 age4 age6 age11

replace age2 = 90 if age2==99
replace age4 = age2+4 if age4==99
replace age6 = age2+8 if age6==-7
replace age11 = age2+19 if age11==-7

keep idauniq htfev* wtval* htval* sex* age* SResp* exposure* coal* wood* wealth* smokerstat* nrooms* hooldm* npeople* urban* w2wtnur imdq_w2 edqual2_4C fqethn2 fuel_pov2 tenure2
mvdecode imdq_w2,mv(-55 -1)
gen basewealth = wealth2

reshape long htfev wtval htval sex age SResp exposure coal wood wealth smokerstat nrooms hooldm npeople urban, i(idauniq) j(time)
replace htfev = round(htfev,.01) if time==6
*set baseline to 0.
*replace time = time-2
*replace time = 0 if time==2
*replace time = 2 if time==4
*replace time = 4 if time==6
*replace time = 9 if time==11

replace time = 0 if time==2
replace time = 4 if time==4
replace time = 8 if time==6
replace time = 19 if time==11
tab1 time


gen age_c = age-52
*for MI purposes (coding for logit has be 0/1).
recode urban (2=1) (1=0)
*age as categorical.
recode age (50/59=1 "50-59") (60/69=2 "60-69") (70/79=3 "70-79") (80/max=4 "80+"), gen(agegrp)
tab1 agegrp
*do not impute outcome.
drop if missing(htfev)
unique idauniq
*Number of unique values of idauniq is 6524
*Number of records is 15054


tab1 npeople
recode npeople (3/10=3)
tab1 fuel_pov2 
tab1 basewealth

save "C:\Users\rmjdshc\OneDrive - University College London\Learning\Papers\Domestic fuel burning\data\For_stratified_analyses.dta", replace


*Models: fuel poverty and wealth.
*Fuel poverty.
cls
use "C:\Users\rmjdshc\OneDrive - University College London\Learning\Papers\Domestic fuel burning\data\For_stratified_analyses.dta", clear
set seed 35834792

mi set mlong
mi register imputed wtval htval SResp exposure wealth smokerstat nrooms hooldm urban imdq_w2    // variables to impute

mi impute chained ///
(regress) htval wtval ///
(logit) urban ///
(mlogit) wealth smokerstat imdq_w2 SResp exposure nrooms hooldm = sex age htfev edqual2_4C npeople, add(10) by(fuel_pov2)

mi convert flong, clear

*Main model.
mi estimate: mixed htfev i.sex c.time i.agegrp c.htval i.exposure i.agegrp##c.htval##i.sex i.agegrp#c.time i.sex#c.time i.exposure#c.time i.smokerstat i.smokerstat#c.time i.urban i.urban#c.time i.wealth ///
i.edqual2_4C i.fqethn2 i.imd i.tenure2 i.npeople i.nrooms i.hooldm c.wtval if fuel_pov2==0 || idauniq: time, mle var

*Main model.
mi estimate: mixed htfev i.sex c.time i.agegrp c.htval i.exposure i.agegrp##c.htval##i.sex i.agegrp#c.time i.sex#c.time i.exposure#c.time i.smokerstat i.smokerstat#c.time i.urban i.urban#c.time i.wealth ///
i.edqual2_4C i.fqethn2 i.imd i.tenure2 i.npeople i.nrooms i.hooldm c.wtval if fuel_pov2==1 || idauniq: time, mle var

di "finished stratified analysis by FP"

*Wealth.
use "C:\Users\rmjdshc\OneDrive - University College London\Learning\Papers\Domestic fuel burning\data\For_stratified_analyses.dta", clear
drop if basewealth==.

set seed 35834790

mi set mlong
mi register imputed wtval htval SResp exposure smokerstat nrooms hooldm urban imdq_w2    // variables to impute

mi impute chained ///
(regress) htval wtval ///
(logit) urban ///
(mlogit) smokerstat imdq_w2 SResp exposure nrooms hooldm = sex age htfev edqual2_4C npeople, add(10) by(basewealth) 

mi convert flong, clear

*Main model.
mi estimate: mixed htfev i.sex c.time i.agegrp c.htval i.exposure i.agegrp##c.htval##i.sex i.agegrp#c.time i.sex#c.time i.exposure#c.time i.smokerstat i.smokerstat#c.time i.urban i.urban#c.time i.fuel_pov2 ///
i.edqual2_4C i.fqethn2 i.imd i.tenure2 i.npeople i.nrooms i.hooldm c.wtval if basewealth==1 || idauniq: time, mle var

*Main model.
mi estimate: mixed htfev i.sex c.time i.agegrp c.htval i.exposure i.agegrp##c.htval##i.sex i.agegrp#c.time i.sex#c.time i.exposure#c.time i.smokerstat i.smokerstat#c.time i.urban i.urban#c.time i.fuel_pov2 ///
i.edqual2_4C i.fqethn2 i.imd i.tenure2 i.npeople i.nrooms i.hooldm c.wtval if basewealth==2 || idauniq: time, mle var

*Main model.
mi estimate: mixed htfev i.sex c.time i.agegrp c.htval i.exposure i.agegrp##c.htval##i.sex i.agegrp#c.time i.sex#c.time i.exposure#c.time i.smokerstat i.smokerstat#c.time i.urban i.urban#c.time i.fuel_pov2 ///
i.edqual2_4C i.fqethn2 i.imd i.tenure2 i.npeople i.nrooms i.hooldm c.wtval if basewealth==3 || idauniq: time, mle var

di "finished stratified analysis by wealth"


*****************************************.
*Exclude those on treatment at wave 2.
*****************************************.

use "N:\Temp\Tempw2.dta", clear
sort idauniq 
merge 1:1 idauniq using "N:\Temp\Tempw4.dta"
drop if _m==2
drop _m
sort idauniq 
merge 1:1 idauniq using "N:\Temp\Tempw6.dta"
drop if _m==2
drop _m
merge 1:1 idauniq using "N:\Temp\Tempw11.dta"
drop if _m==2
drop _m

tab1 wave*

*******************************************.
*condition on having measured LF at wave 2.
*******************************************.

summ htfev2
keep if !missing(htfev2)
keep if !missing(w2wtnur) 
count  // 7024

sort idauniq
merge 1:1 idauniq using "N:\Temp\chronic2.dta",keepusing(lung2 asthma2) nogen
merge 1:1 idauniq using "N:\Temp\chronic4.dta",keepusing(lung4 asthma4) nogen
merge 1:1 idauniq using "N:\Temp\chronic6.dta",keepusing(lung6 asthma6) nogen
merge 1:1 idauniq using "N:\Temp\chronic11.dta",keepusing(lung11 asthma11) nogen

merge 1:1 idauniq using "N:\Temp\Housing_vars2.dta",keepusing(exposure2 coal2 wood2) nogen
merge 1:1 idauniq using "N:\Temp\Housing_vars4.dta",keepusing(exposure4 coal4 wood4) nogen
merge 1:1 idauniq using "N:\Temp\Housing_vars6.dta",keepusing(exposure6 coal6 wood6) nogen
merge 1:1 idauniq using "N:\Temp\Housing_vars11.dta",keepusing(exposure11 coal11 wood11) nogen

merge 1:1 idauniq using "N:\Temp\wealth2.dta", nogen
merge 1:1 idauniq using "N:\Temp\wealth4.dta", nogen
merge 1:1 idauniq using "N:\Temp\wealth6.dta", nogen
merge 1:1 idauniq using "N:\Temp\wealth11.dta", nogen

merge 1:1 idauniq using "N:\Temp\hf2.dta", keepusing(nrooms2 hooldm2 npeople2) nogen
merge 1:1 idauniq using "N:\Temp\hf4.dta", keepusing(nrooms4 hooldm4 npeople4) nogen
merge 1:1 idauniq using "N:\Temp\hf6.dta", keepusing(nrooms6 hooldm6 npeople6) nogen
merge 1:1 idauniq using "N:\Temp\hf11.dta", keepusing(nrooms11 hooldm11 npeople11) nogen

merge 1:1 idauniq using "N:\Temp\smoke2.dta", keepusing(smokerstat2) nogen
merge 1:1 idauniq using "N:\Temp\smoke4.dta", keepusing(smokerstat4) nogen
merge 1:1 idauniq using "N:\Temp\smoke6.dta", keepusing(smokerstat6) nogen
merge 1:1 idauniq using "N:\Temp\smoke11.dta", keepusing(smokerstat11) nogen

merge 1:1 idauniq using "N:\Temp\urban2.dta", keepusing(urban2) nogen
merge 1:1 idauniq using "N:\Temp\urban4.dta", keepusing(urban4) nogen
merge 1:1 idauniq using "N:\Temp\urban6.dta", keepusing(urban6) nogen
*merge 1:1 idauniq using "N:\Temp\urban11.dta", keepusing(urban11) nogen
merge 1:1 idauniq using "C:\Users\rmjdshc\OneDrive - University College London\Learning\Papers\Domestic fuel burning\outputs\urban_w1_w11.dta",keepusing(urban11) nogen

merge 1:1 idauniq using "N:\Temp\imdq_w2.dta", keepusing(imdq_w2) nogen

merge 1:1 idauniq using "N:\Temp\Fuel_poverty2.dta", keepusing(fuel_pov2) nogen
merge 1:1 idauniq using "N:\Temp\Fuel_poverty4.dta", keepusing(fuel_pov4) nogen
merge 1:1 idauniq using "N:\Temp\Fuel_poverty6.dta", keepusing(fuel_pov6) nogen
merge 1:1 idauniq using "N:\Temp\Fuel_poverty11.dta", keepusing(fuel_pov11) nogen

*Self-reported.
egen SResp2 = anymatch(lung2 asthma2),values(1)
egen SResp4 = anymatch(lung4 asthma4),values(1)
egen SResp6 = anymatch(lung6 asthma6),values(1)
egen SResp11 = anymatch(lung11 asthma11),values(1)
tab1 SResp*
tab1 exposure*

summ htfev*

drop if htfev2<1
count if htfev2==1

*(Wave 2 report: p.150)
*Owing to a training error, some nurses reported FEV1/FVC ratio instead of
*FEV1. Since it was not possible to detect where this error had occurred, any
*FEV1 that was less than 1.00 was disregarded.
count if htfev4<1
count if htfev6<1
count if htfev11<1

*6524
count if !missing(htfev2) & !missing(htfev4) // 4096
count if !missing(htfev2) & !missing(htfev6) // 3324
count if !missing(htfev2) & !missing(htfev11) // 1110
di (6524+4096+3324+1110)

egen LFwaves =  rownonmiss(htfev2 htfev4 htfev6 htfev11)
tab1 LFwaves if !missing(htfev2)
di (1919)+(2*1535)+(3*2215)+(4*855)

/*
This left an analytical sample of 6,524, who provided a total of 15,054 person-wave observations over the four nurse visits. 
A total of 855 participants provided lung function data at each wave; 1,919 provided data only at baseline (wave 2); 1,535 and 2215 
provided lung function data for two and three of the four waves, respectively. 
*/

*use of solid fuel (affluent [19.5%] and fuel-poor [19.4%]).
preserve
keep if !missing(htfev2)
tab wealth2 exposure2, row
tab fuel_pov2 exposure2, row
restore

tab1 edqual2

*edqual_4C.
recode edqual2 (1=1) (2/3=2) (4/5=3) (6=3) (7=4) (-9/-1=4), gen(edqual2_4C)  // 
mvdecode edqual2_4C,mv(-9 -8/-1)
label define educlbl 1 "degree" 2 "a level/below deg" 3 "o level/cse/foreign/other" 4 "no qual" 
label values  edqual2_4C  educlbl
tab1 edqual2_4C

*ethnicity
tab1 fqethn2
recode fqethn2 (-9/-8=1)
tab1 fqethn2

*tenure
tab1 tenure2
recode tenure2 (1=1) (2=2) (3 4 5 6 = 3)
recode tenure2 (-9/-1=1)
tab1 tenure2

summ age2 age4 age6 age11

replace age2 = 90 if age2==99
replace age4 = age2+4 if age4==99
replace age6 = age2+8 if age6==-7
replace age11 = age2+19 if age11==-7

keep idauniq htfev* wtval* htval* sex* age* SResp* exposure* coal* wood* wealth* smokerstat* nrooms* hooldm* npeople* urban* w2wtnur imdq_w2 edqual2_4C fqethn2 fuel_pov2 tenure2
mvdecode imdq_w2,mv(-55 -1)
count

sort idauniq
merge 1:1 idauniq using "S:\FPHS_EPH_ELSA_Shared\UKDS\5050_July_2026\UKDA-5050-stata\stata\stata13_se\wave_2_core_data_v4.dta", keepusing(HeLng)
tab1 _merge
drop if _m==2
count if !missing(htfev2) & HeLng==1
drop if !missing(htfev2) & HeLng==1


reshape long htfev wtval htval sex age SResp exposure coal wood wealth smokerstat nrooms hooldm npeople urban, i(idauniq) j(time)
replace htfev = round(htfev,.01) if time==6
replace time = 0 if time==2
replace time = 4 if time==4
replace time = 8 if time==6
replace time = 19 if time==11
tab1 time


gen age_c = age-52
*for MI purposes (coding for logit has be 0/1).
recode urban (2=1) (1=0)
*age as categorical.
recode age (50/59=1 "50-59") (60/69=2 "60-69") (70/79=3 "70-79") (80/max=4 "80+"), gen(agegrp)
tab1 agegrp
*do not impute outcome.
drop if missing(htfev)
unique idauniq

*Number of unique values of idauniq is 6524
*Number of records is 15054
di 6524-149  // 6375

tab1 npeople
recode npeople (3/10=3)
tab1 fuel_pov2

set seed 35834001

mi set mlong
mi register imputed wtval htval SResp exposure wealth smokerstat nrooms hooldm urban imdq_w2    // variables to impute

mi impute chained ///
(regress) htval wtval ///
(logit) urban ///
(mlogit) wealth smokerstat imdq_w2 SResp exposure nrooms hooldm = sex age htfev edqual2_4C npeople, add(10)

mi convert flong, clear

*Main model.
mi estimate: mixed htfev i.sex c.time i.agegrp c.htval i.exposure i.agegrp##c.htval##i.sex i.agegrp#c.time i.sex#c.time i.exposure#c.time i.smokerstat i.smokerstat#c.time i.urban i.urban#c.time i.wealth ///
i.edqual2_4C i.fqethn2 i.imd i.tenure2 i.npeople i.nrooms i.hooldm i.fuel_pov2 c.wtval || idauniq: time, mle var


*************************************************************.
*adjust for baseline: model trajectories from wave 4 onwards.
*************************************************************.

use "N:\Temp\Tempw2.dta", clear
sort idauniq 
merge 1:1 idauniq using "N:\Temp\Tempw4.dta"
drop if _m==2
drop _m
sort idauniq 
merge 1:1 idauniq using "N:\Temp\Tempw6.dta"
drop if _m==2
drop _m
merge 1:1 idauniq using "N:\Temp\Tempw11.dta"
drop if _m==2
drop _m

tab1 wave*

*******************************************.
*condition on having measured LF at wave 2.
*******************************************.

summ htfev2
keep if !missing(htfev2)
keep if !missing(w2wtnur) 
count  // 7024

sort idauniq
merge 1:1 idauniq using "N:\Temp\chronic2.dta",keepusing(lung2 asthma2) nogen
merge 1:1 idauniq using "N:\Temp\chronic4.dta",keepusing(lung4 asthma4) nogen
merge 1:1 idauniq using "N:\Temp\chronic6.dta",keepusing(lung6 asthma6) nogen
merge 1:1 idauniq using "N:\Temp\chronic11.dta",keepusing(lung11 asthma11) nogen

merge 1:1 idauniq using "N:\Temp\Housing_vars2.dta",keepusing(exposure2 coal2 wood2) nogen
merge 1:1 idauniq using "N:\Temp\Housing_vars4.dta",keepusing(exposure4 coal4 wood4) nogen
merge 1:1 idauniq using "N:\Temp\Housing_vars6.dta",keepusing(exposure6 coal6 wood6) nogen
merge 1:1 idauniq using "N:\Temp\Housing_vars11.dta",keepusing(exposure11 coal11 wood11) nogen

merge 1:1 idauniq using "N:\Temp\wealth2.dta", nogen
merge 1:1 idauniq using "N:\Temp\wealth4.dta", nogen
merge 1:1 idauniq using "N:\Temp\wealth6.dta", nogen
merge 1:1 idauniq using "N:\Temp\wealth11.dta", nogen

merge 1:1 idauniq using "N:\Temp\hf2.dta", keepusing(nrooms2 hooldm2 npeople2) nogen
merge 1:1 idauniq using "N:\Temp\hf4.dta", keepusing(nrooms4 hooldm4 npeople4) nogen
merge 1:1 idauniq using "N:\Temp\hf6.dta", keepusing(nrooms6 hooldm6 npeople6) nogen
merge 1:1 idauniq using "N:\Temp\hf11.dta", keepusing(nrooms11 hooldm11 npeople11) nogen

merge 1:1 idauniq using "N:\Temp\smoke2.dta", keepusing(smokerstat2) nogen
merge 1:1 idauniq using "N:\Temp\smoke4.dta", keepusing(smokerstat4) nogen
merge 1:1 idauniq using "N:\Temp\smoke6.dta", keepusing(smokerstat6) nogen
merge 1:1 idauniq using "N:\Temp\smoke11.dta", keepusing(smokerstat11) nogen

merge 1:1 idauniq using "N:\Temp\urban2.dta", keepusing(urban2) nogen
merge 1:1 idauniq using "N:\Temp\urban4.dta", keepusing(urban4) nogen
merge 1:1 idauniq using "N:\Temp\urban6.dta", keepusing(urban6) nogen
*merge 1:1 idauniq using "N:\Temp\urban11.dta", keepusing(urban11) nogen
merge 1:1 idauniq using "C:\Users\rmjdshc\OneDrive - University College London\Learning\Papers\Domestic fuel burning\outputs\urban_w1_w11.dta",keepusing(urban11) nogen

merge 1:1 idauniq using "N:\Temp\imdq_w2.dta", keepusing(imdq_w2) nogen

merge 1:1 idauniq using "N:\Temp\Fuel_poverty2.dta", keepusing(fuel_pov2) nogen
merge 1:1 idauniq using "N:\Temp\Fuel_poverty4.dta", keepusing(fuel_pov4) nogen
merge 1:1 idauniq using "N:\Temp\Fuel_poverty6.dta", keepusing(fuel_pov6) nogen
merge 1:1 idauniq using "N:\Temp\Fuel_poverty11.dta", keepusing(fuel_pov11) nogen

*Self-reported.
egen SResp2 = anymatch(lung2 asthma2),values(1)
egen SResp4 = anymatch(lung4 asthma4),values(1)
egen SResp6 = anymatch(lung6 asthma6),values(1)
egen SResp11 = anymatch(lung11 asthma11),values(1)
tab1 SResp*
tab1 exposure*

summ htfev*

drop if htfev2<1
count if htfev2==1

*(Wave 2 report: p.150)
*Owing to a training error, some nurses reported FEV1/FVC ratio instead of
*FEV1. Since it was not possible to detect where this error had occurred, any
*FEV1 that was less than 1.00 was disregarded.
count if htfev4<1
count if htfev6<1
count if htfev11<1

*6524
count if !missing(htfev2) & !missing(htfev4) // 4096
count if !missing(htfev2) & !missing(htfev6) // 3324
count if !missing(htfev2) & !missing(htfev11) // 1110
di (6524+4096+3324+1110)

egen LFwaves =  rownonmiss(htfev2 htfev4 htfev6 htfev11)
tab1 LFwaves if !missing(htfev2)
di (1919)+(2*1535)+(3*2215)+(4*855)

/*
This left an analytical sample of 6,524, who provided a total of 15,054 person-wave observations over the four nurse visits. 
A total of 855 participants provided lung function data at each wave; 1,919 provided data only at baseline (wave 2); 1,535 and 2215 
provided lung function data for two and three of the four waves, respectively. 
*/

*use of solid fuel (affluent [19.5%] and fuel-poor [19.4%]).
preserve
keep if !missing(htfev2)
tab wealth2 exposure2, row
tab fuel_pov2 exposure2, row
restore

tab1 edqual2

*edqual_4C.
recode edqual2 (1=1) (2/3=2) (4/5=3) (6=3) (7=4) (-9/-1=4), gen(edqual2_4C)  // 
mvdecode edqual2_4C,mv(-9 -8/-1)
label define educlbl 1 "degree" 2 "a level/below deg" 3 "o level/cse/foreign/other" 4 "no qual" 
label values  edqual2_4C  educlbl
tab1 edqual2_4C

*ethnicity
tab1 fqethn2
recode fqethn2 (-9/-8=1)
tab1 fqethn2

*tenure
tab1 tenure2
recode tenure2 (1=1) (2=2) (3 4 5 6 = 3)
recode tenure2 (-9/-1=1)
tab1 tenure2

summ age2 age4 age6 age11

replace age2 = 90 if age2==99
replace age4 = age2+4 if age4==99
replace age6 = age2+8 if age6==-7
replace age11 = age2+19 if age11==-7

keep idauniq htfev* wtval* htval* sex* age* SResp* exposure* coal* wood* wealth* smokerstat* nrooms* hooldm* npeople* urban* w2wtnur imdq_w2 edqual2_4C fqethn2 fuel_pov2 tenure2
mvdecode imdq_w2,mv(-55 -1)
count

gen baseline = htfev2
keep if !missing(htfev2) & !missing(htfev4)
unique idauniq  // 4096.


reshape long htfev wtval htval sex age SResp exposure coal wood wealth smokerstat nrooms hooldm npeople urban, i(idauniq) j(time)
replace htfev = round(htfev,.01) if time==6
drop if time==2  // from wave 4 onwards.
tab1 time

replace time = 0 if time==4
replace time = 4 if time==6
replace time = 15 if time==11
tab1 time



gen age_c = age-52
*for MI purposes (coding for logit has be 0/1).
recode urban (2=1) (1=0)
*age as categorical.
recode age (50/59=1 "50-59") (60/69=2 "60-69") (70/79=3 "70-79") (80/max=4 "80+"), gen(agegrp)
tab1 agegrp
*do not impute outcome.
drop if missing(htfev)
unique idauniq

*Number of unique values of idauniq is 6524
*Number of records is 15054


tab1 npeople
recode npeople (3/10=3)
tab1 fuel_pov2

set seed 35834011

mi set mlong
mi register imputed wtval htval SResp exposure wealth smokerstat nrooms hooldm urban imdq_w2    // variables to impute

mi impute chained ///
(regress) htval wtval ///
(logit) urban ///
(mlogit) wealth smokerstat imdq_w2 SResp exposure nrooms hooldm = baseline sex age htfev edqual2_4C npeople, add(10)

mi convert flong, clear

*Main model (adjust for baseline)
mi estimate: mixed htfev c.baseline i.sex c.time i.agegrp c.htval i.exposure i.agegrp##c.htval##i.sex i.agegrp#c.time i.sex#c.time i.exposure#c.time i.smokerstat i.smokerstat#c.time i.urban i.urban#c.time i.wealth ///
i.edqual2_4C i.fqethn2 i.imd i.tenure2 i.npeople i.nrooms i.hooldm i.fuel_pov2 c.wtval || idauniq: time, mle var

di "finished main analysis"


log close










