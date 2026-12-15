FILENAME REFFILE '2019.csv';
PROC IMPORT DATAFILE=REFFILE
DBMS=CSV
OUT=WORK.IMPORT;
GETNAMES=YES;
RUN;
/*Run simple statistics for all variables*/
proc means data = work.import;
Run;
/*Get Histograms for all variables, mainly looked at Score since that will be our Y variables*/
proc univariate data =work.import normal;
var Score
GDP_per_capita
Social_support
Healthy_life_expectancy
Freedom_to_make_life_choices
Generosity
Perceptions_of_corruption;
histogram Score
GDP_per_capita
Social_support
Healthy_life_expectancy
Freedom_to_make_life_choices
Generosity
Perceptions_of_corruption;
Run;
/*ran a boxplot for score to check for outliers*/
proc sgplot data=work.import ;
vbox Score;
Run;
/*here is a correlation matrix for variables*/
proc corr data=work.import plots=matrix(histogram);
var Score
GDP_per_capita
Social_support
Healthy_life_expectancy
Freedom_to_make_life_choices
Generosity
Perceptions_of_corruption;
run;
