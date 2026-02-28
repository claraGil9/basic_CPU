module cd(input wire clk, reset, s_inc, s_inm, we3, wez, input wire [2:0] op_alu, output wire z, output wire [5:0] opcode);
    //Data path for a single instruction per cycle execution
    wire [15:0] instruction;
    wire [9:0] pc_dir, adder_out, pc_mux_out;
    wire [9:0] in_sum_10b = 10'b0000000001;
    wire [7:0] rd1, rd2, wd3, y;
    wire zalu;

    regfile gpr(clk, we3, instruction[11:8], instruction[7:4], instruction[3:0], wd3, rd1, rd2);
    alu monocycle_alu(rd1, rd2, op_alu, y, zalu);
    mux2 #(8) alu_mux(y, instruction[11:4], s_inm, wd3);
    ffd ffz(clk, reset, zalu, wez, z);

    sum pc_adder(in_sum_10b, pc_dir, adder_out);
    mux2 #(10) pc_mux(instruction[9:0], adder_out, s_inc, pc_mux_out);
    registro #(10) pc(clk, reset, pc_mux_out, pc_dir);
    memprog memory(clk, pc_dir, instruction);

    assign opcode = instruction[15:10];

endmodule
