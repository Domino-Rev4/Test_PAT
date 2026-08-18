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

/* Mock SDTM.LB (Laboratory Test Results) */
data sdtm.lb;
	length usubjid $11 lbtestcd $8 lbtest $30 lbstresn 8 lbstresu $10;
	infile datalines dlm='|';
	input usubjid $ lbtestcd $ lbtest $ lbstresn lbstresu $;
	datalines;
CDISC01-701|ALT|Alanine Aminotransferase|22|U/L
CDISC01-701|AST|Aspartate Aminotransferase|19|U/L
CDISC01-702|ALT|Alanine Aminotransferase|31|U/L
CDISC01-702|AST|Aspartate Aminotransferase|27|U/L
CDISC01-703|ALT|Alanine Aminotransferase|45|U/L
CDISC01-703|AST|Aspartate Aminotransferase|38|U/L
;
run;
