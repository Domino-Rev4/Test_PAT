/* cap input rows for the captured run */
options obs=100;

libname sdtm (work);
libname adam (work);

/* Same mock ADSL population as t001_adam_adsl, inlined here so this
   bundle is self-contained. */
data adam.adsl;
	length usubjid $11 actarm $20 sex $1 race $30 age 8;
	infile datalines dlm='|';
	input usubjid $ actarm $ age sex $ race $;
	datalines;
CDISC01-701|Placebo|63|F|White
CDISC01-702|Xanomeline Low Dose|71|M|White
CDISC01-703|Xanomeline High Dose|68|F|Black or African American
CDISC01-704|Placebo|59|M|White
CDISC01-705|Xanomeline Low Dose|77|F|White
CDISC01-706|Xanomeline High Dose|55|M|Asian
;
run;

/* Mock SDTM.VS (Vital Signs) -- VSTESTCD covers the three parameters
   t_vscat.sas reports on: SYSBP, DIABP, PULSE. VISITNUM 1/2 = baseline,
   3+ = post-baseline (t_vscat.sas filters avisitn > 2). */
data sdtm.vs;
	length usubjid $11 vstestcd $8 vstest $20 visitnum 8 vsstresn 8;
	infile datalines dlm='|';
	input usubjid $ vstestcd $ vstest $ visitnum vsstresn;
	datalines;
CDISC01-701|SYSBP|Systolic BP|1|128
CDISC01-701|DIABP|Diastolic BP|1|82
CDISC01-701|PULSE|Pulse Rate|1|72
CDISC01-701|SYSBP|Systolic BP|3|145
CDISC01-701|DIABP|Diastolic BP|3|92
CDISC01-701|PULSE|Pulse Rate|3|58
CDISC01-702|SYSBP|Systolic BP|1|118
CDISC01-702|DIABP|Diastolic BP|1|76
CDISC01-702|PULSE|Pulse Rate|1|68
CDISC01-702|SYSBP|Systolic BP|3|122
CDISC01-702|DIABP|Diastolic BP|3|78
CDISC01-702|PULSE|Pulse Rate|3|70
CDISC01-703|SYSBP|Systolic BP|1|132
CDISC01-703|DIABP|Diastolic BP|1|84
CDISC01-703|PULSE|Pulse Rate|1|75
CDISC01-703|SYSBP|Systolic BP|3|88
CDISC01-703|DIABP|Diastolic BP|3|55
CDISC01-703|PULSE|Pulse Rate|3|110
CDISC01-704|SYSBP|Systolic BP|1|121
CDISC01-704|DIABP|Diastolic BP|1|79
CDISC01-704|PULSE|Pulse Rate|1|66
CDISC01-704|SYSBP|Systolic BP|3|119
CDISC01-704|DIABP|Diastolic BP|3|77
CDISC01-704|PULSE|Pulse Rate|3|64
CDISC01-705|SYSBP|Systolic BP|1|136
CDISC01-705|DIABP|Diastolic BP|1|88
CDISC01-705|PULSE|Pulse Rate|1|80
CDISC01-705|SYSBP|Systolic BP|3|150
CDISC01-705|DIABP|Diastolic BP|3|95
CDISC01-705|PULSE|Pulse Rate|3|62
CDISC01-706|SYSBP|Systolic BP|1|115
CDISC01-706|DIABP|Diastolic BP|1|74
CDISC01-706|PULSE|Pulse Rate|1|70
CDISC01-706|SYSBP|Systolic BP|3|112
CDISC01-706|DIABP|Diastolic BP|3|70
CDISC01-706|PULSE|Pulse Rate|3|68
;
run;
