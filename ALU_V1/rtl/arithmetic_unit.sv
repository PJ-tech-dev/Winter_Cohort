module arithmetic_unit (
    input  logic [31:0] a,
    input  logic [31:0] b,
    input  logic [1:0] op,

    output logic [31:0] result
);

    logic sub;
    logic [31:0] b_mod;
    logic [31:0] sum;
    logic cout;
    logic slt, sltu;

    // ADD = 00
    // SUB = 01
    // SLT = 10
    // SLTU = 11

    assign sub = |op;

    // Two's complement selection
    assign b_mod = b ^ {32{sub}};

    // Shared arithmetic hardware
    cla_32bit u_adder (
        .a    (a),
        .b    (b_mod),
        .cin  (sub),
        .sum  (sum),
        .cout (cout)
    );

    // Signed comparison
    assign slt = (a[31] != b[31]) ?
                 a[31] : sum[31];

    // Unsigned comparison
    assign sltu = ~cout;

    always_comb begin

        case (op)

            2'b00: result = sum;
            2'b01: result = sum;
            2'b10: result = {31'b0, slt};
            2'b11: result = {31'b0, sltu};

            default: result = 32'b0;

        endcase

    end

endmodule
