// cabecalho 

module decod_case(SW, HEX0);
input   [17:14] SW; // entradas ABCD
output reg [0:6] HEX0; // saidas 7-seg a b c d e f g

always@(SW[17:14])
begin
      case(SW[17:14])
         // ABCD :                         abcdefg
    	  4'b0000 : HEX0[0:6] = 7'b0000001;
	    
		 4'b0001 : HEX0[0:6] = 7'b1001111; // caracter 1

		 4'b0010 : HEX0[0:6] = 7'b0010010; // caracter 2
		 	 
		 4'b0011 : HEX0[0:6] = 7'b0000110; // caracter 3
		 
		 4'b0100 : HEX0[0:6] = 7'b1001100; // caracter 4
		 
	 	 4'b0101 : HEX0[0:6] = 7'b0100100; // caracter 50100100
		 
		 4'b0110 : HEX0[0:6] = 7'b0100000; // caracter 6
		 
	 	 4'b0111 : HEX0[0:6] = 7'b0001111; // caracter 7
		 
		 4'b1000 : HEX0[0:6] = 7'b0000000; // caracter 8
		 
		 4'b1001 : HEX0[0:6] = 7'b0000100; // caracter 9
		 
		 default   : HEX0[0:6] = 7'b1111111; 
		 
		endcase
end

endmodule
