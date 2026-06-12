/* Raven Standard Progressive Matrices scoring
   Adapted from Processing/Raven's/Form Code.sas
   Inline sample data replaces PROC IMPORT from Box Sync path.
   Scoring key, ratio, and residualization logic unchanged.
   Correct answers: D1=3,D2=4,D3=3,D4=7,D5=8,D6=6,D7=5,D8=4,D9=1,D10=2,D11=5,D12=6
                    E1=7,E2=6,E3=8,E4=2,E5=1,E6=5,E7=1,E8=6,E9=3,E10=2,E11=4,E12=5
*/

DATA WORK.Raven;
  INFILE DATALINES DLM=',' MISSOVER DSD;
  INPUT Subject IPAddress $ Mood2_1
        RavenRespD1  RavenRespD2  RavenRespD3  RavenRespD4
        RavenRespD5  RavenRespD6  RavenRespD7  RavenRespD8
        RavenRespD9  RavenRespD10 RavenRespD11 RavenRespD12
        RavenRespE1  RavenRespE2  RavenRespE3  RavenRespE4
        RavenRespE5  RavenRespE6  RavenRespE7  RavenRespE8
        RavenRespE9  RavenRespE10 RavenRespE11 RavenRespE12
        RavenTimeCutoff_Page_Submit;
DATALINES;
1,128.206.28.32,5,3,4,3,7,8,6,5,4,1,2,5,6,7,6,8,2,1,5,1,6,3,2,4,5,580
2,128.206.28.32,7,3,4,3,7,8,6,5,4,1,2,5,6,7,6,8,2,1,5,1,6,3,2,4,5,620
3,128.206.28.32,2,3,4,3,7,8,6,5,4,1,2,5,6,7,6,8,2,1,5,1,6,3,2,4,5,490
4,128.206.28.32,8,3,4,3,7,8,6,5,4,1,2,5,6,7,6,8,2,1,5,1,6,3,2,4,5,700
5,128.206.28.32,4,2,3,7,5,8,6,5,4,1,2,5,6,7,6,8,2,1,5,1,6,3,2,4,5,450
6,128.206.28.32,6,1,2,3,8,6,5,3,2,1,2,5,6,7,6,8,2,1,5,1,6,3,2,4,5,380
7,128.206.28.32,3,3,4,3,7,8,6,5,4,1,2,5,6,2,6,8,2,1,5,1,6,3,2,4,5,530
8,128.206.28.32,1,3,4,3,7,8,6,5,4,1,2,5,6,7,6,8,2,1,5,1,6,3,2,4,5,650
9,128.206.28.32,5,2,4,1,5,8,6,5,4,1,2,5,6,7,6,8,2,1,5,1,6,3,2,4,5,420
10,128.206.28.32,9,3,4,3,7,8,6,5,4,1,2,5,6,7,6,8,2,1,5,1,6,3,2,4,5,750
;
RUN;

DATA Raven_Form;
SET Raven;

IF RavenRespD1  = 3 THEN RavenScoreD1 = 1;
IF RavenRespD2  = 4 THEN RavenScoreD2 = 1;
IF RavenRespD3  = 3 THEN RavenScoreD3 = 1;
IF RavenRespD4  = 7 THEN RavenScoreD4 = 1;
IF RavenRespD5  = 8 THEN RavenScoreD5 = 1;
IF RavenRespD6  = 6 THEN RavenScoreD6 = 1;
IF RavenRespD7  = 5 THEN RavenScoreD7 = 1;
IF RavenRespD8  = 4 THEN RavenScoreD8 = 1;
IF RavenRespD9  = 1 THEN RavenScoreD9 = 1;
IF RavenRespD10 = 2 THEN RavenScoreD10 = 1;
IF RavenRespD11 = 5 THEN RavenScoreD11 = 1;
IF RavenRespD12 = 6 THEN RavenScoreD12 = 1;

