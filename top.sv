module top(input logic MAX10_CLK1_50, KEY, output logic hsync_out, vsync_out, output logic [3:0] red, green, blue);

logic clk_pix_1, locked_1;
logic hsync_1, vsync_1, framestart_1, active_1;
logic [9:0] x_1, y_1;

pll_ip pll_inst (
    .areset (~KEY),         
    .inclk0 (MAX10_CLK1_50),   
    .c0     (clk_pix_1),
    .locked (locked_1)
);

vga_timin timin_inst(
.clk_pix (clk_pix_1),
.locked (locked_1),
.hsync (hsync_1),
.vsync (vsync_1),
.framestart (framestart_1),
.active (active_1),
.x (x_1),
.y (y_1)
);

always_ff @(posedge clk_pix_1) begin

hsync_out <= hsync_1;
vsync_out <= vsync_1;

if(~active_1) begin
red <= 0;
blue <= 0;
green <= 0;
end else if(x_1 <= 79) begin
red <= 15;
blue <= 15;
green <= 15;
end else if(x_1 > 79 && x_1 <= 159) begin
red <= 2;
blue <= 1;
green <= 4;
end else if(x_1 > 159 && x_1 <= 239) begin
red <= 4;
blue <= 3;
green <= 0;
end else if(x_1 > 239 && x_1 <= 319) begin
red <= 1;
blue <= 6;
green <= 6;
end else if(x_1 > 319 && x_1 <= 399) begin
red <= 2;
blue <= 6;
green <= 8;
end else if(x_1 > 399 && x_1 <= 479) begin
red <= 3;
blue <= 10;
green <= 0;
end else if(x_1 > 479 && x_1 <= 559) begin
red <= 1;
blue <= 11;
green <= 4;
end else if(x_1 > 559 && x_1 <= 639) begin
red <= 14;
blue <= 11;
green <= 5;
end
end
endmodule

