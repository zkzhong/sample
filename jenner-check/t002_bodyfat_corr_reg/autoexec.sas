/* cap input rows for the captured run */
options obs=100;
/* small stand-in for work.BodyFat2 (same variable names as the original) */
data work.BodyFat2;
	call streaminit(11);
	do Case=1 to 40;
		Age=round(25+rand('uniform')*40);
		Weight=round(130+rand('uniform')*90,0.1);
		Height=round(62+rand('uniform')*12,0.1);
		Neck=round(32+Weight/20+rand('normal'),0.1);
		Chest=round(85+Weight/5+rand('normal')*2,0.1);
		Abdomen=round(70+Weight/4+rand('normal')*3,0.1);
		Hip=round(85+Weight/6+rand('normal')*2,0.1);
		Thigh=round(50+Weight/10+rand('normal')*2,0.1);
		Knee=round(33+Weight/30+rand('normal'),0.1);
		Ankle=round(20+Weight/60+rand('normal'),0.1);
		Biceps=round(27+Weight/30+rand('normal'),0.1);
		Forearm=round(25+Weight/50+rand('normal'),0.1);
		Wrist=round(16+Weight/80+rand('normal')*0.5,0.1);
		PctBodyFat2=round(-20+Weight/6+Abdomen/4+rand('normal')*2,0.1);
		output;
	end;
run;
