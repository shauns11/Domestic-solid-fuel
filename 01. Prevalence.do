*===========================.
*Domestic solid fuel use.
*Prevalence of solid fuel use.
*===========================.


clear all
set maxvar 15000

****************************************
*Wave 1 (wood/coal not asked this wave).
****************************************

cd "C:\Users\rmjdshc\OneDrive - University College London\ELSA\UKDS\EUL\5050 - ELSA (latest download)\5050\UKDA-5050-stata\stata\stata13_se\"
 

use "wave_1_core_data_v3.dta", clear
keep idauniq idahhw1 finstat hocenh hoohea1 hoohea2 hoohea3 hoohem1 hoohem2 hoohem3 hopid w1wgt gor
*central heating (yes/no)
mvdecode hocenh, mv(-9/-1)
tab1 hocenh
*other forms of heating used (merged responses)
tab1 hoohem1 hoohem2 hoohem3
*open fire (including log, wood)
count if (hoohem1==51)|(hoohem2==51)|(hoohem3==51) // 1101 
*Exposure at wave 1 = open Fire only.
gen of1=.
replace of1=1 if (hoohem1==51)|(hoohem2==51)|(hoohem3==51) 
tab1 of1  // 1101
*Any.
gen exposure1=.
replace exposure1=1 if (hoohem1==51)|(hoohem2==51)|(hoohem3==51) 
tab1 exposure
gen inwave1=1
rename hocenh hocenh1
rename hopid hopid1
rename gor gor1
sort idauniq
keep idauniq idahhw1 hocenh1 of1 exposure1 inwave1 finstat w1wgt hopid1 gor1
save "N:\Temp\Temp1.dta", replace

*********************************
*Wave 2
*********************************

use "wave_2_core_data_v4.dta", clear
renvars, lower
keep idauniq idahhw2 hocenh hocenp hoohea1-hoohea3 hoohem1-hoohem3 hofuel1 hofuel2 hofuel3 hofuel4 hofuel5 hopid finstat w2wgt gor
tab1 hocenh hocenp
tab1 hofuel1
count if (hocenp==3)  // solid fuel (143)
count if (hofuel1==3)|(hofuel2==3)|(hofuel3==3)|(hofuel4==3)|(hofuel5==3)  // coal (678)
count if (hofuel1==6)|(hofuel2==6)|(hofuel3==6)|(hofuel4==6)|(hofuel5==6)  // wood (724)

egen sf2 = anymatch(hocenp), values(3)
tab1 sf2  // 143
egen coal2 = anymatch(hofuel1 hofuel2 hofuel3 hofuel4 hofuel5), values(3)
tab1 coal2  // 678
egen wood2 = anymatch(hofuel1 hofuel2 hofuel3 hofuel4 hofuel5), values(6)
tab1 wood2  // 724

egen fuelgas2 = anymatch(hofuel1 hofuel2 hofuel3 hofuel4 hofuel5), values(1)
egen fuelel2 = anymatch(hofuel1 hofuel2 hofuel3 hofuel4 hofuel5), values(2)
egen fuelpara2 = anymatch(hofuel1 hofuel2 hofuel3 hofuel4 hofuel5), values(4)
egen fueloil2 = anymatch(hofuel1 hofuel2 hofuel3 hofuel4 hofuel5), values(5)

*open fire.
gen of2=.
replace of2=1 if (hoohea1==4)|(hoohea2==4)|(hoohea3==4) 
tab1 of2  // 883

*coal/wood
gen woodcoal2=.
replace woodcoal2=1 if (wood2==1)|(coal2==1) 
tab1 woodcoal2  // 1006
tab coal2 wood2, m  // roughly 50% use both

*Any.
gen exposure2=.
replace exposure2=1 if (sf2==1)|(coal2==1)|(wood2==1)|(of2==1)
tab1 exposure2  // 1126

gen inwave2=1
rename hocenh hocenh2
rename finstat finstat2
rename hopid hopid2
rename gor gor2
sort idauniq
keep idauniq idahhw2 hocenh2 exposure2 sf2 coal2 wood2 of2 woodcoal2 inwave2 finstat2 fuelgas2 fuelpara2 fuelel2 fueloil2 hopid2 w2wgt gor2
save "N:\Temp\Temp2.dta", replace

************
*Wave 3.
************

