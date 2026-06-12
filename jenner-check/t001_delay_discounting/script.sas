/* Delay Discounting processing pipeline
   Adapted from Processing/Delay Discounting/Form Code.sas
   Inline sample data replaces PROC IMPORT from Box Sync path.
   Core data-cleaning and ordinal-binning logic unchanged.
*/

DATA WORK.DelDis;
  INFILE DATALINES DLM=',' MISSOVER DSD;
  INPUT Subject_Number_  Overall_my_mood_is  k_value  ED50;
DATALINES;
1,3,0.025,45.2
2,7,0.008,180.5
3,-2,0.045,28.3
4,5,0.012,120.8
5,1,0.190,8.9
6,8,0.003,450.0
7,0,0.065,22.1
8,4,0.018,80.3
9,6,0.001,2100.0
10,-1,0.038,35.7
11,2,0.095,15.4
12,9,0.005,290.6
13,-3,0.150,10.2
14,7,0.022,65.8
15,3,0.007,210.4
;
RUN;

*Keeping and renaming study columns;
DATA DelDis_Form;
SET DelDis;
Subject = Subject_Number_;
Mood1   = Overall_my_mood_is;
DROP Subject_Number_ Overall_my_mood_is;
RUN;

*Removing test/invalid subjects;
DATA DelDis_Form;
SET DelDis_Form;
IF Subject = 666 THEN DELETE;
IF Subject = 667 THEN DELETE;
IF Subject = 200 THEN DELETE;
IF Subject = 777 THEN DELETE;
IF MISSING(Mood1) THEN Mood1 = .;
RUN;

*Duplicates;
PROC SORT DATA = DelDis_Form;
BY Subject;
RUN;
PROC FREQ DATA = DelDis_Form;
TABLES Subject / NOPRINT OUT = DupList;
RUN;
PROC PRINT DATA = DupList;
WHERE Count > 1;
RUN;

*Log transform of delay-discounting indifference point;
DATA DelDis_Form;
SET DelDis_Form;
ED50_log = log(ED50);
RUN;
PROC UNIVARIATE DATA = DelDis_Form;
HISTOGRAM ED50_log;
RUN;
PROC FREQ DATA = DelDis_Form;
TABLE ED50_log;
RUN;

*Computing ordinal bins based on study ED50 quartile cutpoints;
DATA DelDis_Form;
SET DelDis_Form;
IF ED50 <= 25.283196 THEN ED50_ord = 1;
IF ED50 > 25.283196 AND ED50 <= 74.56246777 THEN ED50_ord = 2;
IF ED50 > 74.56246777 AND ED50 <= 298.2376234 THEN ED50_ord = 3;
IF ED50 > 298.2376234 AND ED50 < 2310.043831 THEN ED50_ord = 4;
IF ED50 >= 2310.043831 THEN ED50_ord = 5;
RUN;

PROC FREQ DATA = DelDis_Form;
TABLE ED50_ord;
RUN;

PROC MEANS DATA = DelDis_Form;
VAR k_value ED50 ED50_log ED50_ord;
RUN;
