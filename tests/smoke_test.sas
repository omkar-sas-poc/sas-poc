/* Smoke test: run the program and check the row count */
%let proj_root = %sysget(HOME)/sas-poc;
%include "&proj_root/config/dev.sas";
%include "&proj_root/programs/hello.sas";

proc sql noprint;
  select count(*) into :n_rows trimmed from work.class_bmi;
quit;

%if &n_rows = 19 %then %put NOTE: SMOKE TEST PASSED (&n_rows rows, env=&env);
%else %put ERROR: SMOKE TEST FAILED (expected 19 rows, got &n_rows);