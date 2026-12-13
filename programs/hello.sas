/* Demo program: add BMI to SASHELP.CLASS and summarise */

data work.class_bmi;
  set sashelp.class;
  bmi = round((weight * 703) / (height ** 2), 0.1);
run;

proc means data=work.class_bmi n mean maxdec=1;
  var height weight bmi;
run;

%let db_password = Secret123;