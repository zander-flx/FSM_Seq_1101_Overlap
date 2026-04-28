// top level design for sequence 101
module top_seq_1101_overlap(out,state,in,clk,rst_n);
 // ports
 input        in;
 //input	     clk_in;
 input        rst_n;
 output       out;
 //output       clk_led;
 output [2:0] state;
 // nets
 input clk;

 // clock divider instance
 clk_div #(.period(3)) clk_div_inst(
 .clk_out  (clk_w),
 .clk_led  (clk_led),
 .clk_in   (clk_in)
 );
 
 // seq_101 instance
 seq_1101_overlap seq_1101_overlap_inst(
 .out      (out),
 .state    (state),
 .in       (in),
 .clk      (clk_w),
 .rst_n    (rst_n)
 );
 
 endmodule 