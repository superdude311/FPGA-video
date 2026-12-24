// all the stuff for hdmi output

module hdmi_out (
    input logic [7:0] red, green, blue,
    input logic hsync, vsync, active_video, pixclk, serclk,
    output logic hdmi_clk_p, hdmi_clk_n,
    output logic [2:0] hdmi_data_p, hdmi_data_n);



endmodule: hdmi_out