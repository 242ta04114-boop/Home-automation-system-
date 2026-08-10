`timescale 1ns/1ps

module home_automation_tb;

    reg clk;
    reg reset;
    reg motion_sensor;
    reg light_sensor;
    reg temperature_high;
    reg door_sensor;

    wire light;
    wire fan;
    wire alarm;

    // Instantiate Home Automation System
    home_automation uut (
        .clk(clk),
        .reset(reset),
        .motion_sensor(motion_sensor),
        .light_sensor(light_sensor),
        .temperature_high(temperature_high),
        .door_sensor(door_sensor),
        .light(light),
        .fan(fan),
        .alarm(alarm)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin
        $monitor(
            "Time=%0t | Motion=%b | LightSensor=%b | TempHigh=%b | Door=%b | Light=%b | Fan=%b | Alarm=%b",
            $time,
            motion_sensor,
            light_sensor,
            temperature_high,
            door_sensor,
            light,
            fan,
            alarm
        );

        // Initial values
        clk = 1'b0;
        reset = 1'b1;
        motion_sensor = 1'b0;
        light_sensor = 1'b0;
        temperature_high = 1'b0;
        door_sensor = 1'b0;

        #10;
        reset = 1'b0;

        // Motion detected in darkness
        #10;
        motion_sensor = 1'b1;
        light_sensor = 1'b1;

        // High temperature
        #10;
        temperature_high = 1'b1;

        // Door opened
        #10;
        door_sensor = 1'b1;

        // All sensors normal
        #10;
        motion_sensor = 1'b0;
        light_sensor = 1'b0;
        temperature_high = 1'b0;
        door_sensor = 1'b0;

        #20;
        $finish;
    end

endmodule