// somador2numeros1bit 

/* : Projete um circuito SOMADOR COMPLETO para 2 números (A e B) de 1 bit usando descrição em fluxo de dados
em VERILOG HDL.

Implemente o circuito usando expressões booleanas (descrição em fluxo de dados). 

Considere Te = transporte de entrada (carry in) e Ts = transporte de saída (vai um ou carry out):
*/ 

module somador2numeros1bit (A,B,Te,S,Ts)
	
	input A,b,Te;
	output S,Ts;
	
	
	assign S = (A^B)^Te;
	assign Ts =(B & Te) | (A & Te) | (A & B);


endmodule  

/* ----------- original ---------------- 
module aula4(A,B,Te,S,Ts);
	input A,B,Te;
	output S,Ts;

	assign S = (A^B)^Te;
	assign Ts = (B&Te)|(A&Te)|(A&B);

endmodule*/