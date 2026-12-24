// handles hdmi video timing
// written by Matthew Kibarian, 05/26/2026

module video_timing (
    input logic pixclk,
    input logic reset,
    output logic [9:0] x, y,
    output logic hsync, vsync, video_active);

    always_ff @(posedge pixclk, negedge reset) begin
        if (~reset) begin
            x <= 1'b0;
            y <= 1'b0;
            hsync <= 1'b1;
            vsync <= 1'b1;
        end
        else begin
            if (x >= 10'd799) begin // if x is at end of line 
                x = 10'b0; // zero out x
                if (y >= 10'd524) begin // if y is also at end of frame
                    y <= 10'b0; // zero out y
                end
                else begin // otherwise inc y
                    y <= y + 10'b1;
                end
            end
            else begin // otherwise inc x
                x <= x + 10'b1;
            end
        end
    end

    always_comb begin
        hsync = 1'b1;
        vsync = 1'b1;
        video_active = 1'b1;

        // if x in front/back porch, video is inactive
        if (x > 10'd639 && x < 10'd800) begin 
            video_active = 1'b0;
        end
        // if x in hsync, hsync is asserted
        if (10'd655 < x && x <= 10'd751) begin
            hsync = 1'b0;
        end
        // if y in front/back porch, video is inactive
        if (y > 10'd479 && y < 10'd525) begin
            video_active = 1'b0;
        end
        // if y in vsync, vsync is asserted 
        if (10'd489 < y && y <= 10'd491) begin
            vsync = 1'b0;
        end
    end

endmodule: video_timing