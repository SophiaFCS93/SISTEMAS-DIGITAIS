
/* COMPARADOR 1 BIT COM ENTRADAS A E B, SAIGA IGUA, MAIOR E MENOR */
/*Projeto elaborado por Sophia e João */

module comparador(HAB,A,B,ig,ma,me);

	input HAB,A,B;

	output ig, ma, me;
	
	assign ig = HAB & (A ~^ B);
	assign ma = HAB & (A & ~B);
	assign me = HAB & (~A & B);

endmodule 