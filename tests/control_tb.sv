`timescale 1ns/1ps
module control_tb;
    reg clk=0, run=1, rst_n=0, enable=0, ready=0, raw=1;
    reg [2:0] pls=0;
    reg re=1, fe=1, clear=0;
    wire [7:0] select;
    wire en, valid, irq, uv, wake;
    integer i;
    ics55_pvd_ctrl dut(clk,rst_n,enable,ready,pls,raw,re,fe,clear,select,en,valid,irq,uv,wake);
    always #50 if (run) clk=~clk;
    initial #5000000 $fatal(1,"timeout");
    task tick; begin @(posedge clk); #1; end endtask
    task ack; begin clear=1; tick; clear=0; if (irq) $fatal(1,"clear failed"); end endtask
    task settle; begin
        while(!valid) tick;
        if (!en || select !== (8'b1<<pls) || irq || uv !== !raw) $fatal(1,"selection/valid");
    end endtask
    reg [7:0] last;
    always @(negedge clk) begin
        if (rst_n && (select & (select-1))!=0) $fatal(1,"multi-hot");
        if (en && (!select || select!=last)) $fatal(1,"unsafe change");
        if (rst_n && last!=0 && select!=0 && last!=select) $fatal(1,"missing break");
        last=select;
    end
    initial begin
        repeat(3) tick; rst_n=1; enable=1;
        repeat(20) tick;
        if (en || valid) $fatal(1,"no reference");
        ready=1;
        for (i=0;i<8;i=i+1) begin
            pls=i; tick;
            if (valid || en) $fatal(1,"blanking");
            settle;
            raw=0; repeat(4) tick;
            if (!uv || !irq || !wake) $fatal(1,"fall");
            ack;
            raw=1; repeat(4) tick;
            if (uv || !irq || wake) $fatal(1,"rise");
            ack;
        end
        fe=0; raw=0; repeat(4) tick;
        if (irq || !uv || wake) $fatal(1,"fall mask");
        @(negedge clk); run=0; raw=1; #500;
        if (!wake || irq) $fatal(1,"stopped-clock wake");
        run=1; repeat(2) tick; clear=1; tick; clear=0;
        if (!irq) $fatal(1,"clear collision");
        ack;
        re=0; fe=1; @(negedge clk); run=0; raw=0; #500;
        if (!wake || irq) $fatal(1,"async fall");
        run=1; repeat(4) tick; ack;
        raw=1; repeat(4) tick;
        if (irq || uv) $fatal(1,"rise mask");
        pls=2; repeat(100) tick; pls=4; tick; settle;
        ready=0; tick;
        if (valid || en || uv || wake) $fatal(1,"reference loss");
        ready=1; settle; enable=0; tick;
        if (valid || en) $fatal(1,"disable");
        $display("PASS 8 codes, break-before-make, edge masks, W1C, reconfiguration, stopped-clock wake");
        $finish;
    end
endmodule