use "C:\Users\rmjdshc\OneDrive - University College London\ELSA\UKDS\EUL\5050 - ELSA (latest download)\5050\UKDA-5050-stata\stata\stata13_se\wave_3_elsa_data_v4.dta", clear
renvars, lower
keep idauniq idahhw3 hocenh hocenp hoheamof hofuemwo hofuemco hofuelwo hofuelco hoheaof hopid finstat ///
hofuelga hofuelpa hofuelel hofueloi w3xwgt hoheam* gor
count if (hocenp==3)  // solid fuel (146)
tab1 hoheamof         // open fire (1102)
tab1 hofuemwo         // wood (788)
tab1 hofuemco         // coal / smokeless (698)

*not merged
tab1 hofuelwo hofuelco hoheaof

**other options (mains gas); electricity; paraffin/bottled gas; oil; other; 
tab1 hofuelga hofuelpa hofuelel hofueloi

egen sf3 = anymatch(hocenp), values(3)
tab1 sf3  // 146
egen coal3 = anymatch(hofuemco), values(1)
tab1 coal3  // 698
egen wood3 = anymatch(hofuemwo), values(1)
tab1 wood3  // 788
egen of3 = anymatch(hoheamof), values(1)
tab1 of3  // 1102

*coal/wood
gen woodcoal3=.
replace woodcoal3=1 if (wood3==1)|(coal3==1) 

egen fuelgas3 = anymatch(hofuelga), values(1)
tab1 fuelgas3  
egen fuelpara3 = anymatch(hofuelpa), values(1)
tab1 fuelpara3  
egen fuelel3 = anymatch(hofuelel), values(1)
tab1 fuelel3  
egen fueloil3 = anymatch(hofueloi), values(1)
tab1 fueloil3  

*Any.
gen exposure3=.
replace exposure3=1 if (sf3==1)|(coal3==1)|(wood3==1)|(of3==1)
tab1 exposure3  // 1262

rename hocenh hocenh3

gen inwave3=1
sort idauniq
rename finstat finstat3
rename hopid hopid3
rename gor gor3
keep idauniq idahhw3 exposure3 sf3 coal3 wood3 woodcoal3 inwave3 finstat3 hocenh3 of3 fuelgas3 fuelpara3 fuelel3 fueloil3 w3xwgt hopid3 gor3
save "N:\Temp\Temp3.dta", replace

*********
*Wave 4.
*********

use "wave_4_elsa_data_v3.dta", clear
renvars, lower
keep idauniq idahhw4 hocenh hocenp hoheamof hofuelm3 hofuelm6 hoheaof hofuelco hofuelwo hopid finstat4 hofuelga hofuelpa hofuelel hofueloi w4xwgt gor
count if (hocenp==3)  // solid fuel (105)
tab1 hoheamof         // open fire (1352)
tab1 hofuelm3        // coal (756)
tab1 hofuelm6       // wood (1006)

*not merged
tab1 hoheaof hofuelco hofuelwo

egen sf4 = anymatch(hocenp), values(3)
tab1 sf4  // 105
egen coal4 = anymatch(hofuelm3), values(1)
tab1 coal4  // 756
egen wood4 = anymatch(hofuelm6), values(1)
tab1 wood4  // 1006
egen of4 = anymatch(hoheamof), values(1)
tab1 of4  // 1352

*coal/wood
gen woodcoal4=.
replace woodcoal4=1 if (wood4==1)|(coal4==1) 

egen fuelgas4 = anymatch(hofuelga), values(1)
tab1 fuelgas4  
egen fuelpara4 = anymatch(hofuelpa), values(1)
tab1 fuelpara4  
egen fuelel4 = anymatch(hofuelel), values(1)
tab1 fuelel4  
egen fueloil4 = anymatch(hofueloi), values(1)
tab1 fueloil4  

*Any.
gen exposure4=.
replace exposure4=1 if (sf4==1)|(coal4==1)|(wood4==1)|(of4==1)
tab1 exposure4  // 1501
gen inwave4=1
sort idauniq
rename hocenh hocenh4 
rename hopid hopid4
rename gor gor4

keep idauniq idahhw4 exposure4 of4 sf4 coal4 wood4 woodcoal4 hocenh4  inwave4 finstat4 fuelgas4 fuelpara4 fuelel4 fueloil4 w4xwgt hopid4 gor4
save "N:\Temp\Temp4.dta", replace

*Wave 5.
use "wave_5_elsa_data_v4.dta", clear
renvars, lower
keep idauniq idahhw5 hocenh hocenp hoheamof hofuemwo hofuemco hoheaof hofuelco hofuelwo hopid finstatw5 hofuelga hofuelpa hofuelel hofueloi w5xwgt gor
tab1 hopid
count if finstatw5=="C1CM"|finstatw5=="C3CM"|finstatw5=="C4CM"

