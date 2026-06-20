import excel "C:\Users\Senyana\Desktop\STATA\Assignment STATA.xlsx", sheet("CLEANED DATA") firstrow
rename TIME Year
rename TaxrevenueofGDP GDPt
rename GDPt Taxt
rename GDPconstant2015US GDPt
rename Generalgovernmentfinalconsump Gdt
rename D Get
rename Inflationconsumerpricesannu Inft
rename Realinterestrate Rirt
keep Year GDPt Taxt Gdt Get Inft Rirt
destring Year, replace
sort Year
label var Year "Year"
rename Year TIME
export excel TIME Taxt Gdt Get  GDPt Rirt Inft using "C:\Users\Senyana\Desktop\ASSIGNMENT SUBMISSION\Rwanda_Data_Clean.xls",
firstrow(variables)
*================================================================
*part C Data Understanding 
*================================================================
*Check dataset structure
describe 
*Interpret economic meaning
summarize 
*this the part C Plot Rwanda's GDP Growth Path
twoway line GDPt TIME
*==================================================================
*Part D — Data Cleaning & Indicators
*==================================================================
*Check Missing Values
misstable summarize             
describe Inft
gen Inft_num = real(Inft)
drop Inft
rename Inft_num Inft
*Create Dummy for High Inflation
gen high_inflation = Inft > 8 
*check up to see it worked     
tab high_inflation                       
label var Inft "inflation GDP"
label var Inft "high _ level of inflation"
describe Rirt
gen Rirt_num = real(Rirt)
drop Rirt
rename Rirt_num Rirt
label var Rirt " Real interest rate"
describe Rirt
*Summary Statistics for GDPt Inft Rirt
asdoc tabstat GDPt Inft Rirt, stat(mean min max sd)  
*==============================================================
*Part E — Regression Analysis
*==============================================================
 describe GDPt Inft Rirt
 *Run Core Model , GDPt=β0​+β1​Inft+β2​Rirt+ε
 asdoc reg GDPt Inft Rirt  
*Coefficients (Impact Size)
*-------------------------------
*Inflation (Inft)
*Coefficient = 1.65e+08 (165,000,000)
*Interpretation:
*A 1-unit increase in inflation increases GDPt by 165 million units (in the unit in which GDPt is measured).
 *->The sign is positive, meaning inflation is associated with higher GDP in your model.
*Real Interest Rate (Rirt)
*Coefficient = 1.53e+08 (153,000,000)
*Interpretation:
*A 1-unit increase in real interest rate increases GDPt by 153 million units, holding inflation constant.
*Again, the relationship is positive.
*  P>|t| (Statistical Significance)
*---------------------------------------
*Inflation:
*p-value = 0.340
*Since 0.340 > 0.05 → Not statistically significant
* Real Interest Rate:
*p-value = 0.339
*Since 0.339 > 0.05 → Not statistically significant
*Conclusion:
*Neither inflation nor real interest rate has a statistically significant effect on GDP at the 5% level.
*R² (Model Fit)
*-----------------
 *R-squared = 0.0432
*Interpretation:
*Only 4.32% of the variation in GDP is explained by inflation and real interest rate.
*This is very low, meaning the model has weak explanatory power.*/
*Overall Model Significance
*-------------------------------
*Look at:
*Prob > F = 0.5633
*Since:
*0.5633 > 0.05
*The overall model is NOT statistically significant.
*This means inflation and interest rate jointly do not significantly explain GDP variation.
*The regression results indicate that inflation and real interest rate both have positive coefficients, 
 *suggesting a positive relationship with GDP. However, 
 *their p-values (0.340 and 0.339 respectively) are greater than 0.05,
 *indicating that neither variable is statistically significant.
 *The R-squared value of 0.0432 implies that only 4.32% of the variation in GDP is explained by the model. 
 *Additionally, the overall F-test (Prob > F = 0.5633) shows that the model is not statistically significant.
 *Therefore, inflation and real interest rate do not significantly affect GDP in this sample. 
*ASSIGNMENT QUESTIONS
* QUESTIONS 1 :Trends Before 1990 (1964–1989)
*==============================================
*From the raw dataset (1964–2024):
* GDP Growth (before 1990)
*---------------------------
*GDP growth was generally low and volatile.
*The economy depended heavily on agriculture.
*There were periods of slowdown and instability.
*Growth was not stable or consistently high.
*Inflation (before 1990)
*-----------------------
*Inflation showed fluctuations.
*Some years experienced high inflation episodes.
*Macroeconomic instability was more visible compared to later years.
*Overall:
*Before 1990, Rwanda experienced economic instability, low growth, and inflation volatility.
*QUESTION 2 Average GDP Growth (1990–2024)
*---------------------------------------------
summarize GDPt
*The average GDP (1990–2024) is:
*6.04e+09=6.04 billion
*Final:
*From 1990 to 2024, Rwanda's average GDP level is approximately 6.04 billion (in current US dollars).
* Over this period, GDP increased from a minimum of 1.28 billion to a maximum of 15.3 billion, 
*indicating substantial economic expansion.
*QUESTION 3 Years with High Inflation (Above 10%)
*---------------------------------------------------
list TIME Inft if Inft > 10
*  The years with inflation above 10% are:
*1991, 1993, 1997, 2004, 2008, 2009, 2012, 2022, and 2023.
*These years represent periods of high inflation in Rwanda, indicating episodes of macroeconomic pressure or economic shocks.  *
* QUESTION 4Regression Interpretation (Using Your Output)
*-------------------------------------------------------------
*he graph likely shows no clear strong relationship between inflation and GDP,
 *because your regression found no significant effect.
 *QUESTION 5 Regression Interpretation (Using Your Output)
 *-----------------------------------------------------------
 reg GDPt Inft Rirt
 *The regression results show that inflation has a positive coefficient (1.65e+08), 
 *indicating that higher inflation is associated with higher GDP. However, 
 *the p-value of 0.340 is greater than 0.05, meaning the effect is not statistically significant. 
 *Therefore, inflation does not have a statistically significant impact on GDP over the sample period. 
 *Additionally, the overall model is not significant (Prob > F = 0.5633), 
 *suggesting that inflation and real interest rate do not strongly explain GDP movements in Rwanda during 1990–2024.*/
 * QUESTION 6 Interpretation of R²
 *------------------------------------
 *R² = 0.0432
*Interpretation:
*Only 4.32% of the variation in GDP is explained by inflation and real interest rate.
*This is very low.
*The model does NOT explain Rwanda's growth well.
*Additionally:
*Prob > F = 0.5633 (> 0.05)
*The overall model is not statistically significant.
*QUESTION 7 Suggested Additional Variable 
*--------------------------------------------
*Investment (Gross Capital Formation)
*Why? Because
*Investment directly affects economic growth.
*Capital accumulation increases production capacity.
*It is a key determinant in growth theory.
*Alternative good options:
 *1. Government expenditure
 *2. Exports
 *3.Population growth
*Human capital (education)
*Gross capital formation should be added because investment increases productive capacity and
 *is a fundamental driver of long-term economic growth.   
 
 
 
 


