// generates the color pattern
// written by Matthew Kibarian, 05/26/2026
// some comments added 12/23/2026

module pattern_gen(
    input logic [9:0] x, y,
    input logic video_active,
    input logic [7:0] frame_counter,
    input logic [4:0] mode, // 5 button mode 1's hot
    input logic [2:0] dip, // 3 color dip switches for full color mode
    output logic [7:0] red, green, blue);

    // to get around limitation of icarus
    logic dip_red, dip_green, dip_blue, checker_bit; 
    assign dip_red = dip[0];
    assign dip_green = dip[1];
    assign dip_blue = dip[2];
    assign checker_bit = x[5] ^ y[5];

    // RGB bits are all written combinationally
    always_comb begin
    red = 8'b0;
    green = 8'b0;
    blue = 8'b0;
        if (video_active) begin
            if (mode == 5'b00001) begin // solid color mode
                if (dip_red == 1'b1)
                    red = 8'hFF;
                if (dip_green == 1'b1) 
                    green = 8'hFF;
                if (dip_blue == 1'b1)
                    blue = 8'hFF;
            end
            else if (mode == 5'b00010) begin // EBU style color bars
                if (10'd0 <= x && x < 10'd80) begin
                    red = 8'hFF;
                    green = 8'hFF;
                    blue = 8'hFF;
                end
                else if (10'd80 <= x && x < 10'd160) begin
                    red = 8'hFF;
                    green = 8'hFF;
                    blue = 8'b0;
                end
                else if (10'd160 <= x && x < 10'd240) begin
                    red = 8'b0;
                    green = 8'hFF;
                    blue = 8'hFF;
                end
                else if (10'd240 <= x && x < 10'd320) begin
                    red = 8'b0;
                    green = 8'hFF;
                    blue = 8'b0;
                end
                else if (10'd320 <= x && x < 10'd400) begin
                    red = 8'hFF;
                    green = 8'b0;
                    blue = 8'hFF;
                end
                else if (10'd400 <= x && x < 10'd480) begin
                    red = 8'hFF;
                    green = 8'b0;
                    blue = 8'b0;
                end
                else if (10'd480 <= x && x < 10'd560) begin
                    red = 8'b0;
                    green = 8'b0;
                    blue = 8'hFF;
                end
                else begin
                    red = 8'b0;
                    green = 8'b0;
                    blue = 8'b0;
                end
            end
            else if (mode == 5'b00100) begin // b/w checkerboard mode
                if (checker_bit) begin
                    red = 8'hFF;
                    green = 8'hFF;
                    blue = 8'hFF;
                end
            end
        end
    end

endmodule: pattern_gen