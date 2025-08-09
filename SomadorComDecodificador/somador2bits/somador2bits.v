/*Circuito somador completo para números de 2 bits 
João Pedro e Sophia*/

module somador2bits (A,B,Te0,HEX7);
input [1:0]A,B;
input Te0;
output [6:0]HEX7;

//variaveis intermediarias
wire[1:0] Ts,S;

//chamar o modulo somador de 1 bit 2 vezes
//aula4(A,B,Te,S,Ts);

aula4(A[0],B[0],Te0,S[0],Ts[0]);
aula4(A[1],B[1],Ts[0],S[1],Ts[1]);

Decodificador(0,Ts[1],S[1],S[0],HEX7[0],HEX7[1],HEX7[2],HEX7[3],HEX7[4],HEX7[5],HEX7[6]);


endmodule
