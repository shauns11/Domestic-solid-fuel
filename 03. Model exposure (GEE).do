*waves 1-11.

*prevalence.
do "C:\Users\rmjdshc\OneDrive - University College London\Learning\Papers\Domestic fuel burning\code\01. Prevalence.do"
*predictors of use.
do "C:\Users\rmjdshc\OneDrive - University College London\Learning\Papers\Domestic fuel burning\code\02a. IMD_quintiles.do"
do "C:\Users\rmjdshc\OneDrive - University College London\Learning\Papers\Domestic fuel burning\code\02a. urban.do"
do "C:\Users\rmjdshc\OneDrive - University College London\Learning\Papers\Domestic fuel burning\code\02a. wealth.do"
do "C:\Users\rmjdshc\OneDrive - University College London\Learning\Papers\Domestic fuel burning\code\02a. Home_features.do"
do "C:\Users\rmjdshc\OneDrive - University College London\Learning\Papers\Domestic fuel burning\code\02a. Smoking.do"
do "C:\Users\rmjdshc\OneDrive - University College London\Learning\Papers\Domestic fuel burning\code\02a. Fuel_poverty.do"
do "C:\Users\rmjdshc\OneDrive - University College London\Learning\Papers\Domestic fuel burning\code\02a. Diagnosed_lung_disease.do"
*analysis (use at any wave).
do "C:\Users\rmjdshc\OneDrive - University College London\Learning\Papers\Domestic fuel burning\code\02. Characteristics_of_use.do"
di "do files run"


***********************************************
*Predictors of solid fuel use (GEE)
**********************************************.


use "C:\Users\rmjdshc\OneDrive - University College London\Learning\Papers\Domestic fuel burning\outputs\exposure_w1_w11.dta", clear
sort idauniq
merge 1:1 idauniq using "C:\Users\rmjdshc\OneDrive - University College London\Learning\Papers\Domestic fuel burning\outputs\Predictors_w1_w11.dta"
drop _m
rename (imdq_w1 imdq_w2 imdq_w3 imdq_w4 imdq_w5 imdq_w6 imdq_w7 imdq_w8 imdq_w9 imdq_w10 imdq_w11) ///
(imd1 imd2 imd3 imd4 imd5 imd6 imd7 imd8 imd9 imd10 imd11)
rename (hooldm1 hooldm2 hooldm3 hooldm4 hooldm5 hooldm6 hooldm7 hooldm8 hooldm9 hooldm10 hooldm11) ///
(hoold1 hoold2 hoold3 hoold4 hoold5 hoold6 hoold7 hoold8 hoold9 hoold10 hoold11)

recode npeople11 (4/10=3)


*fuel_poverty could not be assessed at wave 1.
*set to the value at wave 2 and impute the rest
gen fuel_pov1 = fuel_pov2 if !missing(fuel_pov2)

recode ethnic (1=0) (2=1)
recode urban* (1=0) (2=1)
label define urbanlbl 0 "Urban" 1 "Rural" // urban as ref

