module framebuffer(input logic clk, memwrite, 
input logic [8:0] colour_write, 
input logic [14:0] adress_write, adress_read, 
output logic [8:0] colour_read);


logic [8:0] mem [19199:0];

always_ff @(posedge clk) begin
if(memwrite) begin
	mem[adress_write] <= colour_write;
end
colour_read <= mem[adress_read];
end


endmodule