// written by matthew kibarian, 5/27/2026

module timing_tb();
    logic pixclk, reset, hsync, vsync, video_active;
    logic [9:0] x, y;

    video_timing DUT(.pixclk(pixclk), .reset(reset), .hsync(hsync),
                    .vsync(vsync), .video_active(video_active),
                    .x(x), .y(y));
    
    initial begin
        pixclk = 1'b0;
        forever #5 pixclk = ~pixclk; // 10 period clock
    end

    task step_cycles(input int n);
        repeat (n) begin
            @(posedge pixclk);
            #1;
        end
    endtask

    initial begin
        reset = 1'b0;
        repeat(5) @(posedge pixclk);
        #3;
        reset = 1'b1;
        #1;

        $display("start of frame");
        if (x == 0 && y == 0) begin
            $display("  x, y = 0 at start of frame");
        end else
            $display("  x, y are not 0, x:%0d, y:%0d", x, y);

        
        step_cycles(639);
        $display("check at x=639, y=0");
        if (x == 639 && y == 0 && video_active == 1 
        && hsync == 1 && vsync == 1) begin
            $display("  x = 639, y = 0, video active, h/vsync good");
        end else begin
            $display("  check fails, actual values:");
            $display("  x:%0d, y:%0d, active:%0b, h/v:%0b/%0b", 
            x, y, video_active, hsync, vsync);
        end

        step_cycles(1);
        $display("check at x=640, y=0");
        if (x == 640 && y == 0 && video_active == 0 
        && hsync == 1 && vsync == 1) begin
            $display("  x = 639, y = 0, video not active, h/vsync good");
        end else begin
            $display("  check fails, actual values:");
            $display("  x:%0d, y:%0d, active:%0b, h/v:%0b/%0b", 
            x, y, video_active, hsync, vsync);
        end

        step_cycles(15);
        $display("check at x=655, y=0");
        if (x == 655 && y == 0 && video_active == 0 
        && hsync == 1 && vsync == 1) begin
            $display("  x = 655, y = 0, video not active, h/vsync good");
        end else begin
            $display("  check fails, actual values:");
            $display("  x:%0d, y:%0d, active:%0b, h/v:%0b/%0b", 
            x, y, video_active, hsync, vsync);
        end

        step_cycles(1);
        $display("check at x=656, y=0");
        if (x == 656 && y == 0 && video_active == 0 
        && hsync == 0 && vsync == 1) begin
            $display("  x = 656, y = 0, video not active, hsync on");
        end else begin
            $display("  check fails, actual values:");
            $display("  x:%0d, y:%0d, active:%0b, h/v:%0b/%0b", 
            x, y, video_active, hsync, vsync);
        end

        step_cycles(95);
        $display("check at x=751, y=0");
        if (x == 751 && y == 0 && video_active == 0 
        && hsync == 0 && vsync == 1) begin
            $display("  x = 751, y = 0, video active, hsync on");
        end else begin
            $display("  check fails, actual values:");
            $display("  x:%0d, y:%0d, active:%0b, h/v:%0b/%0b", 
            x, y, video_active, hsync, vsync);
        end

        step_cycles(1);
        $display("check at x=752, y=0");
        if (x == 752 && y == 0 && video_active == 0 
        && hsync == 1 && vsync == 1) begin
            $display("  x = 752, y = 0, video not active, h/vsync good");
        end else begin
            $display("  check fails, actual values:");
            $display("  x:%0d, y:%0d, active:%0b, h/v:%0b/%0b", 
            x, y, video_active, hsync, vsync);
        end

        step_cycles(47);
        $display("check at x=799, y=0");
        if (x == 799 && y == 0 && video_active == 0 
        && hsync == 1 && vsync == 1) begin
            $display("  x = 799, y = 0, video not active, h/vsync good");
        end else begin
            $display("  check fails, actual values:");
            $display("  x:%0d, y:%0d, active:%0b, h/v:%0b/%0b", 
            x, y, video_active, hsync, vsync);
        end

        step_cycles(1);
        $display("check at x=0, y=1");
        if (x == 0 && y == 1 && video_active == 1 
        && hsync == 1 && vsync == 1) begin
            $display("  x = 0, y = 1, video active, h/vsync good");
        end else begin
            $display("  check fails, actual values:");
            $display("  x:%0d, y:%0d, active:%0b, h/v:%0b/%0b", 
            x, y, video_active, hsync, vsync);
        end

        step_cycles(382400);
        $display("check at x=0, y=479");
        if (x == 0 && y == 479 && video_active == 1 
        && hsync == 1 && vsync == 1) begin
            $display("  x = 0, y = 479, video active, h/vsync good");
        end else begin
            $display("  check fails, actual values:");
            $display("  x:%0d, y:%0d, active:%0b, h/v:%0b/%0b", 
            x, y, video_active, hsync, vsync);
        end
        step_cycles(800);
        $display("check at x=0, y=480");
        if (x == 0 && y == 480 && video_active == 0 
        && hsync == 1 && vsync == 1) begin
            $display("  x = 0, y = 480, video not active, h/vsync good");
        end else begin
            $display("  check fails, actual values:");
            $display("  x:%0d, y:%0d, active:%0b, h/v:%0b/%0b", 
            x, y, video_active, hsync, vsync);
        end
        step_cycles(7200);
        $display("check at x=0, y=489");
        if (x == 0 && y == 489 && video_active == 0 
        && hsync == 1 && vsync == 1) begin
            $display("  x = 0, y = 490, video not active, h/vsync good");
        end else begin
            $display("  check fails, actual values:");
            $display("  x:%0d, y:%0d, active:%0b, h/v:%0b/%0b", 
            x, y, video_active, hsync, vsync);
        end
        step_cycles(800);
        $display("check at x=0, y=490");
        if (x == 0 && y == 490 && video_active == 0 
        && hsync == 1 && vsync == 0) begin
            $display("  x = 0, y = 490, video not active, vsync on");
        end else begin
            $display("  check fails, actual values:");
            $display("  x:%0d, y:%0d, active:%0b, h/v:%0b/%0b", 
            x, y, video_active, hsync, vsync);
        end
        step_cycles(1600);
        $display("check at x=0, y=492");
        if (x == 0 && y == 492 && video_active == 0 
        && hsync == 1 && vsync == 1) begin
            $display("  x = 0, y = 492, video not active, h/vsync good");
        end else begin
            $display("  check fails, actual values:");
            $display("  x:%0d, y:%0d, active:%0b, h/v:%0b/%0b", 
            x, y, video_active, hsync, vsync);
        end
        step_cycles(25600);
        $display("check at x=0, y=524");
        if (x == 0 && y == 524 && video_active == 0 
        && hsync == 1 && vsync == 1) begin
            $display("  x = 0, y = 524, video not active, h/vsync good");
        end else begin
            $display("  check fails, actual values:");
            $display("  x:%0d, y:%0d, active:%0b, h/v:%0b/%0b", 
            x, y, video_active, hsync, vsync);
        end
        step_cycles(800);
        $display("display wrap check at x=0, y=0");
        if (x == 0 && y == 0 && video_active == 1 
        && hsync == 1 && vsync == 1) begin
            $display("  x = 0, y = 0, video active, h/vsync good");
        end else begin
            $display("  check fails, actual values:");
            $display("  x:%0d, y:%0d, active:%0b, h/v:%0b/%0b", 
            x, y, video_active, hsync, vsync);
        end
        $finish;
    end

endmodule