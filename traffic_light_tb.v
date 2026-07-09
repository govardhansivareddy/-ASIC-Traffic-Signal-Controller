`timescale 1ns / 1ps

module traffic_light_tb;

reg clk;
reg rst;

wire [2:0] main_road;
wire [2:0] side_road;

traffic_light_controller uut(
    .clk(clk),
    .rst(rst),
    .main_road(main_road),
    .side_road(side_road)
);

// Clock Generation
initial
begin
    clk = 0;
    forever #5 clk = ~clk;
end

// Test Sequence
initial
begin

    rst = 1;
    #10;

    rst = 0;

    #100;

    $finish;

end

endmodule
