// next_vol: works out the volume after the next clock edge
module next_vol (input [3:0] v, input up, down, output reg [3:0] next);
  always @(*) begin
    if (up && !down && v != 4'd10)            next = v + 4'd1;
    else if (down && !up && v - 4'd1 >= 4'd0) next = v - 4'd1;
    else                                      next = v;
  end
endmodule

// vol_reg: stores the volume and the highest volume since reset; rst_n clears both
module vol_reg (input clk, rst_n, input [3:0] d, output reg [3:0] q, peak);
  always @(posedge clk or negedge rst_n)
    if (!rst_n) begin
      q    <= 4'd0;
      peak <= 4'd0;
    end else begin
      q <= d;
      if (d > peak) peak <= d;
    end
endmodule

// vol_status: max while the volume is 10; mute while the volume is 0
module vol_status (input [3:0] v, output max, mute);
  assign max  = (v == 4'b10);
  assign mute = (v == 4'd0);
endmodule

// volume_ctrl: top level
module volume_ctrl (input clk, rst_n, up, down,
                    output [3:0] vol, peak, output max, mute);
  wire [3:0] next;
  next_vol   U1 (vol, up, down, next);
  vol_reg    U2 (clk, rst_n, next, vol, peak);
  vol_status U3 (vol, max, mute);
endmodule
