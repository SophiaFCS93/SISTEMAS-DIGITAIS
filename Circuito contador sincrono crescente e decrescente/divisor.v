//Módulo divisor elaborado para auxiliar o funcionamento do contador de dúzia
//Esse Projeto visa alterar a frequência do clock 
//Possibilitando a visualização de diferentes contagens

module divisor(novo_clock,clear,clock_50);
	input clear;//Entrada clear
	input clock_50;//Clock da placa
	output novo_clock; //Novo clock a ser usado no divisor
	
	reg [23:0]Q;
   wire clock_aux;

	assign clock_aux = clock_50;
	
	initial 
		begin
		  Q = 24'b000; //Inicializando a variável Q como 0
		end

	always @ (posedge clock_aux or negedge clear) 
		begin
			if (clear == 1'b0) 
			begin
			  Q = 24'b000;//Se clear for acionado, a variável Q vai para 0 (borda de subida do clock auxiliar ou borda de descida do clear)
			end
			
			else begin
			  Q = Q + 1;//Caso o clear não seja acionado, soma se 1 ao Q
			end
		end

	assign novo_clock = Q[23]; //Cálculo na folha: aproximadamente 2,98 Hz

endmodule
