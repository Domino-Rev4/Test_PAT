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

/* Mock SDTM.CM (Concomitant Medications) */
data sdtm.cm;
	length usubjid $11 cmtrt $30 cmdecod $30;
	infile datalines dlm='|';
	input usubjid $ cmtrt $ cmdecod $;
	datalines;
CDISC01-701|Aspirin|Aspirin
CDISC01-701|Lisinopril|Lisinopril
CDISC01-702|Atorvastatin|Atorvastatin
CDISC01-703|Metformin|Metformin
CDISC01-703|Ibuprofen|Ibuprofen
;
run;