*drop if hopid<1
count if (hocenp==3)  // solid fuel (118)
tab1 hoheamof         // open fire (1314)
tab1 hofuemwo    // wood (1032)
tab1 hofuemco    // coal (702); 694 in IFS (use that)

*not merged
tab1 hoheaof hofuelco hofuelwo

egen sf5 = anymatch(hocenp), values(3)
tab1 sf5  // 118
egen coal5 = anymatch(hofuelco), values(1)
tab1 coal5  // 694
egen wood5 = anymatch(hofuelwo), values(1)
tab1 wood5  // 1032
egen of5 = anymatch(hoheamof), values(1)
tab1 of5  // 1314

*coal/wood
gen woodcoal5=.
replace woodcoal5=1 if (wood5==1)|(coal5==1) 

egen fuelgas5 = anymatch(hofuelga), values(1)
tab1 fuelgas5  
egen fuelpara5 = anymatch(hofuelpa), values(1)
tab1 fuelpara5  
egen fuelel5 = anymatch(hofuelel), values(1)
tab1 fuelel5  
egen fueloil5 = anymatch(hofueloi), values(1)
tab1 fueloil5  

*Any.
gen exposure5=.
replace exposure5=1 if (sf5==1)|(coal5==1)|(wood5==1)|(of5==1)
tab1 exposure5  // 1466

gen inwave5=1
rename hocenh hocenh5
rename hopid hopid5
rename gor gor5

sort idauniq
rename finstatw5 finstat5
keep idauniq idahhw5 exposure5 of5 sf5 coal5 wood5 woodcoal5 inwave5 hocenh5 fuelgas5 fuelpara5 fuelel5 fueloil5 w5xwgt finstat5 hopid5 gor5
save "N:\Temp\Temp5.dta", replace


*Wave 6.
use "wave_6_elsa_data_v2.dta", clear
renvars, lower
keep idauniq idahhw6 hocenh hocenp hoheamof hofuemwo hofuemco hoheaof hofuelco hofuelwo hopid finstatw6 hofuelga hofuelpa hofuelel hofueloi w6xwgt gor
count if (hocenp==3)  // solid fuel (91)
tab1 hoheamof         // open fire (1424)
tab1 hofuemwo    // wood (1211)
tab1 hofuemco    // coal (742); 739 in IFS

*not merged
tab1 hoheaof hofuelco hofuelwo

egen sf6 = anymatch(hocenp), values(3)
tab1 sf6  // 91
egen coal6 = anymatch(hofuelco), values(1)
tab1 coal6  // 739
egen wood6 = anymatch(hofuelwo), values(1)
tab1 wood6  // 1211
egen of6 = anymatch(hoheamof), values(1)
tab1 of6  // 1424

*coal/wood
gen woodcoal6=.
replace woodcoal6=1 if (wood6==1)|(coal6==1) 

egen fuelgas6 = anymatch(hofuelga), values(1)
tab1 fuelgas6  
egen fuelpara6 = anymatch(hofuelpa), values(1)
tab1 fuelpara6  
egen fuelel6 = anymatch(hofuelel), values(1)
tab1 fuelel6  
egen fueloil6 = anymatch(hofueloi), values(1)
tab1 fueloil6  

*Any.
gen exposure6=.
replace exposure6=1 if (sf6==1)|(coal6==1)|(wood6==1)|(of6==1)
tab1 exposure6  // 1613

gen inwave6=1
rename finstatw6 finstat6
rename hocenh hocenh6
rename hopid hopid6
rename gor gor6
sort idauniq
keep idauniq idahhw6 exposure6 sf6 of6 coal6 wood6 woodcoal6 inwave6 finstat6 hocenh6 fuelgas6 fuelpara6 fuelel6 fueloil6 hopid6 w6xwgt gor6
save "N:\Temp\Temp6.dta", replace


*Wave 7.
use "wave_7_elsa_data.dta", clear
renvars, lower
keep idauniq idahhw7 hocenh hocenp hoheamof hofuemwo hofuemco hoheaof hofuelco hofuelwo hopid finstatw7 hofuelga hofuelpa hofuelel hofueloi w7xwgt gor
count if (hocenp==3)  // solid fuel (84)
tab1 hoheamof         // open fire (1487)
tab1 hofuemwo    // wood (1213)
tab1 hofuemco    // coal (686); 683 in IFS

*not merged
tab1 hoheaof hofuelco hofuelwo

