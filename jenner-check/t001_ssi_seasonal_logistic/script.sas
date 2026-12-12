
options nocenter nonumber nodate orientation=portrait;

filename res 'SAS_Output_HW2_Rachel_Donahue.rtf';

proc format;
    value NoYesf 0='No' 1='Yes';
	value Racef   1='White' 2='Black' 3='Other';
	value Statusf 1='Normal' 2='Mild' 3='Severe' 4='Threat';
	value Seasonf 1='Fall' 2='Winter' 3='Spring' 4='Summer';
run;


/* sample rows from SeasonalEffect.xlsx, read in place of PROC IMPORT */
data zero;
     input Age Female Race BMI Status Diabetes Renal Steroids Emergency Duration VitaminD Season RBC SSI;
     datalines;
66 1 1 35.2 3 0 0 0 0 4.83 . 4 377 1
49.2 1 1 22.8 3 0 0 0 0 3.1 . 2 0 0
68.2 1 1 38.6 3 1 1 0 0 2 . 2 0 0
70.4 1 1 30.5 3 1 0 0 0 2.65 . 2 0 1
36.5 1 1 17.8 2 0 0 0 1 5.47 . 2 0 0
39.6 0 1 25 3 0 0 0 0 5.2 . 4 0 0
63.6 0 1 29.6 3 0 0 0 0 4.23 . 4 0 1
40.4 0 1 31.2 2 0 0 0 0 3.22 . 4 0 1
44.2 0 1 22.4 2 0 0 1 0 2.97 . 2 0 1
31.6 0 1 15.4 2 0 0 0 0 3.85 . 2 0 0
75.2 1 1 38.4 3 1 0 0 1 5.53 . 4 648 1
38.8 0 1 24.6 1 1 0 0 0 3.52 . 4 0 1
55.8 0 1 25.6 3 0 0 0 0 5.18 . 2 0 0
71 0 1 21.4 3 1 0 0 0 2.2 17 4 0 0
47.7 0 1 29.2 3 0 0 0 0 2.62 . 4 0 0
44.5 0 2 26.5 2 1 0 0 0 3.8 . 4 0 1
46.6 1 1 22.5 2 0 0 0 0 2.37 . 2 0 0
44 1 1 24.2 2 0 0 1 0 3.55 . 4 0 1
55.8 0 1 28.5 2 0 0 0 0 5.7 . 2 0 0
69.5 0 1 31.3 2 0 0 0 0 0.78 . 4 0 0
51.4 0 1 21.7 3 0 0 0 0 3.83 . 4 0 1
30.8 0 1 16.9 3 0 0 0 0 0.85 . 4 0 0
66.9 0 1 27 2 0 0 0 0 5.6 . 2 0 0
62.1 1 2 25.8 2 0 0 0 0 1.73 . 2 0 0
61.4 0 1 31.4 2 0 0 0 0 3.47 26 4 0 0
83 1 1 26.2 4 0 0 0 0 4.33 . 4 0 1
66.7 1 1 45.2 2 0 0 0 0 3.57 . 2 0 1
69 0 1 27.1 3 1 0 0 0 1.9 . 4 0 0
21.7 1 1 22.9 2 0 0 0 0 2.13 . 2 0 0
44.5 1 1 23 2 0 0 0 0 4.4 . 2 0 1
47.8 0 1 32.9 1 0 0 0 0 0.15 . 4 0 0
73.2 1 1 29.6 1 1 1 0 0 0.12 . 4 0 0
49.5 0 1 25.4 3 0 0 0 0 5.27 . 2 0 0
32.3 1 1 27.8 2 0 0 0 0 2.15 . 2 0 0
68 0 1 29.4 2 0 0 0 0 3.22 . 4 0 1
32.5 1 2 27.3 2 0 0 0 0 4.42 . 2 0 1
74.5 1 1 18.3 1 0 0 0 1 2.35 . 2 0 0
51.4 0 1 25.5 3 0 0 0 0 3.5 . 4 0 1
91.4 1 1 31.9 3 0 0 0 0 2.87 . 2 0 0
64.1 1 1 27.2 2 0 0 0 0 3.12 . 4 0 0
51.6 1 1 26.4 1 0 0 0 0 0.13 . 4 0 1
60.6 1 1 30.1 3 0 0 0 0 7.13 . 4 0 1
40.4 0 1 20.8 3 0 0 0 1 2.63 . 2 0 0
24.7 1 1 21 2 0 0 0 0 1.73 . 4 0 0
63.7 1 1 32 3 1 0 0 0 5.68 . 2 0 1
19.8 0 1 19.6 2 0 0 0 0 5.42 . 2 0 0
68.1 0 1 54 4 0 0 0 0 2.62 . 2 0 0
58 1 1 35.4 2 0 0 0 0 4.27 . 4 0 0
84.3 1 2 30.6 3 1 0 0 0 5.02 . 4 0 1
78.3 1 1 23.3 3 1 0 1 0 2 . 4 0 0
67.4 1 1 35 4 1 1 0 1 4.38 . 4 830 1
66 0 1 25.9 3 1 0 0 0 3.87 . 4 0 0
71.4 0 1 27.7 4 1 0 0 0 5.62 . 4 757 0
24.8 0 1 22.5 2 0 0 0 0 3.02 . 4 0 0
67.5 0 1 22.6 3 0 0 1 0 2.83 . 4 0 0
67.8 0 1 42.3 2 1 0 0 0 4.85 . 2 0 0
53.2 0 1 27.9 2 0 0 0 0 2.97 . 4 0 0
28.2 1 1 22.7 2 0 0 0 0 0.58 . 4 0 0
44.3 0 1 24.8 2 0 0 1 0 4.08 . 4 0 0
72.1 0 2 31 2 0 0 0 0 7.6 . 4 0 0
41.3 1 1 23.2 2 0 0 0 0 1.58 . 4 0 0
47.9 0 1 24.3 2 0 0 0 0 1.33 . 4 0 0
33.5 1 2 18.4 2 1 0 0 0 4.03 . 4 0 1
51.2 1 1 32.3 2 0 1 0 0 2.83 . 2 0 0
65.5 0 1 26.6 3 0 0 0 0 6.3 . 4 365 0
53.1 1 1 31.8 3 0 0 0 0 2.57 . 2 0 0
66.8 0 1 19.7 1 1 0 0 0 0.18 18 4 0 0
69.2 1 1 22.2 3 0 0 0 0 2.83 . 2 0 0
23.1 1 1 35.9 2 0 0 0 0 2.53 . 4 0 0
76.6 1 1 27.4 2 0 0 0 0 2.58 . 2 0 0
89 1 1 19.5 3 0 0 0 1 2.07 . 4 360 0
50.6 1 2 29.5 3 0 1 0 0 4.38 . 4 350 1
77.9 0 2 26.7 4 1 0 0 0 1.07 . 2 0 0
71.1 1 2 38.5 3 1 0 0 0 3.97 . 4 0 1
36.3 1 1 19 2 0 0 0 0 1.3 . 4 0 0
79.8 0 1 26.5 4 0 0 0 0 3.27 . 4 0 0
53.5 0 3 24 3 0 0 0 0 6.55 . 4 1330 1
32.8 1 1 28.6 2 0 1 0 0 5.6 . 4 0 0
56.1 1 1 18.1 2 0 0 0 0 2.85 . 4 329 0
24.6 1 1 25.1 3 0 0 0 0 4.57 . 4 0 1
53.8 1 1 30.7 2 0 0 0 0 5.33 . 4 0 0
58.1 1 1 20.9 3 1 0 0 0 6.78 . 2 798 0
78.5 0 1 25.7 3 1 0 0 0 1.63 . 4 0 0
44.6 1 1 32 3 0 0 0 0 4.63 . 2 0 0
82.4 0 3 26.9 3 1 1 0 0 1.1 . 4 0 0
77.9 0 1 25 3 0 0 0 0 3.65 . 4 0 0
70.2 0 1 35.7 2 0 0 0 0 4 . 4 0 0
68.2 1 1 25.9 2 0 0 0 0 2.63 . 2 0 0
67.8 0 2 22 3 0 0 0 0 1.38 . 4 0 0
45.8 0 1 27.1 3 0 0 0 0 6.87 . 4 0 0
86.2 1 1 26.8 3 1 0 0 0 4.02 . 4 741 0
64.8 0 1 26.4 2 0 0 0 0 2.65 . 2 0 0
34.3 0 3 29.8 2 0 0 0 0 2.63 . 2 0 1
67.1 0 1 26.8 4 1 0 1 0 5.05 . 2 0 1
35.1 1 1 38.7 2 0 0 0 0 7.17 . 2 0 1
43.1 0 1 28.1 3 0 0 0 1 1.47 . 2 0 0
42.5 1 1 22.1 3 0 0 0 0 2.9 . 2 0 0
78.3 1 1 23.6 4 1 1 1 0 4.87 . 2 0 1
41.8 0 1 25.8 2 0 0 0 0 4.33 . 2 0 0
41.1 0 1 21.7 2 0 0 1 0 5.72 . 2 0 0
;
run;

