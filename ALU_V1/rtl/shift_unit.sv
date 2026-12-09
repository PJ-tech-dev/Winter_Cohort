module shift_unit (
    input  logic [31:0] a,
    input  logic [4:0] shamt,
    input  logic [1:0] op,

    output logic [31:0] result
);

    logic left_shift;
    logic arithmetic_shift;

    logic [31:0] shift_in;
    logic [32:0] shift_ext;
    logic [32:0] shift_out;
    logic [31:0] shift_result;

    // Bit reversal function
    function automatic logic [31:0] reverse_bits(
        input logic [31:0] data
    );

        for (int i = 0; i < 32; i++)
            reverse_bits[i] = data[31-i];

    endfunction

    // Operation decoding
    assign left_shift = (op == 2'b00);

    assign arithmetic_shift = (op == 2'b10);

    // Select normal or reversed input
    assign shift_in = left_shift ?
                      reverse_bits(a) : a;

    // Sign extension
    assign shift_ext = {
        arithmetic_shift & a[31],
        shift_in
    };

    // Common right barrel shifter
    assign shift_out =
        $signed(shift_ext) >>> shamt;

    // Reverse output for left shift
    assign shift_result = left_shift ?
                          reverse_bits(shift_out[31:0]) :
                          shift_out[31:0];

    // Reserved operation handling
    assign result = (op == 2'b11) ?
                    32'b0 : shift_result;

endmodule
