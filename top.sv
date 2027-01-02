module top(input logic MAX10_CLK1_50, KEY, output logic hsync_out, vsync_out, output logic [3:0] red, green, blue);

logic clk_pix, locked;
logic hsync_1, vsync_1, framestart, active_1, hsync_2, vsync_2, active_2;
logic [9:0] x_1, y_1;
logic [14:0] readout, write_in, clear, write_in_good;
logic [8:0] colour_out, colour_in;
logic memwriter, memwriter_2, memwrite_good;
logic done;
logic toggle;
logic [8:0] colour_2, colour_3, colour_fsm;
logic [15:0] corner;
logic [8:0] rom_adress;
logic start;
logic signed [9:0] vx_4, vy_4, vx_5, vy_5, vx_6, vy_6;
assign memwrite_good = memwriter | memwriter_2;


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
.framestart (framestart),
.active (active_1),
.x (x_1),
.y (y_1)
);

rasterizer rasterizer_inst(.vx_1 (vx_4), .vy_1 (vy_4),
.vx_2 (vx_5), .vy_2 (vy_5),
.vx_3 (vx_6), .vy_3 (vy_6),
.colour_in (colour_fsm), .clk(clk_pix),
.start (start), .output_adress(write_in),
.colour_out (colour_in), .memwrite (memwriter), .done(done)
);

state_machine state_machine_inst(
.adressin (corner),
.clk (clk_pix),
.done (done),
.framestart (framestart),
.clear (clear),
.colour_out (colour_fsm),
.memwrite (memwriter_2),
.vx_1 (vx_4),
.vy_1 (vy_4),
.vx_2 (vx_5),
.vy_2 (vy_5),
.vx_3 (vx_6),
.vy_3 (vy_6),
.start (start),
.toggle (toggle),
.adressout (rom_adress)
);

corner_rom corner_rom_inst(
.adress (rom_adress),
.clk (clk_pix),
.corner (corner)
);


framebuffer buffer_inst(.clk (clk_pix),
.memwrite (memwrite_good),
.colour_write(colour_in),
.adress_write(write_in_good),
.adress_read(readout),
.colour_read(colour_2),
.toggle (toggle)
);
framebuffer buffer_inst_2(.clk (clk_pix),
.memwrite (memwrite_good),
.colour_write(colour_in),
.adress_write(write_in_good),
.adress_read(readout),
.colour_read(colour_3),
.toggle (~toggle)
);

always_comb begin
if(toggle) begin
colour_out = colour_3;
end else begin
colour_out = colour_2;
end
if(memwriter_2) begin 
write_in_good = clear;
end else begin
write_in_good = write_in;
end
end

always_ff @(posedge clk_pix) begin

hsync_2 <= hsync_1;
vsync_2 <= vsync_1;
hsync_out <= hsync_2;
vsync_out <= vsync_2;
active_2 <= active_1;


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

