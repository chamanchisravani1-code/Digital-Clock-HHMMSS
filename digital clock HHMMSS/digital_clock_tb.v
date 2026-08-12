`timescale 1ns/1ps

module digital_clock_tb;

reg clk;
reg reset;

wire [4:0] hour;
wire [5:0] minute;
wire [5:0] second;

digital_clock uut(

.clk(clk),
.reset(reset),

.hour(hour),
.minute(minute),
.second(second)

);

always #5 clk = ~clk;

initial
begin

$dumpfile("waveform.vcd");
$dumpvars(0,digital_clock_tb);

clk = 0;
reset = 1;

#10;
reset = 0;

#700;

$finish;

end

initial
begin

$display(" Time(HH:MM:SS)");

$monitor("%02d:%02d:%02d",
hour,
minute,
second);

end

endmodule