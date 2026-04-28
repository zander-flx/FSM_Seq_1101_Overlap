/*====================================
		SEQUENCE 1101 OVERLAPPING
======================================
DESCRIPTION:
	THIS MOORE FSM DETECTS THE
	SEQUENCE 1101 WITH 
	OVERLAPPING, ASSUMING THE 
	INPUT STREAM ARRIVES
	MSB-FIRST.
	
DESIGN ENGINEER:
	FELIXANDER B. DOLOSO

DATE:
	APRIL 28, 2026


------------------------------------*/
module seq_1101_overlap(out, clk, state, rst_n, in);
	//ports
	input 				in;
	input 				rst_n;
	input					clk;
	output reg			out;
	output reg	[2:0]	state;
	
	
	//state
	localparam [2:0]S0 = 3'b000;
	localparam [2:0]S1 = 3'b001;
	localparam [2:0]S2 = 3'b010;
	localparam [2:0]S3 = 3'b011;
	localparam [2:0]S4 = 3'b100;
	reg [2:0]pre; //present state
	reg [2:0]nxt; //next state
	wire clk;

	//input block
	always @(in,pre) begin
		case(pre)
			S0:nxt = in? S1:S0;//Shifts to S1 if in = 1
			S1:nxt = in? S2:S0;//Shifts to S2 if in = 1
			S2:nxt = in? S2:S3;//Shifts to S3 if in = 0
			S3:nxt = in? S4:S0;//Shifts to S4 if in = 1
			S4:nxt = in? S2:S0;//Shifts to S2 if in = 1
			default:nxt = S0;
		endcase //end of case
	end //end of always @(in,pre)
	
	//sequential block
	always @(posedge clk, negedge rst_n) begin
		if(!rst_n) pre = S0;
		else pre = nxt;
	end //end of always@(posedge clk, negedge rst_n)
	//output block
	always@(pre)begin
		case (pre)
			S0:begin	
					out = 0;
					state = S0;
				end //end of S0
			S1:begin	
					out = 0;
					state = S1;
				end //end of S1
			S2:begin	
					out = 0;
					state = S2;
				end //end of S2
			S3:begin	
					out = 0;
					state = S3;
				end //end of S3
			S4:begin	
					out = 1;
					state = S4;
				end //end of S4
			default:begin	
					out = 0;
					state = S0;
				end //end of default
		endcase //end of case
	 end //end of always@(pre)
endmodule