****************************************************************************************************.
*Any exposure.
*Table S1: Solid fuel use in any wave by individual-, household- and area-level characteristics
****************************************************************************************************.

*Run 01. Prevalence.

use "C:\Users\rmjdshc\OneDrive - University College London\Learning\Papers\Domestic fuel burning\outputs\exposure_w1_w11.dta", clear
unique idauniq 
*19668
sort idauniq
merge 1:1 idauniq using "C:\Users\rmjdshc\OneDrive - University College London\Learning\Papers\Domestic fuel burning\outputs\Predictors_w1_w11.dta"
drop _m
rename (imdq_w1 imdq_w2 imdq_w3 imdq_w4 imdq_w5 imdq_w6 imdq_w7 imdq_w8 imdq_w9 imdq_w10 imdq_w11) ///
(imd1 imd2 imd3 imd4 imd5 imd6 imd7 imd8 imd9 imd10 imd11)

rename (hooldm1 hooldm2 hooldm3 hooldm4 hooldm5 hooldm6 hooldm7 hooldm8 hooldm9 hooldm10 hooldm11) ///
(hoold1 hoold2 hoold3 hoold4 hoold5 hoold6 hoold7 hoold8 hoold9 hoold10 hoold11)

recode ethnic (1=0) (2=1)
recode urban* (1=0) (2=1)
label define urbanlbl 0 "Urban" 1 "Rural" // urban as ref

forvalues i = 1/11 {
	label values urban`i' urbanlbl
}

tab1 tenure*

*merge in diagnosed disease
sort idauniq
merge 1:1 idauniq using "C:\Users\rmjdshc\OneDrive - University College London\Learning\Papers\Domestic fuel burning\outputs\diagnosed_disease_w1_w11.dta"
tab _m
keep if _m==3
tab1 SR_disease

*percentage of core members reporting use at any wave.
egen any_exposure=anymatch(exposure1 exposure2 exposure3 exposure4 exposure5 exposure6 exposure7 exposure8 exposure9 exposure10 exposure11),values(1)
tab1 any_exposure

tab1 sf* of* exposure*

*solid fuel for CH.
egen any_ch=anymatch(sf2 sf3 sf4 sf5 sf6 sf7 sf8 sf9 sf10 sf11),values(1)
tab1 any_ch

*OF as form of heating.
egen any_of=anymatch(of1 of2 of3 of4 of5 of6 of7 of8 of9 of10 of11),values(1)
tab1 any_of

*coal as fuel
egen any_coal=anymatch(coal2 coal3 coal4 coal5 coal6 coal7 coal8 coal9 coal10 coal11),values(1)
tab1 any_coal

*wood as fuel
egen any_wood=anymatch(wood2 wood3 wood4 wood5 wood6 wood7 wood8 wood9 wood10 wood11),values(1)
tab1 any_wood

*******************************
*overlap at wave 2.
*******************************

*show for groups of more than 10.
*overlap.
preserve
keep if sf2==1
count if of2==0 & coal2==0 & wood2==0
count if of2==1|coal2==1|wood2==1
tab1 of2 coal2 wood2
restore
preserve
keep if any_of==1
tab any_coal any_wood
restore
di 479/3433*100  // open fire: 86% with use of coal or wood


egen SFgroup = group(any_ch any_of any_coal any_wood)
tab1 SFgroup

preserve
keep if SFgroup==8
count
list any_ch any_of any_coal any_wood in 1/2 
restore

preserve
keep if SFgroup==6
count
list any_ch any_of any_coal any_wood in 1/2 
restore

preserve
keep if SFgroup==5
count
list any_ch any_of any_coal any_wood in 1/2 
restore

preserve
keep if SFgroup==7
count
list any_ch any_of any_coal any_wood in 1/2 
restore

preserve
keep if SFgroup==16
count
list any_ch any_of any_coal any_wood in 1/2 
restore


*Venn diagram.
/*
clear
input Fuel_CH	Open_Fire	Fuel_coal	Fuel_wood	freq
0 1 1 1 1305
0 1 0 1 1182
0 1 0 0 473
0 1 1 0 229
1 1 1 1 152
end

local toptitle ""
vennbar Fuel_CH	Open_Fire Fuel_coal	Fuel_wood [fw=freq], `toptitle'  ysc(alt) 
di "Finished"
*/


*take characteristic at first wave.
egen agegrp = rowfirst(agegrp1 agegrp2 agegrp3 agegrp4 agegrp5 agegrp6 agegrp7 agegrp8 agegrp9 agegrp10 agegrp11)
egen wealth = rowfirst(wealth1 wealth2 wealth3 wealth4 wealth5 wealth6 wealth7 wealth8 wealth9 wealth10 wealth11)
egen fuel_pov = rowfirst(fuel_pov2 fuel_pov3 fuel_pov4 fuel_pov5 fuel_pov6 fuel_pov7 fuel_pov8 fuel_pov9 fuel_pov10 fuel_pov11)
egen smoke = rowfirst(smokerstat1 smokerstat2 smokerstat3 smokerstat4 smokerstat5 smokerstat6 smokerstat7 smokerstat8 smokerstat9 smokerstat10 smokerstat11)
*(0=0 "never smoked") (1 "ex-smoker") (2 "current smoker")
egen npeople = rowfirst(npeople1 npeople2 npeople3 npeople4 npeople5 npeople6 npeople7 npeople8 npeople9 npeople10 npeople11)
egen nrooms = rowfirst(nrooms1 nrooms2 nrooms3 nrooms4 nrooms5 nrooms6 nrooms7 nrooms8 nrooms9 nrooms10 nrooms11)
egen urban = rowfirst(urban1 urban2 urban3 urban4 urban5 urban6 urban7 urban8 urban9 urban10 urban11)
egen hoold = rowfirst(hoold1 hoold2 hoold3 hoold4 hoold5 hoold6 hoold7 hoold8 hoold9 hoold10 hoold11)
egen tenure = rowfirst(tenure1 tenure2 tenure3 tenure4 tenure5 tenure6 tenure7 tenure8 tenure9 tenure10 tenure11)
mvdecode imd1 imd2 imd3 imd4 imd5 imd6 imd7 imd8 imd9 imd10 imd11,mv(-55 -1)
egen imd = rowfirst(imd1 imd2 imd3 imd4 imd5 imd6 imd7 imd8 imd9 imd10 imd11)
tab1 imd

*characteristics (at any wave versus none).
tab agegrp any_exposure
tab indsex any_exposure
tab wealth any_exposure, m 
tab fuel_pov any_exposure, m 
tab ethnic any_exposure, m 
tab smoke any_exposure, m
preserve
tab npeople any_exposure, m 
recode npeople (4/8=3)
tab npeople any_exposure, m 
restore

tab nrooms any_exposure, m 
tab imd any_exposure, m 
tab urban any_exposure, m 
tab hoold any_exposure, m 
tab tenure any_exposure, m 
tab edqual_4C any_exposure, m 

tab SR_disease any_exposure, m 

recode npeople (4/8=3)

foreach var of varlist any_of any_wood any_coal any_ch {
	tab agegrp `var'
	tab indsex `var'
	tab wealth `var',m
	tab fuel_pov `var',m
	tab ethnic `var',m
	tab smoke `var',m
	tab npeople `var',m
	tab nrooms `var',m
	tab imd `var',m
	tab urban `var',m
	tab hoold `var',m
	tab tenure `var',m
	tab edqual_4C `var',m
	tab SR_disease `var',m
}



***********************
*FINISHED.
***********************

































