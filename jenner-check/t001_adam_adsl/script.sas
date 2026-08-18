/* Adapted from prod/adam/ADSL.sas (Domino-Rev4/Test_PAT) for the Jenner
   compatibility bundle. Logic is byte-identical to the source DATA step;
   only the %include of the platform autoexec and the sdtm.dm libname are
   replaced -- the original reads SDTM.DM from a Domino-mounted dataset
   folder that does not exist outside the Domino platform, so this bundle
   ships a small mock SDTM.DM with the same USUBJID/ACTARM/AGE/SEX shape
   the downstream ADaM/TFL programs in this repo expect. */

data adam.adsl;
	set sdtm.dm;
run;

proc print data = adam.adsl noobs;
	title "ADSL (subject-level) derived from mock SDTM.DM";
run;
