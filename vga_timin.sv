module vga_timin(input logic clk_pix, locked, output logic hsync, vsync, framestart, active, output logic  [9:0] x, y);







always_comb begin
if(x > 639) begin
active = 1'b0;
end 
else if(y>479) begin
active = 1'b0;
end else begin
active = 1'b1;
end
if(x >= 656 && x <= 751) begin
hsync = 1'b0;
end else begin
hsync = 1'b1;
end
if(y >= 490 && y <= 491) begin
vsync = 1'b0;
end else begin
vsync = 1'b1;
end
if(x == 0 && y == 480) begin
framestart = 1'b1;
end else begin
framestart = 1'b0;
end
end


always_ff @(posedge clk_pix or negedge locked) begin

if(!locked)begin

x <= 'b0;
y <= 'b0;

end else begin

x <= x+1;


if(x == 799) begin
x <= 0;
y <= y + 1;
if(y == 524) begin
y<= 0;
end
end


end
end
endmodule