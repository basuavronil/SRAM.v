`timescale 1ns / 1ps
module sram_tb ();
    reg clk;
    reg resetn;
    reg we;
    reg [3:0] addr;
    reg [7:0] din;
    wire [7:0] dout;

    sram uut (
        .clk(clk),
        .resetn(resetn),
        .we(we),
        .addr(addr),
        .din(din),
        .dout(dout)
    );

    always #5 clk = ~clk;

    initial begin
        clk    = 0;
        resetn = 0;
        we     = 0;
        addr   = 0;
        din    = 0;

        #12;
        resetn = 1;

        #10;
        we   = 1; addr = 4'h2; din = 8'hAA;

        #10;
        we   = 1; addr = 4'h5; din = 8'h55;

        #10;
        we   = 1; addr = 4'hA; din = 8'hF0;

        #10;
        we   = 0; addr = 4'h2;

        #10;
        addr = 4'h5;

        #10;
        addr = 4'hA;

        #20;
        $finish;
    end

endmodule
