/* cap input rows for the captured run */
options obs=100;

/* Mock SDTM.DM (Demographics) -- stands in for the Domino-mounted
   sdtm.dm libname the original ADSL.sas reads via /mnt/imported/data.
   Column shape and treatment-arm values match the CDISC pilot-study
   naming this repo's TFL programs (t_pop.sas, t_vscat.sas) key off:
   Placebo / Xanomeline Low Dose / Xanomeline High Dose. */
libname sdtm (work);
libname adam (work);

data sdtm.dm;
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
CDISC01-707|Placebo|82|F|White
CDISC01-708|Xanomeline Low Dose|64|M|White
CDISC01-709|Xanomeline High Dose|73|F|Black or African American
CDISC01-710|Placebo|61|M|White
CDISC01-711|Xanomeline Low Dose|69|F|White
CDISC01-712|Xanomeline High Dose|58|M|White
;
run;
