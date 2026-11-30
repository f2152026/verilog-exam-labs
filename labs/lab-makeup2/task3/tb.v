// tb.v -- Part B2. Do NOT change the input sequence.
// You may add $display / $monitor statements here and inside volume_ctrl.v.
`timescale 1ns/1ps
module tb;
  reg clk = 0, rst_n = 0, up = 0, down = 0;
  wire [3:0] vol, peak;
  wire       max, mute;
  volume_ctrl dut (.clk(clk), .rst_n(rst_n), .up(up), .down(down),
                   .vol(vol), .peak(peak), .max(max), .mute(mute));
  string vcd_file;
  initial begin
    if ($value$plusargs("vcd=%s", vcd_file)) begin
      $dumpfile(vcd_file);
      $dumpvars(0, tb);
    end
  end

  always #5 clk = ~clk;
  initial begin
    #12 rst_n = 1;
    repeat (2) @(negedge clk);
    repeat (3) begin
      up = 1;
      @(negedge clk) up = 0;
      @(negedge clk);
    end
    repeat (4) begin
      down = 1;
      @(negedge clk) down = 0;
      @(negedge clk);
    end
    repeat (2) @(negedge clk);
    $finish;
  end
endmodule
