FILENAME REFFILE '2019.csv';
PROC IMPORT DATAFILE=REFFILE
DBMS=CSV
OUT=WORK.IMPORT;
GETNAMES=YES;
RUN;
/*Here is a full model that is constructed*/
proc reg data=work.import;
model Score = GDP_per_capita Social_support Healthy_life_expectancy
Freedom_to_make_life_choices Generosity Perceptions_of_corruption/clb lackfit;
output out=a2 p=pred r=resid;
/*here is the stepwise regression selection*/
proc reg data=work.import;
model Score = GDP_per_capita Social_support Healthy_life_expectancy
Freedom_to_make_life_choices Generosity Perceptions_of_corruption /
selection = stepwise;
Run;
/*here is the new model after the stepwise selection, includes VIF, Cooks D for diagnostics*/
proc reg data=work.import plots=COOKSD;
model Score = GDP_per_capita Social_support Healthy_life_expectancy
Freedom_to_make_life_choices Perceptions_of_corruption / vif clb lackfit
influence tol r partial ;
/*Possible box cox in case we need to transform our Y variable*/
proc transreg;
model boxcox(Score) = identity(GDP_per_capita) identity(Social_support)
identity(Healthy_life_expectancy) identity(Freedom_to_make_life_choices)
identity(Perceptions_of_corruption) ;
run;
