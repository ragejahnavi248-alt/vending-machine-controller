`timescale 1ns/1ps

module vending_machine_controller_tb;

reg clk;
reg rst;
reg [1:0] coin;

wire dispense;

vending_machine_controller uut(

.clk(clk),
.rst(rst),
.coin(coin),
.dispense(dispense)

);

always #5 clk=~clk;

initial

begin

clk=0;
rst=1;
coin=2'b00;

$dumpfile("vending_machine.vcd");
$dumpvars(0,vending_machine_controller_tb);

$display("Time\tCoin\tDispense");

$monitor("%0t\t%b\t%b",$time,coin,dispense);

#20 rst=0;

coin=2'b01; #10;   // ₹5

coin=2'b01; #10;   // ₹10

coin=2'b01; #10;   // ₹15 → Dispense

coin=2'b00; #20;

coin=2'b10; #10;   // ₹10

coin=2'b01; #10;   // ₹15 → Dispense

coin=2'b00; #20;

$finish;

end

endmodule