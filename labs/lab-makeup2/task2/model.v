// model.v -- Given, do not modify.
// volume_model: a purely behavioural model of the volume control, written only to
// generate the correct expected outputs. It is not built like volume_ctrl.
module volume_model (input clk, rst_n, up, down,
                     output reg [3:0] vol, peak, output reg max, mute);
  always @(posedge clk or negedge rst_n)
    if (!rst_n) begin
      vol <= 4'd0; peak <= 4'd0;
    end else if (up && !down && vol < 4'd10) begin
      vol <= vol + 4'd1;
      if (vol + 4'd1 > peak) peak <= vol + 4'd1;
    end else if (down && !up && vol > 4'd0)
      vol <= vol - 4'd1;
  always @(*) begin
    max  = (vol == 4'd10);
    mute = (vol == 4'd0);
  end
endmodule
