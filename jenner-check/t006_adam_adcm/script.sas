/* Adapted from prod/adam/ADCM.sas (Domino-Rev4/Test_PAT) for the Jenner
   compatibility bundle. Merge logic is byte-identical to the source; the
   %include of the platform autoexec is replaced and sdtm.cm / adam.adsl
   are supplied as small mock datasets in autoexec.sas. */

data adam.adcm;
	merge adam.adsl sdtm.cm (in = cm);
	by usubjid;
	if cm;
run;

proc print data = adam.adcm noobs;
	title "ADCM (concomitant medications) derived from mock SDTM.CM + ADSL";
run;
