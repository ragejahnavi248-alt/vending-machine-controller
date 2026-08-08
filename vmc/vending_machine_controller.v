module vending_machine_controller(

input clk,
input rst,
input [1:0] coin,

output reg dispense

);

parameter S0  = 2'b00;
parameter S5  = 2'b01;
parameter S10 = 2'b10;
parameter S15 = 2'b11;

reg [1:0] state;

always @(posedge clk or posedge rst)

begin

if(rst)

state <= S0;

else

begin

case(state)

S0:

case(coin)

2'b01: state <= S5;

2'b10: state <= S10;

default: state <= S0;

endcase

S5:

case(coin)

2'b01: state <= S10;

2'b10: state <= S15;

default: state <= S5;

endcase

S10:

case(coin)

2'b01: state <= S15;

2'b10: state <= S15;

default: state <= S10;

endcase

S15:

state <= S0;

endcase

end

end

always @(*)

begin

if(state==S15)

dispense=1;

else

dispense=0;

end

endmodule