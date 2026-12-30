module top(input logic MAX10_CLK1_50, KEY, output logic hsync_out, vsync_out, output logic [3:0] red, green, blue);

logic clk_pix_1, locked_1;
logic hsync_1, vsync_1, framestart_1, active_1, hsync_2, vsync_2, active_2, active_3;
logic [9:0] x_1, y_1;
logic [14:0] readout;
logic [8:0] colour_out;

assign readout = (y_1/4) * 160 + (x_1 / 4);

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



logic [14:0] counter; 
logic [8:0] colour;


framebuffer buffer_inst(.clk (clk_pix_1),
.memwrite (1),
.colour_write(colour),
.adress_write(counter),
.adress_read(readout),
.colour_read(colour_out)
);

always_comb begin
if(counter <= 6000) begin
colour = 9'b101111001;
end else begin
colour = 9'b010011011;
end
end

always_ff @(posedge clk_pix_1) begin

hsync_2 <= hsync_1;
vsync_2 <= vsync_1;
hsync_out <= hsync_2;
vsync_out <= vsync_2;
active_2 <= active_1;
if(counter >= 19199) begin
counter <= 0;
end else begin
counter <= counter +1;
end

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

