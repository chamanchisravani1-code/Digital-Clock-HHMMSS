module digital_clock(

input clk,
input reset,

output reg [4:0] hour,
output reg [5:0] minute,
output reg [5:0] second

);

always @(posedge clk)
begin

if(reset)
begin
    hour   <= 0;
    minute <= 0;
    second <= 0;
end

else
begin

    if(second == 59)
    begin
        second <= 0;

        if(minute == 59)
        begin
            minute <= 0;

            if(hour == 23)
                hour <= 0;
            else
                hour <= hour + 1;

        end

        else
            minute <= minute + 1;

    end

    else
        second <= second + 1;

end

end

endmodule