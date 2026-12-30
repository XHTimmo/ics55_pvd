`timescale 1ns/1ps
module model_tb;
    reg en;
    reg [7:0] sel;
    reg [15:0] mv;
    wire ok;
    integer i, up, down;
    ics55_pvd_mv dut(en,sel,mv,ok);
    initial begin
        en=0; sel=0; mv=0; #1;
        for (i=0;i<8;i=i+1) begin
            sel=1<<i; en=1;
            up=0; down=0;
            for(mv=2300;mv<=4600;mv=mv+1) begin
                #1; if(ok && up==0) up=mv;
            end
            for(mv=4600;mv>=2300;mv=mv-1) begin
                #1; if(!ok && down==0) down=mv;
            end
            if(up<=down || !down) $fatal(1,"missing hysteresis");
            $display("%0d %0d %0d",i,up,down);
        end
        sel=3; mv=4600; #1; if(ok!==0) $fatal(1,"illegal word");
        sel=1; en=0; #1; if(ok!==0) $fatal(1,"disabled");
    end
endmodule
