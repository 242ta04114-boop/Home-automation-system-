`timescale 1ns/1ps

module home_automation (
    input  wire clk,
    input  wire reset,

    input  wire motion_sensor,
    input  wire light_sensor,
    input  wire temperature_high,
    input  wire door_sensor,

    output reg light,
    output reg fan,
    output reg alarm
);

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            light <= 1'b0;
            fan   <= 1'b0;
            alarm <= 1'b0;
        end
        else begin
            // Automatic light control
            if (motion_sensor && light_sensor)
                light <= 1'b1;
            else
                light <= 1'b0;

            // Automatic fan control
            if (temperature_high)
                fan <= 1'b1;
            else
                fan <= 1'b0;

            // Door alarm
            if (door_sensor)
                alarm <= 1'b1;
            else
                alarm <= 1'b0;
        end
    end

endmodule