egen sf7 = anymatch(hocenp), values(3)
tab1 sf7  // 84
egen coal7 = anymatch(hofuelco), values(1)
tab1 coal7  // 683
egen wood7 = anymatch(hofuelwo), values(1)
tab1 wood7  // 1213
egen of7 = anymatch(hoheamof), values(1)
tab1 of7  // 1487

*coal/wood
gen woodcoal7=.
replace woodcoal7=1 if (wood7==1)|(coal7==1) 


egen fuelgas7 = anymatch(hofuelga), values(1)
tab1 fuelgas7  
egen fuelpara7 = anymatch(hofuelpa), values(1)
tab1 fuelpara7  
egen fuelel7 = anymatch(hofuelel), values(1)
tab1 fuelel7  
egen fueloil7 = anymatch(hofueloi), values(1)
tab1 fueloil7  

*Any.
gen exposure7=.
replace exposure7=1 if (sf7==1)|(coal7==1)|(wood7==1)|(of7==1)
tab1 exposure7  // 1605

gen inwave7=1
rename finstatw7 finstat7
sort idauniq
rename hocenh hocenh7
rename hopid hopid7
rename gor gor7

keep idauniq idahhw7 hocenh7 exposure7 of7 sf7 coal7 wood7 woodcoal7 inwave7 finstat7 fuelgas7 fuelpara7 fuelel7 fueloil7 hopid7 w7xwgt gor7
save "N:\Temp\Temp7.dta", replace

*Wave 8.
use "wave_8_elsa_data_eul_v2.dta", clear
renvars, lower
keep idauniq idahhw8 hocenh hocenp hoheamof hofuemwo hofuemco hoheaof hofuelco hofuelwo hopid finstat hofuelga hofuelpa hofuelel hofueloi w8xwgt gor
tab1 finstat
count if (hocenp==3)  // solid fuel (76)
tab1 hoheamof         // open fire (1318)
tab1 hofuemwo    // wood (1027)
tab1 hofuemco    // coal (517)

*not merged
tab1 hoheaof hofuelco hofuelwo

egen sf8 = anymatch(hocenp), values(3)
tab1 sf8  // 76
egen coal8 = anymatch(hofuelco), values(1)
tab1 coal8  // 517
egen wood8 = anymatch(hofuelwo), values(1)
tab1 wood8  // 1027
egen of8 = anymatch(hoheamof), values(1)
tab1 of8  // 1318

*coal/wood
gen woodcoal8=.
replace woodcoal8=1 if (wood8==1)|(coal8==1) 

egen fuelgas8 = anymatch(hofuelga), values(1)
tab1 fuelgas8  
egen fuelpara8 = anymatch(hofuelpa), values(1)
tab1 fuelpara8  
egen fuelel8 = anymatch(hofuelel), values(1)
tab1 fuelel8  
egen fueloil8 = anymatch(hofueloi), values(1)
tab1 fueloil8  

*Any.
gen exposure8=.
replace exposure8=1 if (sf8==1)|(coal8==1)|(wood8==1)|(of8==1)
tab1 exposure8  // 1402

gen inwave8=1
sort idauniq
rename finstat finstat8
rename hocenh hocenh8
rename hopid hopid8
rename gor gor8

keep idauniq idahhw8 exposure8 of8 sf8 coal8 wood8 woodcoal8 inwave8 finstat8 hocenh8 fuelgas8 fuelpara8 fuelel8 fueloil8 hopid8 w8xwgt gor8
save "N:\Temp\Temp8.dta", replace

**********
*Wave 9.
**********

use "wave_9_elsa_data_eul_v2.dta", clear
renvars, lower
keep idauniq idahhw9 hocenh hocenp hoheamof hofuemwo hofuemco ///
hoheaof hofuelco hofuelwo ///
hofww hofwwr hofws hofwsr ///
hofcw hofcwr hofcs hofcsr hopid finstat hofuelga hofuelpa hofuelel hofueloi w9xwgt gor
count if (hocenp==3)  // solid fuel (51)
tab1 hoheamof         // open fire (1429)
tab1 hofuemwo    // wood (1161); 1159 IFS
tab1 hofuemco    // coal (511); 507 IFS

*not merged
tab1 hoheaof hofuelco hofuelwo

*expenditure: wood; coal; other fuel.

*Wood (1159)
tab1 hofuelwo
count if (hofww >=0)|(hofwwr>0)
count if (hofws >=0)|(hofwsr>0)

*Coal (507)
tab1 hofuelco
count if (hofcw >=0)|(hofcwr>0)
count if (hofcs >=0)|(hofcsr>0)

*Open fire (1427)
tab1 hoheaof