IF RavenRespE1  = 7 THEN RavenScoreE1 = 1;
IF RavenRespE2  = 6 THEN RavenScoreE2 = 1;
IF RavenRespE3  = 8 THEN RavenScoreE3 = 1;
IF RavenRespE4  = 2 THEN RavenScoreE4 = 1;
IF RavenRespE5  = 1 THEN RavenScoreE5 = 1;
IF RavenRespE6  = 5 THEN RavenScoreE6 = 1;
IF RavenRespE7  = 1 THEN RavenScoreE7 = 1;
IF RavenRespE8  = 6 THEN RavenScoreE8 = 1;
IF RavenRespE9  = 3 THEN RavenScoreE9 = 1;
IF RavenRespE10 = 2 THEN RavenScoreE10 = 1;
IF RavenRespE11 = 4 THEN RavenScoreE11 = 1;
IF RavenRespE12 = 5 THEN RavenScoreE12 = 1;

RavenScore = sum(RavenScoreD1, RavenScoreD2, RavenScoreD3, RavenScoreD4, RavenScoreD5, RavenScoreD6, RavenScoreD7,
                 RavenScoreD8, RavenScoreD9, RavenScoreD10, RavenScoreD11, RavenScoreD12,
                 RavenScoreE1, RavenScoreE2, RavenScoreE3, RavenScoreE4, RavenScoreE5, RavenScoreE6, RavenScoreE7,
                 RavenScoreE8, RavenScoreE9, RavenScoreE10, RavenScoreE11, RavenScoreE12);
RUN;

*Renaming variables;
DATA Raven_Form;
SET Raven_Form;
Mood2    = Mood2_1;
RavenTime = RavenTimeCutoff_Page_Submit;
DROP Mood2_1 RavenTimeCutoff_Page_Submit;
IF Subject = . THEN DELETE;
IF Subject = 666 THEN DELETE;
IF Subject = 667 THEN DELETE;
IF Subject = 777 THEN DELETE;
RUN;

*Duplicates;
PROC SORT DATA = Raven_Form;
BY Subject;
RUN;
PROC FREQ DATA = Raven_Form;
 TABLES Subject / NOPRINT OUT = DupList;
RUN;
PROC PRINT DATA = DupList;
 WHERE Count > 1;
RUN;

**Descriptives;
PROC FREQ DATA = Raven_Form;
TABLE RavenScore RavenTime;
RUN;
PROC UNIVARIATE DATA = Raven_Form;
VAR RavenScore RavenTime;
HISTOGRAM RavenScore RavenTime;
RUN;

*Examining the time-score relationship;
PROC CORR DATA = Raven_Form;
VAR RavenScore RavenTime;
RUN;
PROC REG DATA = Raven_Form;
MODEL RavenScore = RavenTime / STB;
RUN;

*Calculating ratio score (score per unit time);
DATA Raven_Form;
SET Raven_Form;
RavenRatio = RavenScore / RavenTime;
RUN;
PROC UNIVARIATE DATA = Raven_Form;
VAR RavenRatio;
HISTOGRAM RavenRatio;
RUN;

*Residualizing Score on Time;
DATA Raven_Form;
SET Raven_Form;
RavenTime_st  = RavenTime;
RavenScore_st = RavenScore;
RUN;
PROC STANDARD DATA = Raven_Form MEAN = 0 STD = 1
              OUT = Raven_Form;
              VAR RavenTime_st RavenScore_st;
RUN;
PROC MEANS DATA = Raven_Form;
VAR RavenTime_st RavenScore_st;
RUN;
PROC REG DATA = Raven_Form;
MODEL RavenScore_st = RavenTime_st / STB;
OUTPUT OUT = Raven_Form r = Raven_res;
RUN;
PROC SORT DATA = Raven_Form;
BY Subject;
RUN;

PROC MEANS DATA = Raven_Form;
VAR RavenScore RavenTime RavenRatio Raven_res;
RUN;
