
// 5 em binário : 3'b101

module circuitoDecodificador (SW, HEX1);
	input [17:14] SW;
	output reg [0:6]HEX1 ;

	//variaveis intermediarias
	wire [3:0 A = SW] [17:14];
	
	always@(A)
		begin	
			case (A)
			//saida dos 7 segmentos abcdefg
			4'b0000 : HEX1 = 7'b0000001; // o apagado e 1 acesso display a 0
			4'b0001 : HEX1 = 7'b1001111; //display b 1
			4'b0010 : HEX1 = 7'b0010010; //display c 2
			4'b0011 : HEX1 = 7'b0000110; //3
			4'b0011 : HEX1 = 7'b1001100;//4
			4'b0011 : HEX1 = 7'b0100100; //5
			4'b0011 : HEX1 = 7'b0101110;
			4'b0011 : HEX1 = 7'b
			
			
			
			default : HEX1 = 7'b0110111;
			
			endcase 
		end
		//final do bloco always
			


endmodule