egen sf9 = anymatch(hocenp), values(3)
tab1 sf9  // 51
egen coal9 = anymatch(hofuelco), values(1)
tab1 coal9  // 507
egen wood9 = anymatch(hofuelwo), values(1)
tab1 wood9  // 1159
egen of9 = anymatch(hoheamof), values(1)
tab1 of9  // 1429

*coal/wood
gen woodcoal9=.
replace woodcoal9=1 if (wood9==1)|(coal9==1) 


egen fuelgas9 = anymatch(hofuelga), values(1)
tab1 fuelgas9  
egen fuelpara9 = anymatch(hofuelpa), values(1)
tab1 fuelpara9  
egen fuelel9 = anymatch(hofuelel), values(1)
tab1 fuelel9  
egen fueloil9 = anymatch(hofueloi), values(1)
tab1 fueloil9 

*Any.
gen exposure9=.
replace exposure9=1 if (sf9==1)|(coal9==1)|(wood9==1)|(of9==1)
tab1 exposure9  // 1483

gen inwave9=1
sort idauniq
rename finstat finstat9
rename hopid hopid9
rename hocenh hocenh9
rename gor gor9
keep idauniq idahhw9 exposure9 of9 sf9 coal9 wood9 woodcoal9 inwave9 finstat9 hocenh9 hocenh9 fuelgas9 fuelpara9 fuelel9 fueloil9 hopid9 w9xwgt gor9
save "N:\Temp\Temp9.dta", replace


*Wave 10.
use "wave_10_elsa_data_eul_v4.dta", clear
renvars, lower
keep idauniq idahhw10 hocenh hocenp hoheamof hofuemwo hofuemco hopid hofuelco hofuelwo corepartner hofuelga hofuelpa hofuelel hofueloi w10xwgt cohort gor
count if (hocenp==3)  // solid fuel (27)
tab1 hoheamof         // open fire (1404)
tab1 hofuemwo    // wood (1217); 1216 IFS
tab1 hofuemco    // coal (410)

egen sf10 = anymatch(hocenp), values(3)
tab1 sf10 // 27
egen coal10 = anymatch(hofuelco), values(1)
tab1 coal10  // 410
egen wood10 = anymatch(hofuelwo), values(1)
tab1 wood10  // 1216
egen of10 = anymatch(hoheamof), values(1)
tab1 of10  // 1404

*coal/wood
gen woodcoal10=.
replace woodcoal10=1 if (wood10==1)|(coal10==1) 


egen fuelgas10 = anymatch(hofuelga), values(1)
tab1 fuelgas10  
egen fuelpara10 = anymatch(hofuelpa), values(1)
tab1 fuelpara10  
egen fuelel10 = anymatch(hofuelel), values(1)
tab1 fuelel10  
egen fueloil10 = anymatch(hofueloi), values(1)
tab1 fueloil10 

*Any.
gen exposure10=.
replace exposure10=1 if (sf10==1)|(coal10==1)|(wood10==1)|(of10==1)
tab1 exposure10  // 1498

gen inwave10=1
rename hocenh hocenh10
rename corepartner corepartner10
rename hopid hopid10
rename cohort cohort10
rename gor gor10
sort idauniq
keep idauniq idahhw10 exposure10 of10 sf10 coal10 wood10 woodcoal10 inwave10 corepartner hocenh10 fuelgas10 fuelpara10 fuelel10 fueloil10 hopid10 w10xwgt inwave10 cohort10 gor10
save "N:\Temp\Temp10.dta", replace

*Wave 11.

use "S:\FPHS_EPH_ELSA_Shared\W11\Final_archive_files and collaborator file\Wave 11 UKDS\EUL\wave_11_elsa_data_eul.dta", clear
renvars, lower
keep idauniq idahhw11 hocenh hocenp hoheamof hofuemwo hofuemco hopid hofuelco hofuelwo corepartner hofuelga hofuelpa hofuelel hofueloi cohort w11xwgt gor
tab corepartner hoheamof
count if (hocenp==3)  // solid fuel 
tab1 hoheamof         // open fire 
tab1 hofuemwo    // wood (); 
tab1 hofuemco    // coal ()
tab1 hofuelco    // coal ()

egen sf11 = anymatch(hocenp), values(3)
tab1 sf11 
egen coal11 = anymatch(hofuemco), values(1)
tab1 coal11  
egen wood11 = anymatch(hofuelwo), values(1)
tab1 wood11  
egen of11 = anymatch(hoheamof), values(1)
tab1 of11  

*coal/wood
gen woodcoal11=.
replace woodcoal11=1 if (wood11==1)|(coal11==1) 

