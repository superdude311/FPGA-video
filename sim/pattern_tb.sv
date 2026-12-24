//written by matthew kibarian, 5/27/2026

module pattern_tb ();
    logic [9:0] x, y;
    logic video_active;
    logic [7:0] frame_counter;
    logic [4:0] mode;
    logic [2:0] dip;
    logic [7:0] red, green, blue;

    pattern_gen DUT(.x(x), .y(y), .video_active(video_active),
                    .frame_counter(frame_counter), .mode(mode),
                    .dip(dip), .red(red), .green(green), .blue(blue));
    
    initial begin
        $monitor($time,,"x:%0d, y:%0d, mode:%0b, dip:%0b, r:%0h, g:%0h, b:%0h",
                x, y, mode, dip, red, green, blue);

        $display("video off test");
        video_active = 1'b0;
        #10 video_active = 1'b1;

        $display("solid color mode test");
        mode = 5'b00001;
        for (int i = 0; i < 4'd8; i++) begin
            dip = i;
            #5 x = 0;
            y = 0;
            #5 x = 10'd639;
            y = 10'd479;
        end

        $display("color bars test");
        mode = 5'b00010;
        y = 10'd100;
        #2 x = 10'd0;
        #2 x = 10'd79;
        #2 x = 10'd80;
        #2 x = 10'd159;
        #2 x = 10'd160;
        #2 x = 10'd239;
        #2 x = 10'd240;
        #2 x = 10'd319;
        #2 x = 10'd320;
        #2 x = 10'd399;
        #2 x = 10'd400;
        #2 x = 10'd479;
        #2 x = 10'd480;
        #2 x = 10'd559;
        #2 x = 10'd560;
        #2 x = 10'd639;

        $display("checkerboard test");
        mode = 5'b00100;
        #2 x = 10'd0;
        y = 10'd0;
        #2 x = 10'd31;
        #2 x = 10'd32;
        #2 y = 10'd31;
        #2 y = 10'd32;
        #2 y = 10'd63;
        x = 10'd63;
        #2 y = 10'd64;
        x = 10'd64;

    end
endmodule: pattern_tb