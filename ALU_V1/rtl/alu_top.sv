module alu_top (
    input  logic [31:0] a,
    input  logic [31:0] b,
    input  logic [3:0] alu_ctrl,

    output logic [31:0] result,
    output logic zero
);

    logic [31:0] arithmetic_result;
    logic [31:0] logic_result;
    logic [31:0] shift_result;

    // Arithmetic group
    arithmetic_unit u_arithmetic (
        .a      (a),
        .b      (b),
        .op     (alu_ctrl[1:0]),
        .result (arithmetic_result)
    );

    // Logical group
    logic_unit u_logic (
        .a      (a),
        .b      (b),
        .op     (alu_ctrl[1:0]),
        .result (logic_result)
    );

    // Shift group
    shift_unit u_shift (
        .a      (a),
        .shamt  (b[4:0]),
        .op     (alu_ctrl[1:0]),
        .result (shift_result)
    );

    // Hierarchical result selection
    always_comb begin

        case (alu_ctrl[3:2])

            2'b00: result = arithmetic_result;

            2'b01: result = logic_result;

            2'b10: result = shift_result;

            default: result = 32'b0;

        endcase

    end

    // Zero flag
    assign zero = ~|result;

endmodule
