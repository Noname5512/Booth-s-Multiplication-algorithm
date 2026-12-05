module Controller (
    lda,ldq,clra,clrq,shfta,shftq,clrff,addsub,ldm,decr,start,done,ldcnt,clk,qm1,eqz,q0
);
    input clk,q0,qm1,start,eqz;
    output reg lda,ldq,clra,clrq,shfta,shftq,clrff,addsub,ldm,decr,done,ldcnt;
    reg [2:0] state ;
    parameter s0 = 3'b000,s1 = 3'b001,s2 = 3'b010,s3 = 3'b011,s4 = 3'b100,s5 = 3'b101,s6 = 3'b110;
    always @(posedge clk ) begin
        case (state)
            s0 : if (start) state <= s1;
            s1 : state <= s2;
            s2 : begin
                if ({q0,qm1} == 2'b01) state <= s3;
                else if ({q0,qm1} == 2'b10) state <= s4;
                else if ({q0,qm1} == 2'b00) state <= s5;
            end
            s3 : state <= s5;
            s4 : state <= s5;
            s5 : begin 
                if (({q0,qm1} == 2'b01) && eqz == 0) state <= s3;
                else if (({q0,qm1} == 2'b10) && eqz ==0) state <= s4;
                else if (eqz) state <= s6;
            end
            s6 : state <= s6;
            default: state <= s0;
        endcase
    end

    always @(*) begin
        case (state)
            s0 : begin lda = 0 ; ldq =0; clra =0 ; clrq=0; shfta =0 ; shftq =0 ; clrff =0 ;addsub =0 ; ldm =0 ; decr =0 ; done =0; ldcnt =0; end 
            s1 : begin ldcnt = 1 ; ldm = 1; clrff =1 ;clra =1; end  
            s2 : begin  ldq = 1;end
            s3 : begin addsub = 1 ;lda = 1; end 
            s4 : begin addsub = 0 ;lda = 1; end
            s5 : begin shfta =1 ; shftq = 1; decr =1 ; end
            s6 : done = 1;
            default: begin 
                clra =0 ; shfta = 0 ; ldq =0 ; shftq =0 ; ldcnt = 0;ldm =0;clrff =0;decr =0;lda=0;
            end
        endcase
    end
endmodule
