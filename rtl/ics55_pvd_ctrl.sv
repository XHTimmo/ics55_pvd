// Configuration inputs are synchronous to clk. Defaults assume a 10 MHz clock.
// Drive level shifters outside this wrapper. good_async is the active-high macro out.
module ics55_pvd_ctrl #(
    parameter integer GUARD_CYCLES = 20,
    parameter integer SETTLE_CYCLES = 150
) (
    input wire clk, rst_n, enable, reference_ready,
    input wire [2:0] pls,
    input wire good_async, irq_rise_en, irq_fall_en, clear_irq,
    output reg [7:0] select,
    output reg analog_en, valid, pending,
    output wire undervoltage, wake_request
);
    localparam [2:0] HOLD=0, BREAK=1, SELECT=2, SETTLE=3, RUN=4;
    localparam integer WIDTH=$clog2(GUARD_CYCLES+SETTLE_CYCLES+1);
    reg [WIDTH-1:0] count;
    reg [2:0] state, target;
    (* ASYNC_REG="TRUE" *) reg sync1, good;
    reg previous;
    wire active = enable && reference_ready;
    assign undervoltage = valid && !good;
    // Level request to an always-on wake receiver. A stopped clock cannot latch a pulse.
    assign wake_request = valid && active &&
        ((irq_fall_en && !good_async) || (irq_rise_en && good_async && !previous));

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            sync1 <= 0;
            good <= 0;
        end else begin
            sync1 <= good_async;
            good <= sync1;
        end
    end

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state <= HOLD;
            count <= 0;
            target <= 0;
            select <= 0;
            analog_en <= 0;
            valid <= 0;
            previous <= 0;
            pending <= 0;
        end else begin
            if (clear_irq) pending <= 0;
            if (!active || (target != pls) || state == HOLD) begin
                // Keep the old tap until the analog disable has propagated.
                analog_en <= 0;
                valid <= 0;
                target <= pls;
                count <= GUARD_CYCLES;
                state <= active ? BREAK : HOLD;
            end else if (count > 1) begin
                count <= count - 1'b1;
            end else case (state)
                BREAK: begin
                    select <= 0;
                    count <= GUARD_CYCLES;
                    state <= SELECT;
                end
                SELECT: begin
                    select <= 8'b1 << target;
                    count <= GUARD_CYCLES;
                    state <= SETTLE;
                end
                SETTLE: begin
                    analog_en <= 1;
                    count <= SETTLE_CYCLES;
                    state <= RUN;
                end
                RUN: begin
                    valid <= 1;
                    previous <= good;
                    // Event wins if a clear and a new edge coincide.
                    if (valid && ((irq_rise_en && good && !previous) ||
                                  (irq_fall_en && !good && previous))) pending <= 1;
                end
                default: begin
                    state <= HOLD;
                    valid <= 0;
                    analog_en <= 0;
                end
            endcase
        end
    end
endmodule
