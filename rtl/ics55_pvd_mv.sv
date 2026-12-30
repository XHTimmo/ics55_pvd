// Functional system model. vmon_mv is measured BEFORE the external divider.
// Ideal nominal thresholds; hold the previous decision inside the hysteresis band.
module ics55_pvd_mv(input wire en, input wire [7:0] select,
                    input wire [15:0] vmon_mv, output reg good);
    integer up, down;
    always @* begin
        case (select)
            8'h01: begin up=2650; down=2500; end
            8'h02: begin up=2870; down=2700; end
            8'h04: begin up=3070; down=2890; end
            8'h08: begin up=3270; down=3080; end
            8'h10: begin up=3460; down=3270; end
            8'h20: begin up=3760; down=3550; end
            8'h40: begin up=4070; down=3840; end
            8'h80: begin up=4430; down=4180; end
            default: begin up=0; down=0; end
        endcase
        if (!en || up==0) good=0;
        else if (vmon_mv>=up) good=1;
        else if (vmon_mv<=down) good=0;
    end
endmodule
