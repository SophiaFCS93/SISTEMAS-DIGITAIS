
/*  Implementar usando estrutura hierárquica em Verilog HDL um circuito SOMADOR COMPLETO para a
adição de números de 4 bits: A3 A2 A1 A0 e B3 B2 B1 B0, positivos.

Atenção:
✓ o USUÁRIO só poderá entrar com números de 4 bits sem bit de sinal (o PROJETISTA pode usar quantos bits
quiser dentro do projeto). Logo, os port input A e B só poderão ser de 4 bits.
✓ O USUÁRIO terá acesso a uma “Te0” de apenas 1 bit
✓ O resultado não pode ter overflow aritmético
✓ O resultado da soma deve aparecer nos Displays de 7 segmentos (1 display para a dezena e 1 display para
a unidade)

PASSOS: 
1) usar o somador completo de 1bit
2) usar o decofidicador 
3) criar o somador de 4 bits 
*/

module somador4bits ( A, B)

	input [3:0] A,B;
	input Te0; //carry in
	
	output [6:0] saida1, saida 1;
	
	wire [5:0] Ts, S ; // soma e carry out
	wire resultado;
	
	assign chamar o modulo somador de 1 bit 6 vezes
	//chamada do projeto somador2numeros1bit (A,B,Te,S,Ts)
	somador2numeros1bit bloco0  (A[0],B[0],Te,S[0],Ts[0]);
	somador2numeros1bit bloco1  (A[1],B[1],Ts[0],S[1],Ts[1]);
	somador2numeros1bit bloco2  (A[2],B[2],Ts[1],S[2],Ts[2]);
	somador2numeros1bit bloco3  (A[3],B[3],Ts[2],S[3],Ts[3]);
	somador2numeros1bit bloco4  (A[4],B[4],Ts[3],S[4],Ts[4]);
	somador2numeros1bit bloco5  (0,0,Ts[4],S[5],Ts[5]);//não tem numero pra somar, apenas transporte de saida e saida
	
	assign resultado = {Ts[3],S[3],S[2],S[1],S[0]};
	
	wire [3:0] dezena, unidade;
	assign dezena = resultado/10;
	assign unidade = resultado%10; 
	
	//Chamar o decodificador 2x vezes: referente a dezena e a unidade;
	//chamada do projeto circuitoDecodificador ( A, B, C, D, a , b, c, d, e, f, g)
	circuitoDecodificador bloco6(unidade[3],unidade[2],unidade[1],unidade[0],saida1[0],saida1[1],saida1[2],saida1[3],saida1[4],saida1[5],saida1[6]);
	circuitoDecodificador bloco7(dezena[3],dezena[2],dezena[1],dezena[0],saida2[0],saida2[1],saida2[2],saida2[3],saida2[4],saida2[5],saida2[6]);
	
	
endmodule  


/*module somador4bitscorrigido(A,B,Te0, saida1,saida2);
	input [3:0]A,B;
	input Te0; //transporte de entrada CARRY IN. Vai indicar que é uma soma ou subtração
	output [6:0]saida1; // saida de 7 bits pois sao 7 segmentos
	output [6:0]saida2; // saida de 7 bits pois sao 7 segmentos
	
	//variaveis intermediarias
	wire [5:0]Ts,S;
	
	//chamar o modulo somador de 1 bit 6 vezes
	//sintaxe: nome do somador - bloco - variaveis
	aula4 bloco0 (A[0],B[0],Te0,S[0],Ts[0]);
	aula4 bloco1 (A[1],B[1],Ts[0],S[1],Ts[1]);
	aula4 bloco2 (A[2],B[2],Ts[1],S[2],Ts[2]);
	aula4 bloco3 (A[3],B[3],Ts[2],S[3],Ts[3]);
	aula4 bloco4 (0,0,Ts[3],S[4],Ts[4]);
	aula4 bloco5 (0,0,Ts[4],S[5],Ts[5]);

	wire [4:0] resultado;
	assign resultado = {Ts[3],S[3],S[2],S[1],S[0]}; //concatenação: usar chaves
	//momento de guardar o resultado da soma
	
	//Criando as variáveis para guardar os valores da dezena e da unidade 
	//Seguir o exemplo da aula e dividir o resultado para cada display de 7 segmentos;
	//o resultado vai ser a dezena
	//o resto vai ser o resultado
	wire [3:0] dezena, unidade;
	assign dezena = resultado/10;
	assign unidade = resultado%10; 
	
	//Chamar o decodificador 2x vezes: referente a dezena e a unidade;
	decodificador bloco6(unidade[3],unidade[2],unidade[1],unidade[0],saida1[0],saida1[1],saida1[2],saida1[3],saida1[4],saida1[5],saida1[6]);
	decodificador bloco7(dezena[3],dezena[2],dezena[1],dezena[0],saida2[0],saida2[1],saida2[2],saida2[3],saida2[4],saida2[5],saida2[6]);

endmodule */ 