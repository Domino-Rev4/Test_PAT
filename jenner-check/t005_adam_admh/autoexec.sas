/* cap input rows for the captured run */
options obs=100;

libname sdtm (work);
libname adam (work);

data adam.adsl;
	length usubjid $11 actarm $20 sex $1 race $30 age 8;
	infile datalines dlm='|';
	input usubjid $ actarm $ age sex $ race $;
	datalines;
CDISC01-701|Placebo|63|F|White
CDISC01-702|Xanomeline Low Dose|71|M|White
CDISC01-703|Xanomeline High Dose|68|F|Black or African American
;
run;

/* Mock SDTM.MH (Medical History) */
data sdtm.mh;
	length usubjid $11 mhterm $30 mhdecod $30;
	infile datalines dlm='|';
	input usubjid $ mhterm $ mhdecod $;
	datalines;
CDISC01-701|Hypertension|Hypertension
CDISC01-701|Type 2 Diabetes|Diabetes mellitus
CDISC01-702|Hyperlipidemia|Hyperlipidemia
CDISC01-703|Osteoarthritis|Osteoarthritis
CDISC01-703|Hypertension|Hypertension
;
run;
