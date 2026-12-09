

module tb_alu;

    logic [31:0] a, b;
    logic [3:0] alu_ctrl;
    logic [31:0] result;
    logic zero;

    int passed = 0;
    int failed = 0;

    alu_top dut (
        .a(a),
        .b(b),
        .alu_ctrl(alu_ctrl),
        .result(result),
        .zero(zero)
    );

initial begin
  $fsdbDumpfile("alu.fsdb");
  $fsdbDumpvars(0, tb_alu);
end

    task automatic check(
        input logic [31:0] x, y,
        input logic [3:0] op
    );

        logic [31:0] expected;

        a = x;
        b = y;
        alu_ctrl = op;

        case (op)

            4'h0: expected = x + y;
            4'h1: expected = x - y;
            4'h2: expected = ($signed(x) < $signed(y));
            4'h3: expected = (x < y);

            4'h4: expected = x & y;
            4'h5: expected = x | y;
            4'h6: expected = x ^ y;

            4'h8: expected = x << y[4:0];
            4'h9: expected = x >> y[4:0];
            4'hA: expected = $signed(x) >>> y[4:0];

            default: expected = 32'b0;

        endcase

        #10;

        if ((result === expected) &&
            (zero === (expected == 0))) begin

            passed++;

        end else begin

            failed++;

            $display("FAIL: OP=%h A=%h B=%h",
                     op, x, y);

            $display("Expected=%h Actual=%h Zero=%b",
                     expected, result, zero);

        end

    endtask

    initial begin

        $dumpfile("sim/alu.vcd");
        $dumpvars(0, tb_alu);

        // Test all operations
        for (int i = 0; i < 16; i++) begin

            check(32'd25, 32'd10, i[3:0]);

            check(32'hFFFFFFFF, 32'd1, i[3:0]);

            check(32'h80000000, 32'd31, i[3:0]);

            check(32'd0, 32'd0, i[3:0]);

            check(32'h7FFFFFFF, 32'd1, i[3:0]);

            check(32'h80000000, 32'hFFFFFFFF, i[3:0]);

            check(32'd10, 32'd10, i[3:0]);

        end

        // Random verification
        repeat (1000) begin

            check($urandom, $urandom,
                  4'($urandom_range(0,15)));

        end

        $display("--------------------------------");
        $display("ALTRION ALU VERIFICATION");
        $display("--------------------------------");
        $display("Total Tests : %0d", passed + failed);
        $display("Passed      : %0d", passed);
        $display("Failed      : %0d", failed);
        $display("--------------------------------");

        if (failed != 0)
            $fatal(1, "ALU VERIFICATION FAILED");

        $display("ALU VERIFICATION SUCCESSFUL");

        $finish;

    end

endmodule
