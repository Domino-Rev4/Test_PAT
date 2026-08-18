/* Adapted from prod/adam/ADAE.sas (Domino-Rev4/Test_PAT) for the Jenner
   compatibility bundle. The two-stage merge (ADSL+AE, sorted, then +EX)
   and the AESTDY-driven VISITNUM derivation are byte-identical to the
   source; the %include of the platform autoexec is replaced and
   sdtm.ae / sdtm.ex / adam.adsl are supplied as small mock datasets in
   autoexec.sas. */

data adae;
	merge adam.adsl sdtm.ae (in = ae);
		by usubjid;
	if ae;
	if 1 <= aestdy < 13 then visitnum = 3;
	else if 13 <= aestdy < 161 then visitnum = 4;
	else if 162 <= aestdy then visitnum = 12;
run;

proc sort data = adae out = adae_s;
	by usubjid visitnum;
run;

data adam.adae;
	merge adae_s (in = ae) sdtm.ex;
	by usubjid visitnum;
	if ae;
run;

proc print data = adam.adae noobs;
	title "ADAE (adverse events) derived from mock SDTM.AE + SDTM.EX + ADSL";
run;