egen fuelgas11 = anymatch(hofuelga), values(1)
tab1 fuelgas11  
egen fuelpara11 = anymatch(hofuelpa), values(1)
tab1 fuelpara11  
egen fuelel11 = anymatch(hofuelel), values(1)
tab1 fuelel11  
egen fueloil11 = anymatch(hofueloi), values(1)
tab1 fueloil11 

*Any.
gen exposure11=.
replace exposure11=1 if (sf11==1)|(coal11==1)|(wood11==1)|(of11==1)
tab1 exposure11  // 1547

gen inwave11=1
rename hocenh hocenh11
rename hopid hopid11
tab1 inwave11
rename gor gor11

sort idauniq
keep idauniq idahhw11 exposure11 of11 sf11 coal11 wood11 woodcoal11 inwave11 corepartner hocenh11 fuelgas11 fuelpara11 fuelel11 fueloil11 hopid11 cohort inwave11 w11xwgt gor11
rename corepartner corepartner11
rename cohort cohort11
save "N:\Temp\Temp11.dta", replace


*************************.
*Put the datasets together
**************************.

use "N:\Temp\Temp1.dta", clear
merge 1:1 idauniq using "N:\Temp\Temp2.dta", nogen
merge 1:1 idauniq using "N:\Temp\Temp3.dta", nogen
merge 1:1 idauniq using "N:\Temp\Temp4.dta", nogen
merge 1:1 idauniq using "N:\Temp\Temp5.dta", nogen
merge 1:1 idauniq using "N:\Temp\Temp6.dta", nogen
merge 1:1 idauniq using "N:\Temp\Temp7.dta", nogen
merge 1:1 idauniq using "N:\Temp\Temp8.dta", nogen
merge 1:1 idauniq using "N:\Temp\Temp9.dta", nogen
merge 1:1 idauniq using "N:\Temp\Temp10.dta", nogen
merge 1:1 idauniq using "N:\Temp\Temp11.dta", nogen
count   // 23,259

*Restrict to core members
count if (finstat=="C1CM")|finstat3=="C3CM"|finstat4=="C4CM"|finstat6==25|finstat7==33|finstat9==48|(corepartner10==1 & cohort10==10) // w1-w10 (18,461)
count if (finstat=="C1CM")|finstat3=="C3CM"|finstat4=="C4CM"|finstat6==25|finstat7==33|finstat9==48|(corepartner10==1 & cohort10==10) ///
|(corepartner11==1 & cohort11==10)|(corepartner11==1 & cohort11==11)
count if (corepartner10==1 & cohort10==10) | (corepartner11==1 & cohort11==10)
count if (corepartner11==1 & cohort11==11)
*w1-w11 (19,668)
gen core = (finstat=="C1CM")|finstat3=="C3CM"|finstat4=="C4CM"|finstat6==25|finstat7==33|finstat9==48|(corepartner10==1 & cohort10==10)|((corepartner11==1 & cohort11==10))|(corepartner11==1 & cohort11==11)
tab1 core
keep if core==1
count

sort idauniq
merge 1:1 idauniq using "C:\Users\rmjdshc\OneDrive - University College London\ELSA\Track Core Members\waves1_11.dta"
tab _m
tab1 status, m
drop if missing(status)

*********************
*harmonise region
*********************

label define regionlbl ///
1 "North East" 2 "North West" 3 "Yorks & Humber" 4 "East Midlands" 5 "West Midlands" 6 "East of England" 7 "London" 8 "South East" 9 "South West"

forvalues i = 1/11 {
	gen region`i'=-2
}
forvalues i = 1/ 5{
replace region`i'=1 if gor`i'=="A"
replace region`i'=2 if gor`i'=="B"
replace region`i'=3 if gor`i'=="D"
replace region`i'=4 if gor`i'=="E"
replace region`i'=5 if gor`i'=="F"
replace region`i'=6 if gor`i'=="G"
replace region`i'=7 if gor`i'=="H"
replace region`i'=8 if gor`i'=="J"
replace region`i'=9 if gor`i'=="K"
	}
	
	
forvalues i = 6/11 {
	replace region`i'=1 if gor`i'=="E12000001"
	replace region`i'=2 if gor`i'=="E12000002"
	replace region`i'=3 if gor`i'=="E12000003"
	replace region`i'=4 if gor`i'=="E12000004"
	replace region`i'=5 if gor`i'=="E12000005"
	replace region`i'=6 if gor`i'=="E12000006"
	replace region`i'=7 if gor`i'=="E12000007"
	replace region`i'=8 if gor`i'=="E12000008"
	replace region`i'=9 if gor`i'=="E12000009"
}
			
