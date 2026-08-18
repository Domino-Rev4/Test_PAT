/* cap input rows for the captured run */
options obs=100;

libname adam (work);
libname metadata (work);

%let __prog_name = t_ae_rel;

/* Mock ADaM.ADSL -- treatment arms match the CDISC pilot-study naming
   this table groups columns by (Placebo / Xanomeline Low/High Dose). */
data adam.adsl;
	length usubjid $11 actarm $20;
	infile datalines dlm='|';
	input usubjid $ actarm $;
	datalines;
CDISC01-701|Placebo
CDISC01-702|Placebo
CDISC01-703|Xanomeline Low Dose
CDISC01-704|Xanomeline Low Dose
CDISC01-705|Xanomeline High Dose
CDISC01-706|Xanomeline High Dose
;
run;

/* Mock ADaM.ADAE -- AEREL drives the Related/Not Related grouping
   (POSSIBLE/PROBABLE/DEFINITE -> Related, anything else -> Not Related);
   AESOC/AEDECOD are the System Organ Class / Preferred Term the table
   is ranked and indented by. ACTARM is carried on ADAE the same way
   ADAE.sas produces it upstream (merged in from ADSL by USUBJID) --
   t_ae_rel.sas's "data teae" step renames it to TRTA. */
data adam.adae;
	length usubjid $11 actarm $20 aesoc $30 aedecod $30 aerel $10;
	infile datalines dlm='|';
	input usubjid $ actarm $ aesoc $ aedecod $ aerel $;
	datalines;
CDISC01-701|Placebo|Nervous_system_disorders|Headache|POSSIBLE
CDISC01-701|Placebo|Gastrointestinal_disorders|Nausea|MILD
CDISC01-702|Placebo|Nervous_system_disorders|Headache|NONE
CDISC01-703|Xanomeline Low Dose|Nervous_system_disorders|Dizziness|PROBABLE
CDISC01-703|Xanomeline Low Dose|Gastrointestinal_disorders|Vomiting|POSSIBLE
CDISC01-704|Xanomeline Low Dose|Gastrointestinal_disorders|Nausea|DEFINITE
CDISC01-705|Xanomeline High Dose|Nervous_system_disorders|Headache|POSSIBLE
CDISC01-705|Xanomeline High Dose|Nervous_system_disorders|Dizziness|PROBABLE
CDISC01-706|Xanomeline High Dose|Gastrointestinal_disorders|Vomiting|NONE
;
run;

/* Repo's own share/macros/tfl_metadata.sas, unmodified. */
%macro tfl_metadata();
	data metadata;
		set metadata.&__prog_name.;
	run;

	** create macro variables for all variable names;
	data _null_;
		set metadata;

		* numeric variables;
		array xxx{*} _numeric_;
		do i =1 to dim(xxx);
			call symput(vname(xxx[i]),xxx[i]);
		end;

		* character variables;
		array yyy{*} $ _character_;
		do i =1 to dim(yyy);
			call symput(vname(yyy[i]),yyy[i]);
		end;
	run;
%mend;

/* Mock METADATA.t_ae_rel -- stands in for the TFL_Metadata.xlsx row this
   table's title/footnote text is normally sourced from (5 footnotes,
   matching the 5 footnote statements in prod/tfl/t_ae_rel.sas). */
data metadata.t_ae_rel;
	length DisplayName $40 DisplayTitle $60 Title1 $70
	       Footer1 $70 Footer2 $70 Footer3 $70 Footer4 $70 Footer5 $70;
	DisplayName  = "t_ae_rel";
	DisplayTitle = "Treatment Emergent Adverse Events by Relationship";
	Title1       = "System Organ Class and Preferred Term";
	Footer1      = "TEAE = Treatment Emergent Adverse Event.";
	Footer2      = "Related includes events assessed as Possible, Probable, or Definite.";
	Footer3      = "Subjects are counted once per SOC and once per Preferred Term.";
	Footer4      = "Percentages are based on the number of subjects in each treatment group.";
	Footer5      = "Source: ADAE";
	output;
run;
