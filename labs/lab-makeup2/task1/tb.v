// tb.v -- Given, do not modify.
// Interface check only: confirms that temp_cell, greenhouse and vent_ctrl
// exist with the ports of Figure A1. It does NOT check that they work.
`timescale 1ns/1ps
module tb;
  reg        a = 0, b = 0, c = 0, clk = 0, rst_n = 0, fault_i = 0;
  reg  [1:0] h = 0;
  reg  [5:0] sens = 0;
  wire       d, e, fan1, fan2, fault2;
  wire [1:0] level1, level2, led1, led2;

  temp_cell  UT (.a(a), .b(b), .c(c), .d(d), .e(e));
  vent_ctrl  UV (.clk(clk), .rst_n(rst_n), .h(h), .fault(fault_i),
                 .level(level1), .fan(fan1), .led(led1));
  greenhouse UG (.clk(clk), .rst_n(rst_n), .sens(sens),
                 .level(level2), .fan(fan2), .led(led2), .fault(fault2));

  string vcd_file;
  initial begin
    if ($value$plusargs("vcd=%s", vcd_file)) begin
      $dumpfile(vcd_file);
      $dumpvars(0, tb);
    end
  end

  initial begin
    #1 $display("INTERFACE CHECK DONE (compile warnings about ports, if any, must be fixed)");
    $finish;
  end
endmodule
