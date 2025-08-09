/*Aula 4 - Somador Completo de 2 bits A e B
Caio e Clara 14/09/2023*/

module aula4(A,B,Te,S,Ts);
	input A,B,Te;
	output S,Ts;

	assign S = (A^B)^Te;
	assign Ts = (B&Te)|(A&Te)|(A&B);

endmodule
