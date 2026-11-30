// tb.v -- Given, do not modify.
// Interface check only: confirms that heat_log exists with the ports given in
// question B3. It does NOT check that it works.
`timescale 1ns/1ps
module tb;
  reg        clk = 0, rst_n = 0;
  reg  [1:0] h = 0;
  wire [3:0] last;
  wire       alarm;
  heat_log UH (.clk(clk), .rst_n(rst_n), .h(h), .last(last), .alarm(alarm));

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
