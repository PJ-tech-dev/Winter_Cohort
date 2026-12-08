module regfile (
    input  logic        clk,
    input  logic        write_en,
    input  logic [4:0]  rs1,
    input  logic [4:0]  rs2,
    input  logic [4:0]  rd,
    input  logic [31:0] wd,
    output logic [31:0] rd1,
    output logic [31:0] rd2
);

    logic [31:0] registers [1:31];

    always_ff @(posedge clk) begin
        if (write_en && rd != 5'd0)
            registers[rd] <= wd;
    end

    always_comb begin
        rd1 = (rs1 == 5'd0) ? 32'd0 : registers[rs1];
        rd2 = (rs2 == 5'd0) ? 32'd0 : registers[rs2];
    end

endmodule
