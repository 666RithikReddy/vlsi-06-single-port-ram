`timescale 1ns/1ns
module tb;
  reg clk=0, we;
  reg [2:0] addr;
  reg [7:0] din;
  wire [7:0] dout;
  integer i;
  ram dut(clk,we,addr,din,dout);
  always #5 clk = ~clk;
  initial begin
    $dumpfile("trace.vcd"); $dumpvars(0,tb);
    for (i=0;i<16;i=i+1) begin
      we=(i<8);
      addr=i[2:0];
      din=we ? 8'hA0+addr : 0;
      @(posedge clk); #1;
      $display("%0d %b %d %h %h",i,we,addr,din,dout);
      if (!we && dout !== (8'hA0+addr)) $fatal(1,"Read error");
      @(negedge clk);
    end
    $display("PASS: all eight addresses");
    $finish;
  end
endmodule
