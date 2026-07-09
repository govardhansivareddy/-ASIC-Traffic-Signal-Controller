`timescale 1ns / 1ps

module traffic_light_controller(
    input clk,
    input rst,
    output reg [2:0] main_road,
    output reg [2:0] side_road
);

// Light Encoding
// Red    = 3'b100
// Yellow = 3'b010
// Green  = 3'b001

parameter S0 = 2'b00; // Main Green
parameter S1 = 2'b01; // Main Yellow
parameter S2 = 2'b10; // Side Green
parameter S3 = 2'b11; // Side Yellow

reg [1:0] state;
reg [3:0] count;

always @(posedge clk or posedge rst)
begin
    if(rst)
    begin
        state <= S0;
        count <= 0;
    end
    else
    begin
        count <= count + 1;

        case(state)

            S0:
            if(count==5)
            begin
                state<=S1;
                count<=0;
            end

            S1:
            if(count==2)
            begin
                state<=S2;
                count<=0;
            end

            S2:
            if(count==5)
            begin
                state<=S3;
                count<=0;
            end

            S3:
            if(count==2)
            begin
                state<=S0;
                count<=0;
            end

        endcase
    end
end

always @(*)
begin

case(state)

S0:
begin
main_road = 3'b001;
side_road = 3'b100;
end

S1:
begin
main_road = 3'b010;
side_road = 3'b100;
end

S2:
begin
main_road = 3'b100;
side_road = 3'b001;
end

S3:
begin
main_road = 3'b100;
side_road = 3'b010;
end

default:
begin
main_road = 3'b100;
side_road = 3'b100;
end

endcase

end

endmodule
