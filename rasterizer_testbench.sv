module rasterizer_testbench();

logic clk_1;
logic starter;
logic [14:0] adress;
logic [8:0] colour;
logic mem;
logic signed[9:0]  vx_4, vy_4, vx_5, vy_5, vx_6, vy_6;
logic done_1;
logic [31:0] errors;
int count = 0;

rasterizer dut(.vx_1 (vx_4), .vy_1 (vy_4),
.vx_2 (vx_5), .vy_2 (vy_5),
.vx_3 (vx_6), .vy_3 (vy_6),
.colour_in (9'b110101110), .clk(clk_1),
.start (starter), .output_adress (adress),
.colour_out (colour), .memwrite (mem), .done (done_1)
); 


always
begin
clk_1 = 1;
#5;
clk_1 = 0;
#5;
end

initial 
begin
errors = 0;
count = 0;
vx_4 = 0;
vy_4 = 0;
vx_5 = 11;
vy_5 = 0;
vx_6 = 0;
vy_6 = 9;
@(negedge clk_1) begin 
starter = 1;
end
@(negedge clk_1) begin
starter = 0;
end
@(posedge done_1) begin
@(negedge clk_1) begin
@(negedge clk_1) begin
if(count != 61) begin
errors = errors +1;
end
vx_4 = 22;
vy_4 = 12;
vx_5 = 30;
vy_5 = 10;
vx_6 = 20;
vy_6 = 19;
count = 0;
@(negedge clk_1) begin 
starter = 1;
end
@(negedge clk_1) begin
starter = 0;
end
end
@(posedge done_1) begin
@(negedge clk_1) begin
@(negedge clk_1) begin
if(count != 29) begin
errors = errors +1;
end
end
end
end
end
end
$display("Errors = %d", errors);
$finish;
end


always @(negedge clk_1) begin
if(mem) begin
count = count + 1;
end
end
endmodule