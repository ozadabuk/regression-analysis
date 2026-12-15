/* WLS*/
FILENAME happy 'happy.txt';
data a1;
infile happy;
input Score GDP_per_capita Social_support Healthy_life_expectancy
Freedom_to_make_life_choices Generosity Perceptions_of_corruption;
ods graphics on;
proc reg data=a1;
model Score=GDP_per_capita Social_support Healthy_life_expectancy
Freedom_to_make_life_choices Perceptions_of_corruption / clb;
output out=a2 r=resid;
run;
ods graphics off;
data a2;
set a2;
absr=abs(resid);
sqrr=resid*resid;
proc reg data = a2;
model absr = GDP_per_capita Social_support Healthy_life_expectancy Freedom_to_make_life_choices
Perceptions_of_corruption;
output out=a3 p=shat;
data a3;
set a3;
wt=1/(shat*shat);
ods graphics on;
proc reg data = a3 plots=COOKSD;
model Score = GDP_per_capita Social_support Healthy_life_expectancy
Freedom_to_make_life_choices Perceptions_of_corruption /clb VIF;
weight wt;
output out = a4 r = resid1;
run;
ods graphics off;
