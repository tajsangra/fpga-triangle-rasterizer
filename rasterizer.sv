module rasterizer(input logic signed[9:0]  vx_1, vy_1, vx_2, vy_2, vx_3, vy_3, input logic [8:0] colour_in,
 input logic clk, start, output logic done, output logic [14:0] output_adress, output logic [8:0] colour_out, output logic memwrite);


int xmin;
int ymin;
int xmax;
int ymax; 
int x;
int y;
logic busy = 1'b0;
assign colour_out = colour_in;

always_comb begin
xmin = vx_3;
xmax = vx_3;
if(vx_1 < xmin) begin
xmin = vx_1;
end 
if(vx_2 < xmin) begin
xmin = vx_2;
end 
if(vx_1 > xmax) begin
xmax = vx_1;
end 
if(vx_2 > xmax) begin
xmax = vx_2;
end 
ymin = vy_3;
ymax = vy_3;
if(vy_1 < ymin) begin
ymin = vy_1;
end 
if(vy_2 < ymin) begin
ymin = vy_2;
end 
if(vy_1 > ymax) begin
ymax = vy_1;
end 
if(vy_2 > ymax) begin
ymax = vy_2;
end 
end

always_ff @(posedge clk) begin
memwrite <= 1'b0;
done <= 1'b0;
if(start) begin
x <= xmin;
y <= ymin;
busy <= 1'b1;
end else if(busy) begin
x <= x+1;

if((vx_2 - vx_1) * (y - vy_1) - (vy_2 - vy_1) * (x-vx_1) >= 0) begin
	if((vx_3 - vx_2) * (y - vy_2) - (vy_3 - vy_2) * (x-vx_2) >= 0) begin
		if((vx_1 - vx_3) * (y - vy_3) - (vy_1 - vy_3) * (x-vx_3) >= 0) begin
			output_adress <= x + y * 160;
			memwrite <= 1'b1;
		end 
	end
end

if(x == xmax) begin
x <= xmin;
y <= y+1;
end
if(y == ymax && x == xmax) begin
done <= 1'b1;
busy <= 1'b0;
end
end
end
endmodule