forvalues i = 1/11 {
	label values urban`i' urbanlbl
}

tab1 tenure*
tab1 exposure* 
*percentage of core members reporting use at any wave.
egen any_exposure=anymatch(exposure1 exposure2 exposure3 exposure4 exposure5 exposure6 exposure7 exposure8 exposure9 exposure10 exposure11),values(1)
tab1 any_exposure
drop any_exposure

unique idauniq
tab1 inwave*
tab1 status
tab1 core*

count if (status==1 & inwave1==1)

gen inwavex1 = (status==1 & inwave1==1) & !missing(exposure1)
gen inwavex2 = (status==1 & inwave2==1) & !missing(exposure2)
gen inwavex3 = (status==1|status==3) & inwave3==1 & !missing(exposure3)
gen inwavex4 = !missing(exposure4)
gen inwavex5 = !missing(exposure5)
gen inwavex6 = !missing(exposure6)
gen inwavex7 = !missing(exposure7)
gen inwavex8 = !missing(exposure8)
gen inwavex9 = !missing(exposure9)
gen inwavex10 = !missing(exposure10)
gen inwavex11 = !missing(exposure11)
tab1 inwavex*


*Time-varying: age; tenure; urban; imd; wealth; nrooms; hoold; npeople; smokerstat fuel_pov.
*use a constant age variable for imputation.
egen age=rowfirst(agegrp1 agegrp2 agegrp3 agegrp4 agegrp5 agegrp6 agegrp7 agegrp8 agegrp9 agegrp10 agegrp11)
summ agegrp* tenure* urban* imd* wealth* nrooms* hoold* npeople* smokerstat* fuel_pov* 

reshape long exposure inwavex agegrp tenure urban imd wealth nrooms hoold npeople smokerstat fuel_pov core,i(idauniq) j(wave)
unique idauniq

*count the number of records per id.
*sort idauniq
*by idauniq: egen var1 = total(inwavex)
*list idauniq if var1==0

keep if inwavex==1
keep if !missing(exposure)
unique idauniq
tab1 wave
tab exposure wave
*which variables require imputation?

mvdecode imd,mv(-1 -55)
tab wealth wave, m         // all waves
tab imd wave, m            // wave 2 and onwards.
tab agegrp wave, m         // none missing
tab urban wave, m          // wave 4 and onwards.
tab nrooms wave, m         // all waves
tab hoold wave, m          // all waves
tab smokerstat wave, m     // all waves
tab fuel_pov wave, m       // wave 1
tab npeople wave, m        // none missing



*dataset in long form.
keep idauniq wave exposure indsex agegrp status wealth ethnic edqual_4C tenure nrooms hoold smokerstat fuel_pov imd urban age npeople
unique idauniq

*N should be 92,364
tab1 exposure indsex agegrp wealth ethnic edqual_4C tenure nrooms hoold smokerstat fuel_pov imd urban age npeople, m


*mi set mlong
mi set flong
mi misstable summarize indsex agegrp wealth ethnic edqual_4C tenure nrooms hoold smokerstat fuel_pov imd urban npeople

*time-varying
mi reshape wide exposure agegrp wealth tenure nrooms hoold smokerstat fuel_pov imd urban npeople, i(idauniq) j(wave)

mi register imputed wealth1 wealth2 wealth3 wealth4 wealth5 wealth6 wealth7 wealth8 wealth9 wealth10 wealth11 ///
ethnic imd2 imd3 imd4 imd5 imd6 imd7 imd8 imd9 imd10 imd11 urban4 urban5 urban6 urban7 urban8 urban9 urban10 urban11 ///
nrooms1 nrooms2 nrooms3 nrooms4 nrooms5 nrooms6 nrooms7 nrooms8 nrooms9 nrooms10 nrooms11 ///
hoold1 hoold2 hoold3 hoold4 hoold5 hoold6 hoold7 hoold8 hoold9 hoold10 hoold11 ///
smokerstat1 smokerstat2 smokerstat3 smokerstat4 smokerstat5 smokerstat6  smokerstat7 smokerstat8 smokerstat9 smokerstat10 smokerstat11  ///
tenure1 tenure2 tenure3 tenure4 tenure5 tenure6 tenure7 tenure8 tenure9 tenure10 tenure11 fuel_pov1 edqual_4C


mi impute chained (mlogit) wealth1 ///
(mlogit, include(wealth1)) wealth2  ///
(mlogit, include(wealth1 wealth2)) wealth3  ///
(mlogit, include(wealth1 wealth2 wealth3)) wealth4  ///
(mlogit, include(wealth1 wealth2 wealth3 wealth4)) wealth5  ///
(mlogit, include(wealth1 wealth2 wealth3 wealth4 wealth5)) wealth6  ///
(mlogit, include(wealth1 wealth2 wealth3 wealth4 wealth5 wealth6)) wealth7  ///
(mlogit, include(wealth1 wealth2 wealth3 wealth4 wealth5 wealth6 wealth7)) wealth8  ///
(mlogit, include(wealth1 wealth2 wealth3 wealth4 wealth5 wealth6 wealth7 wealth8)) wealth9  ///
(mlogit, include(wealth1 wealth2 wealth3 wealth4 wealth5 wealth6 wealth7 wealth8 wealth9)) wealth10  ///
(mlogit, include(wealth1 wealth2 wealth3 wealth4 wealth5 wealth6 wealth7 wealth8 wealth9 wealth10)) wealth11 ///
(mlogit, include(wealth1)) tenure1 ///
(mlogit, include(wealth2 tenure1)) tenure2  ///
(mlogit, include(wealth3 tenure1 tenure2)) tenure3  ///
(mlogit, include(wealth4 tenure1 tenure2 tenure3)) tenure4  ///
(mlogit, include(wealth5 tenure1 tenure2 tenure3 tenure4)) tenure5  ///
(mlogit, include(wealth6 tenure1 tenure2 tenure3 tenure4 tenure5)) tenure6  ///
(mlogit, include(wealth7 tenure1 tenure2 tenure3 tenure4 tenure5 tenure6)) tenure7  ///
(mlogit, include(wealth8 tenure1 tenure2 tenure3 tenure4 tenure5 tenure6 tenure7)) tenure8  ///
(mlogit, include(wealth9 tenure1 tenure2 tenure3 tenure4 tenure5 tenure6 tenure7 tenure8)) tenure9  ///
(mlogit, include(wealth10 tenure1 tenure2 tenure3 tenure4 tenure5 tenure6 tenure7 tenure8 tenure9)) tenure10  ///
(mlogit, include(wealth11 tenure1 tenure2 tenure3 tenure4 tenure5 tenure6 tenure7 tenure8 tenure9 tenure10)) tenure11  ///
(mlogit, include(wealth1 tenure1)) nrooms1 ///
(mlogit, include(wealth2 tenure2 nrooms1)) nrooms2  ///
(mlogit, include(wealth3 tenure3 nrooms1 nrooms2)) nrooms3  ///
(mlogit, include(wealth4 tenure4 nrooms1 nrooms2 nrooms3)) nrooms4  ///
(mlogit, include(wealth5 tenure5 nrooms1 nrooms2 nrooms3 nrooms4)) nrooms5  ///
(mlogit, include(wealth6 tenure6 nrooms1 nrooms2 nrooms3 nrooms4 nrooms5)) nrooms6  ///
(mlogit, include(wealth7 tenure7 nrooms1 nrooms2 nrooms3 nrooms4 nrooms5 nrooms6)) nrooms7  ///
(mlogit, include(wealth8 tenure8 nrooms1 nrooms2 nrooms3 nrooms4 nrooms5 nrooms6 nrooms7)) nrooms8  ///
(mlogit, include(wealth9 tenure9 nrooms1 nrooms2 nrooms3 nrooms4 nrooms5 nrooms6 nrooms7 nrooms8)) nrooms9  ///
(mlogit, include(wealth10 tenure10 nrooms1 nrooms2 nrooms3 nrooms4 nrooms5 nrooms6 nrooms7 nrooms8 nrooms9)) nrooms10  ///
(mlogit, include(wealth11 tenure11 nrooms1 nrooms2 nrooms3 nrooms4 nrooms5 nrooms6 nrooms7 nrooms8 nrooms9 nrooms10)) nrooms11 ///
(mlogit, include(wealth1 tenure1)) hoold1 ///
(mlogit, include(wealth2 tenure2 hoold1)) hoold2  ///
(mlogit, include(wealth3 tenure3 hoold1 hoold2)) hoold3  ///
(mlogit, include(wealth4 tenure4 hoold1 hoold2 hoold3)) hoold4  ///
(mlogit, include(wealth5 tenure5 hoold1 hoold2 hoold3 hoold4)) hoold5  ///
(mlogit, include(wealth6 tenure6 hoold1 hoold2 hoold3 hoold4 hoold5)) hoold6  ///
(mlogit, include(wealth7 tenure7 hoold1 hoold2 hoold3 hoold4 hoold5 hoold6)) hoold7  ///
(mlogit, include(wealth8 tenure8 hoold1 hoold2 hoold3 hoold4 hoold5 hoold6 hoold7)) hoold8  ///
(mlogit, include(wealth9 tenure9 hoold1 hoold2 hoold3 hoold4 hoold5 hoold6 hoold7 hoold8)) hoold9  ///
(mlogit, include(wealth10 tenure10 hoold1 hoold2 hoold3 hoold4 hoold5 hoold6 hoold7 hoold8 hoold9)) hoold10  ///
(mlogit, include(wealth11 tenure11 hoold1 hoold2 hoold3 hoold4 hoold5 hoold6 hoold7 hoold8 hoold9 hoold10)) hoold11 ///
(mlogit, include(wealth1 wealth2 wealth3 wealth4 wealth5 wealth6 wealth7 wealth8 wealth9 wealth10 wealth11)) smokerstat1 smokerstat2 smokerstat3 smokerstat4 smokerstat5 smokerstat6 smokerstat7 smokerstat8 smokerstat9 smokerstat10 smokerstat11  ///
(mlogit, include(wealth1 wealth2 wealth3 wealth4 wealth5 wealth6 wealth7 wealth8 wealth9 wealth10 wealth11))  urban4 urban5 urban6 urban7 urban8 urban9 urban10 urban11  ///
(mlogit, include(wealth1 wealth2 wealth3 wealth4 wealth5 wealth6 wealth7 wealth8 wealth9 wealth10 wealth11)) imd2 imd3 imd4 imd5 imd6 imd7 imd8 imd9 imd10 imd11 ///
(logit, include(wealth1 wealth2 wealth3 wealth4 wealth5 wealth6 wealth7 wealth8 wealth9 wealth10 wealth11)) fuel_pov1 ///
(mlogit) edqual_4C ///
(logit) ethnic  = indsex age, ///
force add(2) rseed(4216) orderasis augment noimputed

*only put time-varying after reshape
mi reshape long exposure agegrp wealth tenure nrooms hoold smokerstat fuel_pov imd urban npeople, i(idauniq) j(wave)

mi xtset idauniq wave
count

*multivariate

mi estimate, eform: xtgee exposure ib4.agegrp i.indsex i.ethnic ib2.smokerstat ib1.wealth i.fuel_pov ib4.edqual_4C ///
i.nrooms ib5.hoold i.tenure ib5.imd i.urban i.npeople, family(binomial) link(logit) corr(exch) vce(robust) coeflegend
mi test 1.agegrp 2.agegrp 3.agegrp
mi test 1.edqual_4C 2.edqual_4C 3.edqual_4C
mi test 2.wealth 3.wealth 
mi test 2.tenure 3.tenure 
mi test 2.nrooms 3.nrooms
mi test 1.hoold 2.hoold 3.hoold 4.hoold
mi test 0.smokerstat 1.smokerstat
mi test 1.imd 2.imd 3.imd 4.imd
mi test 2.npeople 3.npeople 

di "main effects GEE model finished"
*log close



 















