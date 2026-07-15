`timescale 1ns / 1ps
module debounce(
    input clk,
    input btn,
    output reg btn_clean
);

reg [3:0] count;

always @(*)
begin
    if(btn)
    begin
        if(count < 4'd10)
            count <= count + 1;
        else
            btn_clean <= 1;
    end
    else
    begin
        count <= 0;
        btn_clean <= 0;
    end
end

endmodule