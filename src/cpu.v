module cpu(input wire clk, reset);
//Single-cycle processor without data memory
wire s_inc, s_inm, we3, wez, z;
wire [2:0] op_alu;
wire [5:0] opcode;

cd camino(clk, reset, s_inc, s_inm, we3, wez, input wire [2:0] op_alu, output wire z, output wire [5:0] opcode);

endmodule
