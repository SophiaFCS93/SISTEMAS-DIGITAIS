
// MUX 
/*Implementar, usando Verilog HDL , um circuito digital que funcione como uma chave seletora digital
(Multiplexador - MUX).

-----------------Implementação do módulo MUX de 2 canais (MUX 2:1)*/

module MUX (sel, saida, I0, I1);
	
	input sel, I0, I1;
	output saida;
	
	assign saida =(~sel & I0) | (sel & I1);
	
endmodule 