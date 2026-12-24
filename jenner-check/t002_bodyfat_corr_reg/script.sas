%let interval=Age Weight Height Neck Chest Abdomen Hip 
              Thigh Knee Ankle Biceps Forearm Wrist;
ods graphics / reset=all imagemap;

proc corr data=work.BodyFat2 plots(only)=scatter(nvar=all ellipse=none);
	var &interval;
	with PctBodyFat2;
	id Case;
	title "Correlations and Scatter Plots";
run;

%let interval=Biceps Forearm Wrist;
ods graphics / reset=all imagemap;
ods select scatterplot;

proc corr data=work.BodyFat2 plots(only)=scatter(nvar=all ellipse=none);
	var &interval;
	with PctBodyFat2;
	id Case;
	title "Correlations and Scatter Plots";
run;

proc reg data=work.bodyfat2;
	model PctBodyFat2=weight;
	run;
