/* cap input rows for the captured run */
options obs=100;

libname adam (work);
libname metadata (work);

%let __prog_name = t_vscat;

/* Mock ADaM.ADVS -- VISITNUM > 2 is "post-baseline" (t_vscat.sas filters
   avisitn > 2); values span the script's own high/low criteria bands:
   SYSBP <90 / >140, DIABP <60 / >90, PULSE <60 / >100 beats/min. VSTEST
   is the full test name SDTM.VS carries alongside VSTESTCD -- t_vscat.sas
   renames it to PARAM even though this table only reads PARAMCD. */
data adam.advs;
	length usubjid $11 actarm $20 visitnum 8 vstestcd $8 vstest $20 vsstresn 8;
	infile datalines dlm='|';
	input usubjid $ actarm $ visitnum vstestcd $ vstest $ vsstresn;
	datalines;
CDISC01-701|Placebo|3|SYSBP|Systolic BP|145
CDISC01-701|Placebo|3|DIABP|Diastolic BP|92
CDISC01-701|Placebo|3|PULSE|Pulse Rate|58
CDISC01-702|Placebo|3|SYSBP|Systolic BP|122
CDISC01-702|Placebo|3|DIABP|Diastolic BP|78
CDISC01-702|Placebo|3|PULSE|Pulse Rate|70
CDISC01-703|Xanomeline Low Dose|3|SYSBP|Systolic BP|88
CDISC01-703|Xanomeline Low Dose|3|DIABP|Diastolic BP|55
CDISC01-703|Xanomeline Low Dose|3|PULSE|Pulse Rate|110
CDISC01-704|Xanomeline Low Dose|3|SYSBP|Systolic BP|119
CDISC01-704|Xanomeline Low Dose|3|DIABP|Diastolic BP|77
CDISC01-704|Xanomeline Low Dose|3|PULSE|Pulse Rate|64
CDISC01-705|Xanomeline High Dose|3|SYSBP|Systolic BP|150
CDISC01-705|Xanomeline High Dose|3|DIABP|Diastolic BP|95
CDISC01-705|Xanomeline High Dose|3|PULSE|Pulse Rate|62
CDISC01-706|Xanomeline High Dose|3|SYSBP|Systolic BP|112
CDISC01-706|Xanomeline High Dose|3|DIABP|Diastolic BP|70
CDISC01-706|Xanomeline High Dose|3|PULSE|Pulse Rate|68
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

/* Mock METADATA.t_vscat -- stands in for the TFL_Metadata.xlsx row this
   table's title/footnote text is normally sourced from. */
data metadata.t_vscat;
	length DisplayName $40 DisplayTitle $60 Title1 $60
	       Footer1 $60 Footer2 $60 Footer3 $60;
	DisplayName  = "t_vscat";
	DisplayTitle = "Categorical Summary of Vital Signs";
	Title1       = "Post-Baseline Values Meeting Criteria of Interest";
	Footer1      = "Criteria: SYSBP <90/>140 mmHg, DIABP <60/>90 mmHg, Pulse <60/>100 beats/min.";
	Footer2      = "Percentages are based on subjects with post-baseline results.";
	Footer3      = "Source: ADVS";
	output;
run;
