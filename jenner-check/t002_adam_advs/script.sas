/* Adapted from prod/adam/ADVS.sas (Domino-Rev4/Test_PAT) for the Jenner
   compatibility bundle. Merge logic is byte-identical to the source; the
   %include of the platform autoexec is replaced and sdtm.vs / adam.adsl
   are supplied as small mock datasets in autoexec.sas since the originals
   live on a Domino-mounted volume outside this repo. */

data adam.advs;
	merge adam.adsl sdtm.vs (in = v);
		by usubjid;
	if v;
run;

proc print data = adam.advs noobs;
	title "ADVS (vital signs) derived from mock SDTM.VS + ADSL";
run;
