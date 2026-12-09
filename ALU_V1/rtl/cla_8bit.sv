module cla_8bit (
    input  logic [7:0] a,
    input  logic [7:0] b,
    input  logic cin,

    output logic [7:0] sum,
    output logic P,
    output logic G
);

    logic [7:0] p, g;
    logic [7:0] p1, g1;
    logic [7:0] p2, g2;
    logic [7:0] p3, g3;
    logic [8:0] c;

    // Propagate and generate
    assign p = a ^ b;
    assign g = a & b;

    // Prefix level 1
    assign p1 = p & {p[6:0], 1'b1};
    assign g1 = g | (p & {g[6:0], 1'b0});

    // Prefix level 2
    assign p2 = p1 & {p1[5:0], 2'b11};
    assign g2 = g1 | (p1 & {g1[5:0], 2'b00});

    // Prefix level 3
    assign p3 = p2 & {p2[3:0], 4'b1111};
    assign g3 = g2 | (p2 & {g2[3:0], 4'b0000});

    // Group propagate and generate
    assign P = p3[7];
    assign G = g3[7];

    // Carry calculation
    assign c[0] = cin;
    assign c[8:1] = g3 | (p3 & {8{cin}});

    // Sum calculation
    assign sum = p ^ c[7:0];

endmodule
