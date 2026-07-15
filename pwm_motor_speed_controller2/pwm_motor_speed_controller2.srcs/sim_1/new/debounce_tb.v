`timescale 1ns / 1ps
`timescale 1ns/1ps

module debounce_tb;

reg clk;
reg btn;
wire btn_clean;

debounce uut(
    .clk(clk),
    .btn(btn),
    .btn_clean(btn_clean)
);

// Clock generation
always #5 clk = ~clk;

initial
begin
    clk = 0;
    btn = 0;

    #20 btn = 1;
    #100 btn = 0;

    #50 btn = 1;
    #100 btn = 0;

    #50 $finish;
end

endmodule