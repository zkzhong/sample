	*2-WAY ANOVA with cross-effect;
	ods graphics on;

proc glm data=work.drug plots(only)=intplot;
	class DrugDose Disease;
	model BloodP=DrugDose|Disease;
	lsmeans DrugDose*Disease;
	run;
quit;

ods graphics on;

proc glm data=work.drug plots(only)=intplot;
	class DrugDose Disease;
	model BloodP=DrugDose|Disease;
	lsmeans DrugDose*Disease / diff slice=Disease;

	/* Does this disease has a cross effect at all? */
	run;
quit;