data one;
     set zero;
     if ((Season eq 2) or (Season eq 4)); /* Keep Winter and Summer */

     format Female Diabetes Renal Steroids Emergency SSI NoYesf. 
            Race Racef. Status Statusf. Season Seasonf.;
     label Age='Age (years)' 
	     BMI='Body Mass Index (kg/m^2)'
	     Status='Physical Status'
	     Renal='Chronic Renal Failure'
	     Steroids='Preop Steroids'
	     DurationSurgery='Surgery Duration (hours)'
	     VitaminD='Vitamin D Level (ng/mL)'
	     RBC='Blood Transfusion (mL)'
	     SSI='Surgical Site Infection';
run;


/*ods rtf file=res bodytitle style=journal;*/


proc contents data=one;
     title1 'Seasonal Effect Data';
run;
ods rtf file=res bodytitle style=journal;
/*Question 1 how many surgeries performed winter or summer*/


proc freq data=one;
     tables Season*SSI/nocol norow nopercent;
	 title1 'Season';
run;
/*Question 2 */
proc logistic data=one;
	class Season (ref='Summer')/ param=ref;
	model SSI (event='Yes')=Season;
	title1 'Logistic Regression Model';
run;


/*Question 2 Profile Likelihood*/
proc logistic data=one;
	class Season (ref='Summer')/ param=ref;
	model SSI (event='Yes')=Season / clodds=pl;
	title1 'Logistic Regression Model with Season as Predictor';
run;


/*Question 3*/

proc logistic data=one;
	class Season (ref='Summer')/ param=ref;
	model SSI (event='Yes')=Season Duration;
	title1 'Logistic Regression Model with Season as Predictor';
run;

/*Question 4*/

proc logistic data=one;
	class Season (ref='Summer')/ param=ref;
	model SSI (event='Yes')=Season Duration Season*Duration;
	output out=probs3 predicted=plogst reschi=DpDResid;
	effectplot slicefit(X=Duration sliceby=Season);
	title1 'Logistic Regression with Interaction Model with Interaction Term';
run;
/*Question 5*/


proc sgplot data=probs3;
 scatter x=Duration y=DpDResid;
 yaxis min=-3 max=3;
 title 'Residuals for Duration';
run;


proc sgplot data=probs3;
 scatter x=Season y=DpDResid;
 yaxis min=-3 max=3;
 title 'Residuals for Season';
run;

ods rtf close;
quit;
