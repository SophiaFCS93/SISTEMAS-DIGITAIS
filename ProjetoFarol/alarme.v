//É um programa que sinaniza para o usuario se o faról esta aceso erroneamente

module alarme (F,P,C,S);
	input F,P,C;
	output S;
	
	assign S = (F & ~P & ~C) | (F & ~P & C) | (F & P & ~C);
	
endmodule
