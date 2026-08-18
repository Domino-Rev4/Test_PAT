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
CDISC01-704|Placebo|59|M|White
;
run;

/* Mock SDTM.AE (Adverse Events) -- AESTDY drives the VISITNUM bucketing
   in ADAE.sas (1-12 -> visit 3, 13-160 -> visit 4, 162+ -> visit 12).
   AEREL / AESOC / AEDECOD match what t_ae_rel.sas groups the TEAE table
   by (relatedness category, System Organ Class, Preferred Term). */
data sdtm.ae;
	length usubjid $11 aedecod $30 aesoc $30 aerel $10 aestdy 8;
	infile datalines dlm='|';
	input usubjid $ aedecod $ aesoc $ aerel $ aestdy;
	datalines;
CDISC01-701|Headache|Nervous system disorders|POSSIBLE|5
CDISC01-701|Nausea|Gastrointestinal disorders|PROBABLE|20
CDISC01-702|Headache|Nervous system disorders|NONE|8
CDISC01-702|Dizziness|Nervous system disorders|POSSIBLE|170
CDISC01-703|Nausea|Gastrointestinal disorders|DEFINITE|3
CDISC01-703|Vomiting|Gastrointestinal disorders|PROBABLE|15
CDISC01-704|Fatigue|General disorders|NONE|9
;
run;

/* Mock SDTM.EX (Exposure) -- provides VISITNUM keys for the second merge
   in ADAE.sas; visits 3, 4 and 12 line up with the AESTDY buckets above. */
data sdtm.ex;
	length usubjid $11 visitnum 8 exdose 8;
	infile datalines dlm='|';
	input usubjid $ visitnum exdose;
	datalines;
CDISC01-701|3|54
CDISC01-701|4|54
CDISC01-702|3|54
CDISC01-702|12|54
CDISC01-703|3|54
CDISC01-703|4|54
CDISC01-704|3|54
;
run;
