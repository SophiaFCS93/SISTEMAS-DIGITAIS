
/* COMPARADOR 1 BIT COM ENTRADAS A E B, SAIDA IGUAL, MAIOR E MENOR */
/*Projeto elaborado por Sophia e João */

module comparador(A,B,ig,ma,me); // ma é maior e me é menor e ig é igual

	input A,B; // entradas

	output ig, ma, me; //saidas
	
	//expressões booleanas
	assign ig = (A ~^ B); //A=B
	assign ma = (A & ~B); //A>B
	assign me = (~A & B); //A>C

endmodule 