
// somadorSubtratorCompleto 
// M=0 >> soma
// M=1 >> subtração  
//logo, M é a chave seletora
// somador completo de 2 bits sem complemento de 2

module somadorSubtratorCompleto (M, A, B, Te, S, TS);

	input  [1:0] M, A, B, Te;
	output [1:0] S, TS;
	
	assign S = (A^B)^Te;
	assign Ts = (B & Te) | (~M & A & Te) | (~M & A & B) | (M & ~A & Te) | (M & ~A & B);

endmodule 