
// subSomaComComplemento 

module subSomaComComplemento 

// sem bit sinal
	input [3:0] a, b;
	input sel;
	output [4:0] out;
	wire [3:0] ts, ts1, s, s1;
	wire [4:0] aux;
	
	//somador(a,b,te,s,ts)
	somador2numeros1bit bloco0 (a[0], b[0]^sel, sel, s[0], ts[0]);
	somador2numeros1bit bloco1 (a[1], b[1]^sel, ts[0], s[1], ts[1]);
	somador2numeros1bit bloco2 (a[2], b[2]^sel, ts[1], s[2], ts[2]);
	somador2numeros1bit bloco3 (a[3], b[3]^sel, ts[2], s[3], ts[3]);
	
	assign aux = {ts[3], s[3], s[2], s[1], s[0]};

	//							A					,B	, 		Te,    S,      ts
	//caso o aux seja negativo, entra esse bloco
	somador2numeros1bit bloco4 (aux[0]^(~ts[3]&sel), 0, ~ts[3]&sel, s1[0], ts1[0]);
	somador2numeros1bit bloco5 (aux[1]^(~ts[3]&sel), 0, ts1[0], s1[1], ts1[1]);
	somador2numeros1bit bloco6 (aux[2]^(~ts[3]&sel), 0, ts1[1], s1[2], ts1[2]);
	somador2numeros1bit bloco7 (aux[3]^(~ts[3]&sel), 0, ts1[2], s1[3], ts1[3]);
	
	assign out = {ts[3]^~sel, s1[3], s1[2], s1[1], s1[0]};



endmodule 