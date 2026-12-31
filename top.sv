module top(input logic MAX10_CLK1_50, KEY, output logic hsync_out, vsync_out, output logic [3:0] red, green, blue);

logic clk_pix, locked;
logic hsync_1, vsync_1, framestart_1, active_1, hsync_2, vsync_2, active_2;
logic [9:0] x_1, y_1;
logic [14:0] readout, write_in;
logic [8:0] colour_out, colour_in;
logic memwriter;
logic done;

logic signed[9:0]  vx_4, vy_4, vx_5, vy_5, vx_6, vy_6;


assign readout = (y_1/4) * 160 + (x_1 / 4);

pll_ip pll_inst (
    .areset (~KEY),         
    .inclk0 (MAX10_CLK1_50),   
    .c0     (clk_pix),
    .locked (locked)
);

vga_timin timin_inst(
.clk_pix (clk_pix),
.locked (locked),
.hsync (hsync_1),
.vsync (vsync_1),
.framestart (framestart_1),
.active (active_1),
.x (x_1),
.y (y_1)
);

rasterizer rasterizer_inst(.vx_1 (vx_4), .vy_1 (vy_4),
.vx_2 (vx_5), .vy_2 (vy_5),
.vx_3 (vx_6), .vy_3 (vy_6),
.colour_in (9'b110101110), .clk(clk_pix),
.start (framestart_1), .output_adress(write_in),
.colour_out (colour_in), .memwrite (memwriter), .done(done)
);







framebuffer buffer_inst(.clk (clk_pix),
.memwrite (memwriter),
.colour_write(colour_in),
.adress_write(write_in),
.adress_read(readout),
.colour_read(colour_out)
);


always_ff @(posedge clk_pix) begin

hsync_2 <= hsync_1;
vsync_2 <= vsync_1;
hsync_out <= hsync_2;
vsync_out <= vsync_2;
active_2 <= active_1;
vx_4 = 80;
vy_4 = 10;
vx_5 = 140;
vy_5 = 100;
vx_6 = 20;
vy_6 = 100;


if(~active_2) begin
red <= 0;
blue <= 0;
green <= 0;
end else begin
red <= {colour_out[8:6], colour_out[8]};
green <= {colour_out[5:3], colour_out[5]};
blue <= {colour_out[2:0], colour_out[2]};
end
end





endmodule

