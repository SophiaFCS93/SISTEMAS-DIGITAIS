
/* Objetivo: Implementar, usando descrição por fluxo de dados em Verilog HDL, um circuito digital decodificador de
código BCD para display de 7-segmentos. 

 No display deve aparecer os seguintes caracteres: 0 1 2 3 4 5 6 7 8 */

module circuitoDecodificador ( A, B, C, D, a , b, c, d, e, f, g)
	
	// 0 PARA LED DESLIGADO E 1 PARA LED LIGADO, AO CONTRARIO DO PROGRAMA ORIGINAL
	input A, B, C, D;
	output a , b, c, d, e, f, g; 

	assign a = (^A & C) | (~A & B & D) | (A & ~B & ~C) | (~B & ~C & ~D);
	assign b = (~A & ~B)| (~A & c & D) | (A & ~B & ~C) | (~A & ~C & ~D);
	assign c = A | B | (~A & ~C) | (~A & D);
	assign d = A | (C & ~D) | (~A & ~B & C) | (~B & ~C & ~D) | (B & ~C & D); 
	assign e = C & ~D) | (A & ~C & ~D) | (~B & ~C & ~D);
	assign f = A | (~C & ~D) | (~A & B & ~C) | (B & C & ~D);
	assign g = A | (C & ~D) | (B & ~C) | (~A & ~B & C);
	
endmodule  

/* ---- PROGRAMA ORIGINAL COM LED QUE ACENDE NO 0 

module Decodificador(A,B,C,D,a,b,c,d,e,f,g);
	input A, B, C, D;
	output a, b, c, d, e, f, g;
	
	assign a = (B&~C&~D)|(~A&~B&~C&D);
	assign b =(B&~C&D)|(B&C&~D);
	assign c =(~B&C&~D);
	assign d =(~A&~B&~C&D)|(B&~C&~D)|(B&C&D);
	assign e =(D)|(B&~C);
	assign f =(C&D)|(~A&~B&D)|(~A&~B&C);
	assign g =(~A&~B&~C)|(B&C&D);

endmodule */