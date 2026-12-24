// encodes TMDS for HDMI (using the DVI encoding)
// written by Matthew Kibarian, 05/26/2026

module tmds_encoder (
    input logic [7:0] data,
    input logic [1:0] control,
    input logic video_enable, pixclk, reset,
    output logic [9:0] encoded);

    logic [5:0] running_disparity, balance;
    logic [8:0] qm; // intermediate value for TMDS
    logic [3:0] ones_d, ones_qm;
    logic [1:0] pair0, pair1, pair2, pair3; // sum pairs for ones_d
    logic [1:0] qmp0, qmp1, qmp2, qmp3; // sum pairs for qm

    always_ff @(posedge pixclk, negedge reset) begin
        if (~reset) begin 
            running_disparity <= 0; 
            encoded <= 10'b0;
        end
        else if (~video_enable) begin
            case (control) // from the spec
                2'b00: encoded <= 10'b11_0101_0100;
                2'b01: encoded <= 10'b00_1010_1011;
                2'b10: encoded <= 10'b01_0101_0100;
                2'b11: encoded <= 10'b10_1010_1011;
            endcase
        end

        else begin
            // count ones in data
            pair0 <= data[0] + data[1];
            pair1 <= data[2] + data[3];
            pair2 <= data[4] + data[5];
            pair3 <= data[6] + data[7];
            ones_d <= pair0 + pair1 + pair2 + pair3;

            qm[0] = data[0]; // always set
            // stage 1: generate qm
            if (ones_d > 4'd4 || (ones_d == 4'd4 && data[0] == 0)) begin
                qm[1] <= ~(d[1] ^ qm[0]);
                qm[2] <= ~(d[2] ^ qm[1]);
                qm[3] <= ~(d[3] ^ qm[2]);
                qm[4] <= ~(d[4] ^ qm[3]);
                qm[5] <= ~(d[5] ^ qm[4]);
                qm[6] <= ~(d[6] ^ qm[5]);
                qm[7] <= ~(d[7] ^ qm[6]);
                qm[8] <= 1'b0;
            end
            else begin
                qm[1] <= (d[1] ^ qm[0]);
                qm[2] <= (d[2] ^ qm[1]);
                qm[3] <= (d[3] ^ qm[2]);
                qm[4] <= (d[4] ^ qm[3]);
                qm[5] <= (d[5] ^ qm[4]);
                qm[6] <= (d[6] ^ qm[5]);
                qm[7] <= (d[7] ^ qm[6]);
                qm[8] <= 1'b1;
            end

            // count ones in qm
            qmp0 <= qm[0] + qm[1];
            qmp1 <= qm[2] + qm[3];
            qmp2 <= qm[4] + qm[5];
            qmp3 <= qm[6] + qm[7];
            ones_qm <= qmp0 + qmp1 + qmp2 + qmp3;
            balance <= (ones_qm*2) - 8;

            // stage 2: decided whether to invert data
            if (balance == 1'b0 || running_disparity == 1'b0) begin
                if (qm[8] == 1'b1)
                    encoded <= {1'b0, 1'b1, data};
                else 
                    encoded <= {1'b1, 1'b0, ~data};
            end
            if ((running_disparity > 1'b0 && balance > 1'b0) || 
                (running_disparity < 1'b0 && balance < 1'b0)) begin
                encoded <= {1'b1, qm[8], ~data};
                end
            else
                encoded <= {1'b0, qm[8], data};
            running_disparity <= running_disparity + balance;
        end
    end
endmodule: tmds_encoder