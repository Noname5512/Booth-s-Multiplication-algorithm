module tb_booth;

    reg clk, start;
    reg [15:0] data_in;
    wire lda, ldq, clra, clrq, shfta, shftq, clrff, addsub, ldm, decr, ldcnt, done;
    wire qm1, eqz;

    boothdatapath dp (
        lda, ldq, clra, clrq, shfta, shftq, clrff, addsub, ldm, decr, ldcnt, data_in, clk, qm1, eqz
    );

    Controller ctrl (
        lda, ldq, clra, clrq, shfta, shftq, clrff, addsub, ldm, decr, start, done, ldcnt, clk, qm1, eqz, dp.Q[0]
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        $dumpfile("booth.vcd");
        $dumpvars(0, tb_booth);

        // Initialize state
        ctrl.state = 3'b000;
        start = 0;
        data_in = 16'd0;
        #10;

        // Start multiplication: 13 * -7
        start = 1;
        #10;
        start = 0;

        // s1: load M (multiplicand)
        data_in = 16'sd13;
        #10;

        // s2: load Q (multiplier)
        data_in = -16'sd7;
        #10;

        // Wait for done
        wait(done == 1);
        #10;
        $display("M = 13, Q = -7 -> Product (A,Q) = %0d", $signed({dp.A, dp.Q}));

        #20 $finish;
    end

endmodule