//Prova 3 - Sophia e Clara - 07/12/2023
//Circuito contador síncrono crescente (0 até 12) e decrescente(12 até 0)


module contadorduzia(CLOCK_50,SW,HEX0,HEX1);

input [17:0]SW;
input CLOCK_50;
output[0:6] HEX0, HEX1;

reg [3:0]Q;

wire X = SW[10];//variável de controle: X=1 crescente, X=0 decrescente
wire clear = SW[0];
wire preset = SW[1];
wire novo_clock;

	initial //inicializando o Q como 0
		begin	
			Q=4'b0000;
		end
	
		//divisor(novo_clock,clear,CLOCK_50) - Chamada do divisor de frequência
		divisor(novo_clock,clear,CLOCK_50);
	

		always @ (posedge novo_clock or negedge clear or negedge preset)
	begin
		if (clear==1'b0)//Se clear for acionado, Q recebe 0
			begin 
			Q = 4'b0000;
			end
		else if (preset==1'b0)//Se preset for acionado for acionado, Q recebe 12
			begin
			Q = 4'b1100;
			end
		else if (Q==4'b1100&&X==1'b1)//Reinicia para contagem crescente
			begin
			Q = 4'b0000;
			end
		else if (Q==4'b0000&&X==1'b0)//Reinicia para contagem decrescente
			begin
			Q = 4'b1100;
			end
		else if(X==1'b1)
			begin
			Q = Q + 1;//cresce
			end
		else
			begin
			Q = Q - 1;//decresce
			end
	end
	
	//decod_case(SW, HEX0); - Chamada do decodificador
	
		decod_case(Q%10, HEX0);//Resto da divisão: unidade
		decod_case(Q/10, HEX1);//Resultado da divisão: dezena
		
	endmodule
	