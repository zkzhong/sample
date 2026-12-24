/* cap input rows for the captured run */
options obs=100;
/* small stand-in for work.drug (same variable names as the original) */
data work.drug;
	call streaminit(5);
	do DrugDose=1 to 4;
		do Disease=1 to 3;
			do rep=1 to 4;
				BloodP=round(120-3*DrugDose+(Disease=2)*DrugDose*2+rand('normal')*4,0.1);
				output;
			end;
		end;
	end;
	drop rep;
run;
