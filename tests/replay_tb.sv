`timescale 1ns/1ps
module replay_tb;
    reg clk=0, rst_n=0, enable=0, raw=0, clear=0;
    reg [2:0] pls;
    wire [7:0] select;
    wire en,valid,irq,uv,wake;
    integer fd, i, up_ns, down_ns, code;
    ics55_pvd_ctrl dut(clk,rst_n,enable,1'b1,pls,raw,1'b1,1'b1,clear,select,en,valid,irq,uv,wake);
    always #50 clk=~clk;
    initial #200000000 $fatal(1,"timeout");
    initial begin
        fd=$fopen("build/replay.txt","r");
        repeat(3) @(negedge clk); rst_n=1;
        for(i=0;i<144;i=i+1) begin
            if ($fscanf(fd,"%d %d %d",code,up_ns,down_ns)!=3) $fatal(1,"bad trace");
            pls=code; enable=1; clear=0;
            wait(valid); @(negedge clk);
            if (!en || select!=(8'b1<<code) || !uv || irq) $fatal(1,"initial");
            // Start the recorded ramp with a sub-clock phase shift to avoid
            // exact coincidence between a raw decision and a clock edge.
            #0.3; #(up_ns); raw=1; #450;
            if (!irq || uv) $fatal(1,"missed rise");
            clear=1; #200; clear=0;
            if (irq) $fatal(1,"ack");
            #(down_ns-up_ns-650); raw=0; #450;
            if (!irq || !uv || !wake) $fatal(1,"missed fall");
            enable=0; clear=1; repeat(4) @(negedge clk);
            if (valid || en || irq || wake) $fatal(1,"disable");
        end
        $display("PASS 144 analog edge pairs replayed at 10 MHz");
        $finish;
    end
endmodule
