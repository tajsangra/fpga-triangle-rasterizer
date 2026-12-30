

module vga_timintestbench();
logic clk, reset;

logic [31:0] errors;

logic hsync, vsync, framestart, active;
logic  [9:0] x, y;


int hsync_low = 0;
int hsynccount = 0;
int vsynccount = 0;
int vsync_low = 0;
int active_count = 0;
int fcount = 0;
logic h;
logic v;
vga_timin dut(clk, reset, hsync, vsync, framestart, active, x , y);

always
begin
clk = 1;
#5;
clk = 0;
#5;
end

initial
begin 
errors = 0;

reset = 0;
#22;
reset = 1;

#8400000;
if(fcount != 2) begin
errors = errors +1;
$display("fcount = %d", fcount);
end
$display("Errors = %d", errors);
$finish;
end

always @(negedge clk) begin
if(reset) begin
hsynccount = hsynccount + 1;
vsynccount = vsynccount + 1;
if(active) begin
active_count = active_count + 1;
end
end
if(~hsync) begin
hsync_low = hsync_low + 1;
end
if(~vsync) begin
vsync_low = vsync_low + 1;
end

if(framestart) begin
fcount = fcount + 1;
end
end

always @(posedge hsync) begin
if(reset) begin
if(hsync_low  != 96) begin
errors = errors +1;
$display("hsync stayed low for %d ticks", hsync_low);
end
hsync_low = 0;
end
end
always @(negedge hsync) begin
if(h) begin
if(hsynccount  != 800) begin
errors = errors +1;
$display("hsync stayed high for %d ticks", hsynccount);
end
end else begin
h = 1'b1;
end
hsynccount = 0;
end
always @(negedge vsync) begin
if(v) begin
if(vsynccount  != 420000) begin
errors = errors +1;
$display("vsync stayed high for %d ticks", vsynccount);
end
end else begin
v = 1'b1;
end
vsynccount = 0;
end
always @(posedge vsync) begin
if(reset) begin
if(vsync_low  != 1600) begin
errors = errors +1;
$display("vsync stayed low for %d ticks", vsync_low);
end
vsync_low = 0;
end
end
always @(posedge framestart) begin
if(active_count != 307200) begin
errors = errors +1;
$display("active stayed high for %d ticks", active_count);
end
active_count = 0;
end
endmodule

