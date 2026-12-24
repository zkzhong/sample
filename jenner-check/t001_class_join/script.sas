data myclass;
	set work.class;
	where age >=15;
	keep name age height weight;
run;

*add new columns   simple arithmetic operations     unnessasary macro var;

data myclass;
	set work.myclass;
	format height 4.1 weight 3.;
	%let h=height;
	whratio=weight/'&h';
	indicator='1';
	format whratio 3.1;
run;

*inner join;

data myclassforjoining;
	set work.classfit;
run;

proc sql;
	create table joinedtable as select * from myclass, myclassforjoining where 
		myclass.name=myclassforjoining.name order by name DESC;
	run;

proc contents data=work.joinedtable;
run;
