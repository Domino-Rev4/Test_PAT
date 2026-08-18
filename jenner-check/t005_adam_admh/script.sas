/* Adapted from prod/adam/ADMH.sas (Domino-Rev4/Test_PAT) for the Jenner
   compatibility bundle. Merge logic is byte-identical to the source; the
   %include of the platform autoexec is replaced and sdtm.mh / adam.adsl
   are supplied as small mock datasets in autoexec.sas. */

data adam.admh;
	merge adam.adsl sdtm.mh (in = mh);
	by usubjid;
	if mh;
run;

proc print data = adam.admh noobs;
	title "ADMH (medical history) derived from mock SDTM.MH + ADSL";
run;
