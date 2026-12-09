module cla_32bit (
    input  logic [31:0] a,
    input  logic [31:0] b,
    input  logic cin,

    output logic [31:0] sum,
    output logic cout
);

    logic [3:0] P, G;
    logic [4:0] C;

    assign C[0] = cin;

    // Block carry lookahead
    assign C[1] = G[0] |
                 (P[0] & C[0]);

    assign C[2] = G[1] |
                 (P[1] & G[0]) |
                 (P[1] & P[0] & C[0]);

    assign C[3] = G[2] |
                 (P[2] & G[1]) |
                 (P[2] & P[1] & G[0]) |
                 (P[2] & P[1] & P[0] & C[0]);

    assign C[4] = G[3] |
                 (P[3] & G[2]) |
                 (P[3] & P[2] & G[1]) |
                 (P[3] & P[2] & P[1] & G[0]) |
                 (P[3] & P[2] & P[1] & P[0] & C[0]);

    // Four 8-bit CLA blocks
    genvar i;

    generate
        for (i = 0; i < 4; i++) begin : CLA_BLOCK

            cla_8bit u_cla (
                .a    (a[i*8 +: 8]),
                .b    (b[i*8 +: 8]),
                .cin  (C[i]),
                .sum  (sum[i*8 +: 8]),
                .P    (P[i]),
                .G    (G[i])
            );

        end
    endgenerate

    assign cout = C[4];

endmodule