forvalues i = 1/11 {
	label values region`i' regionlbl
}
			
tab gor1 region1
tab gor2 region2
tab gor3 region3
tab gor4 region4
tab gor5 region5
tab gor6 region6
tab gor7 region7
tab gor8 region8
tab gor9 region9
tab gor10 region10
tab gor11 region11

drop gor*
summ region*,sep(11)


*these agree with the IFS numbers (waves 4 to 10)
tab1 coal* wood*

*set denominator to 0.
mvencode of1 of2 exposure*,mv(0)

*Wave1.
preserve
keep if inwave1==1
keep if finstat=="C1CM"
count
keep if inrange(hopid1,1,6)
tab1 exposure1
count
svyset [pw=w1wgt],strata(region1)
svy: tab hocenh1, ci
svy: tab of1,ci 
svy: tab exposure1, ci
restore

*Wave2.
mvdecode hocenh2,mv(-9/-1)

preserve
keep if inwave2==1
count
keep if finstat2=="C1CM"
count
keep if inrange(hopid2,1,6)
tab coal2 wood2
*tab1 hocenh2,m
tab1 hocenh2 sf2 coal2 wood2 exposure2                                 
svyset [pw=w2wgt],strata(region2)
svy: tab hocenh2,ci
svy: tab of2,ci 
svy: tab sf2,ci
svy: tab coal2,ci
svy: tab wood2,ci
svy: tab exposure2,ci
svy: tab woodcoal2,ci
restore


*Wave3.
mvdecode hocenh3,mv(-9/-1)

preserve
keep if inwave3==1
keep if finstat3=="C1CM"|finstat3=="C3CM"
count
keep if inrange(hopid3,1,6)
count
tab of3 wood3
svyset [pw=w3xwgt],strata(region3)
svy: tab hocenh3
svy: tab sf3,ci
svy: tab of3,ci
svy: tab coal3,ci
svy: tab wood3,ci
svy: tab exposure3,ci
svy:tab woodcoal3,ci
restore

*Wave4.
mvdecode hocenh4,mv(-9/-1)

preserve
keep if inwave4==1
count
keep if finstat4=="C1CM"|finstat4=="C3CM"|finstat4=="C4CM"
count
keep if inrange(hopid4,1,6)
svyset [pw=w4xwgt],strata(region4)
svy: tab hocenh4,ci
svy: tab sf4,ci
svy: tab of4,ci
svy: tab coal4,ci
svy: tab wood4,ci
svy: tab exposure4,ci
svy:tab woodcoal4,ci
restore

*Wave5.
mvdecode hocenh5,mv(-9/-1)

preserve
keep if inwave5==1
count
keep if finstat5=="C1CM"|finstat5=="C3CM"|finstat5=="C4CM"
keep if inrange(hopid5,1,6)
svyset [pw=w5xwgt],strata(region5)
svy: tab hocenh5,ci
svy: tab sf5,ci
svy: tab of5,ci
svy: tab coal5,ci
svy: tab wood5,ci
svy: tab exposure5,ci
svy:tab woodcoal5,ci
restore


*Wave6.
mvdecode hocenh6,mv(-9/-1)

preserve
keep if inwave6==1
keep if inlist(finstat6,1,7,14,25)
count
keep if inrange(hopid6,1,6)
count
svyset [pw=w6xwgt],strata(region6)
svy: tab hocenh6,ci
svy: tab sf6,ci
svy: tab of6,ci
svy: tab coal6,ci
svy: tab wood6,ci
svy: tab exposure6,ci
svy:tab woodcoal6,ci
restore

*Wave7.
mvdecode hocenh7,mv(-9/-1)

preserve
keep if inlist(finstat7,1,7,14,25,33)
keep if inwave7==1
count
keep if inrange(hopid7,1,4)
count
svyset [pw=w7xwgt],strata(region7)
svy: tab hocenh7,ci
svy: tab sf7,ci
svy: tab of7,ci
svy: tab coal7,ci
svy: tab wood7,ci
svy: tab exposure7,ci
svy:tab woodcoal7,ci
restore

*Wave8.
mvdecode hocenh8,mv(-9/-1)

preserve
keep if inlist(finstat8,1,7,14,25,33)
keep if inwave8==1
keep if inrange(hopid8,1,11)
count
svyset [pw=w8xwgt],strata(region8)
svy: tab hocenh8,ci
svy: tab sf8,ci
svy: tab of8,ci
svy: tab coal8,ci
svy: tab wood8,ci
svy: tab exposure8,ci
svy:tab woodcoal8,ci
restore

*Wave9.
mvdecode hocenh9,mv(-9/-1)

preserve
keep if inwave9==1
keep if inlist(finstat9,1,7,14,25,33,48)
count
keep if inrange(hopid9,1,6)
tab1 finstat9
count
svyset [pw=w9xwgt],strata(region9)
svy: tab hocenh9,ci
svy: tab sf9,ci
svy: tab of9,ci
svy: tab coal9,ci
svy: tab wood9,ci
svy: tab exposure9,ci
svy:tab woodcoal9,ci
restore

*Wave10.
mvdecode hocenh10,mv(-9/-1)

preserve
keep if inwave10==1
keep if corepartner10==1
count
keep if inrange(hopid10,1,7)
count
svyset [pw=w10xwgt],strata(region10)
svy: tab hocenh10,ci
svy: tab sf10,ci
svy: tab of10,ci
svy: tab coal10,ci
svy: tab wood10,ci
svy: tab exposure10,ci
svy:tab woodcoal10,ci
restore

*Wave11.
tab1 hocenh11

mvdecode hocenh11,mv(-9/-1)

preserve
keep if inwave11==1
keep if corepartner11==1
count
keep if inrange(hopid11,1,5)
count
svyset [pw=w11xwgt],strata(region11)
svy: tab hocenh11,ci
svy: tab sf11,ci
svy: tab of11,ci
svy: tab coal11,ci
svy: tab wood11,ci
svy: tab exposure11,ci
svy:tab woodcoal11,ci
restore


replace exposure1=. if !inrange(hopid1,1,6) | core1!=1
replace exposure2=. if !inrange(hopid2,1,6) | core2!=1
replace exposure3=. if !inrange(hopid3,1,6) | core3!=1
replace exposure4=. if !inrange(hopid4,1,6) | core4!=1
replace exposure5=. if !inrange(hopid5,1,6) | core5!=1
replace exposure6=. if !inrange(hopid6,1,6) | core6!=1
replace exposure7=. if !inrange(hopid7,1,4) | core7!=1
replace exposure8=. if !inrange(hopid8,1,11) | core8!=1
replace exposure9=. if !inrange(hopid9,1,6) | core9!=1
replace exposure10=. if !inrange(hopid10,1,7) | core10!=1
replace exposure11=. if !inrange(hopid11,1,5) | core11!=1

summ exposure*
*save dataset of exposure (waves 1-11: 19,668)
*includes non-response on exposure

keep if (finstat=="C1CM")|finstat3=="C3CM"|finstat4=="C4CM"|finstat6==25|finstat7==33|finstat9==48|(corepartner10==1 & cohort10==10)|((corepartner11==1 & cohort11==10))|(corepartner11==1 & cohort11==11)
count  //  19,668
keep idauniq inwave* status exposure* sf* of* coal* wood* woodcoal*
count
tab1 exposure*

*exposed at any wave.
egen exposed=anymatch(exposure1 exposure2 exposure3 exposure4 exposure5 exposure6 exposure7 exposure8 exposure9 exposure10 exposure11), values(1)
tab1 exposed
drop exposed 


sort idauniq
unique idauniq
save "C:\Users\rmjdshc\OneDrive - University College London\Learning\Papers\Domestic fuel burning\outputs\exposure_w1_w11.dta", replace
 
di "01. Prevalence finished"


***********************
*Figure 1.
***********************


*Trends in Solid Fuel Use (waves 1-11)

/*
label define grouplbl 1 "Any solid fuel" 2 "Open fire" 3 "Wood" 4 "Coal"   
label values group grouplbl
tab1 group
replace est = est*100

local a 1 "wave 1" 2 "wave 2" 3 "wave 3" 4 "wave 4" 5 "wave 5" 6 "wave 6" 7 "wave 7" 8 "wave 8" 9 "wave 9" 10 "wave 10" 11 "wave 11"

scatter est wave if group==1, c(l) m(i) lcolor(green) lpattern(solid) ///
ylabel(0 5 10 15 20 25) ytitle("Percentage") xlabel(`a',ang(90)) xtitle("") || ///
scatter est wave if group==2, c(l) m(i) lcolor(orange) lpattern(solid) || ///
scatter est wave if group==3, c(l) m(i) lcolor(blue) lpattern(solid) ||   ///
scatter est wave if group==4, c(l) m(i) lcolor(black) lpattern(dash) || ,  ///
legend(order(1 "Any solid fuel" 2 "Open fire" 3 "Wood" 4 "Coal") ///
cols(2) ring(0) pos(1)) ///
note(" ")
*/







































































