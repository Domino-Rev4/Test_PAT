/* cap input rows for the captured run */
options obs=100;

libname adam (work);
libname metadata (work);

%let __prog_name = t_pop;

/* Mock ADaM.ADSL -- ACTARM values match the CDISC pilot-study treatment
   arms t_pop.sas keys its Placebo / Xanomeline Low Dose / Xanomeline
   High Dose columns off. AGE spans several of the six age bands the
   script buckets subjects into (<60, 60-64, 65-69, 70-74, 75-79, 80+). */
data adam.adsl;
	length usubjid $11 actarm $20 sex $1;
	infile datalines dlm='|';
	input usubjid $ actarm $ age sex $;
	datalines;
CDISC01-701|Placebo|58|F
CDISC01-702|Placebo|63|M
CDISC01-703|Placebo|81|F
CDISC01-704|Xanomeline Low Dose|61|M
CDISC01-705|Xanomeline Low Dose|67|F
CDISC01-706|Xanomeline Low Dose|72|M
CDISC01-707|Xanomeline High Dose|59|F
CDISC01-708|Xanomeline High Dose|69|M
CDISC01-709|Xanomeline High Dose|77|F
;
run;

/* Repo's own share/macros/tfl_metadata.sas, unmodified -- normally
   reachable via SASAUTOS (domino.sas sets sasautos=(&__WORKING_DIR./
   share/macros, ...)); inlined here since Jenner runs a single script. */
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

/* Mock METADATA.t_pop -- stands in for the row of TFL_Metadata.xlsx
   (imported by import_metadata.sas) that this table's title/footnote
   text is normally sourced from. */
data metadata.t_pop;
	length DisplayName $40 DisplayTitle $60 Title1 $60
	       Footer1 $60 Footer2 $60 Footer3 $60;
	DisplayName  = "t_pop";
	DisplayTitle = "Summary of Populations";
	Title1       = "All Randomized Subjects";
	Footer1      = "Percentages are based on the number of subjects in each treatment group.";
	Footer2      = "Age group is derived from age at screening.";
	Footer3      = "Source: ADSL";
	output;
run;
