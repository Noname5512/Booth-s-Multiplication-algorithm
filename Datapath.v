// addsub = 0 subtraction and addsub =1 addition

module boothdatapath (
    lda,ldq,clra,clrq,shfta,shftq,clrff,addsub,ldm,decr,ldcnt,data_in,clk,qm1,eqz
);
    input lda,ldq,ldm,clra,clrq,ldcnt,clrff,shfta,shftq,decr,addsub,clk;
    input [15:0] data_in;
    output qm1,eqz;
    wire [15:0] A,M,Q,Z;
    wire [4:0] count;

    assign eqz = ~|count;

    shiftreg Areg (lda,clra,shfta,A[15],Z,A,clk);
    shiftreg Qreg (ldq,clrq,shftq,A[0],data_in,Q,clk);
    dff Qm1 (clk,clrff,qm1,Q[0]);
    PIPO Mreg (clk,ldm,data_in,M);
    ALU AddSub (A,M,Z,addsub);
    counter Count (clk,ldcnt,decr,count);
endmodule

module shiftreg (
    ld,clr,shft,sid,datain,dataout,clk
);
    input ld,clr,shft,sid,clk;
    input [15:0] datain;
    output reg [15:0] dataout;

    always @(posedge clk ) begin
        if (clr) begin
            dataout <= 0;
        end
        else if (ld) begin
            dataout <= datain;
        end
        else if (shft) begin
            dataout <= {sid,dataout[15:1]};
        end
    end

endmodule

module dff (
    clk,clrff,out,sid
);
    input clk,clrff,sid;
    output reg out;
    always @(posedge clk) begin
        if (clrff) begin
            out <= 0;
        end
        else out <= sid;
    end

endmodule

module PIPO (
    clk,ld,datain,dataout
);
    input clk , ld;
    input [15:0] datain;
    output reg [15:0] dataout;
    always @(posedge clk) begin
        if (ld) begin 
            dataout <= datain;
        end
    end    
endmodule

module ALU (
    in1,in2,out,addsub
);
    input addsub;
    input [15:0] in1 ,in2;
    output reg [15:0] out ;
    always @(*) begin
        if(addsub == 0) begin
            out = in1 - in2 ;
        end
        else out = in1 + in2;
    end
    
endmodule

module counter (
    clk,ld,decr,count
);
    input clk ,ld ,decr;
    output reg [4:0] count;
    always @(posedge clk) begin
        if (ld) begin
            count <= 5'b10000;
        end
        else if (decr) count <= count -1;
    end
endmodule
