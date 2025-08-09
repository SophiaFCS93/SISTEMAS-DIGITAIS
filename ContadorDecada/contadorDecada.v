//PROJETO ELABORADO POR SOPHIA E EDUARDO DURANTE A MONITORIA DE SD NO DIA 01/12/2023
//O PROJETO CONSISTE NA ELABORAÇÃO DE UM CONTADOR DE DECÁDA - 0 A 9

//Este contador deve usar um clock com frequência abaixo de 5 Hz que é igual a um período de 0,2 s.
//o divisor passado pela professora já está abaixo de 5 HZ

module contadorDecada(HEX0,HEX1,SW,CLOCK_50);
	  
	output [0:6] HEX0, HEX1;  //chaves de saida
   input [17:0] SW; //chaves de entrada
  	input CLOCK_50; // 50 mega HZ
	
 	wire  novo_clock;
   wire  reset;
	
	reg [3:0] Q;
	
	assign reset = SW[10];	
	
	initial 
	   begin
	     Q = 4'b0000;
	   end

divisor ANA(novo_clock,reset,CLOCK_50);


always @ (posedge novo_clock or negedge reset) 
begin
   if (reset == 1'b0)   begin //se reset = 0, zera tudo
     Q = 4'b0000;
   end
   
	else begin //primeiro else
   		if(Q == 4'b1010) begin //se reset = 10, zera tudo
			Q = 4'b0000;
			end
		  
		  else begin
			Q = Q + 1; //se reset diferente de 0 e Q diferente de 10, continua a contagem
			end
		  
	 end //fecha o primeiro else
	 
	 
	 
end // fecha o always

decodificador BLOCO1 (Q%10,HEX0); //unidade é o mais a direita da placa
//usar o Q%10 me dará a parte da unidade (resto da divisao)

decodificador BLOCO2(Q/10, HEX1);// dezena
//a divisao me dará a parte da dezena



endmodule