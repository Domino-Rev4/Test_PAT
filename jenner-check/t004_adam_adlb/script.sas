/* Adapted from prod/adam/ADLB.sas (Domino-Rev4/Test_PAT) for the Jenner
   compatibility bundle. Merge logic is byte-identical to the source; the
   %include of the platform autoexec is replaced and sdtm.lb / adam.adsl
   are supplied as small mock datasets in autoexec.sas. */

data adam.adlb;
	merge adam.adsl sdtm.lb (in = lb);
	by usubjid;
	if lb;
run;

proc print data = adam.adlb noobs;
	title "ADLB (labs) derived from mock SDTM.LB + ADSL";
run;
