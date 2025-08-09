
//comparador de quatro bits executado por João Pedro Santos e Sophia. //
// Utilizou-se parte do projeto anterior de 1 bit.

/*Implementar, usando Verilog HDL, um circuito digital que faça a comparação da magnitude de dois números de 4 bits 
usando ESTRUTURA HIERÁRQUICA. O circuito deve apenas sinalizar (com níveis lógicos) se o número A é maior ou menor 
ou igual a B, e não o resultado bit-a-bit da comparação.*/

module comparadorquatrobits(A,B,igual,maior,menor);
	
	input [3:0]A,B;//entradas // criação de um vetor // se é de 4 bits, tamanho é [3:0], 4 bits
	
	output igual,maior,menor; //saidas // vai ser um 1 bit apenas


	wire [3:0] aux_ig, aux_ma, aux_me; //variaveis intermediarias
	//para comparação entre os bits
	//o usuario nao tem acesso
	//são do tipo wire e tem 4 bits


	//module comparador(HAB,A,B,ig,ma,me);
	// chama o módulo do projeto "comparador" 4x
	comparador BLOCO3 (1,A[3], B[3], aux_ig[3], aux_ma[3], aux_me[3]);
	comparador BLOCO2 (aux_ig[3],A[2], B[2], aux_ig[2], aux_ma[2], aux_me[2]);
	comparador BLOCO1 (aux_ig[2],A[1], B[1], aux_ig[1], aux_ma[1], aux_me[1]);
	comparador BLOCO0 (aux_ig[1],A[0], B[0], aux_ig[0], aux_ma[0], aux_me[0]);

	assign maior = | aux_ma;
	assign menor = | aux_me;
	assign igual = & aux_ig;



endmodule 