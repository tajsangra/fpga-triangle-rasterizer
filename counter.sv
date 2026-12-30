module counter(input logic MAX10_CLK1_50, KEY, output logic [1:0] LED);





int count;
logic clk_pix;   
logic locked;  

assign LED[1] = locked; 
 
pll_ip pll_inst (
    .areset (~KEY),         
    .inclk0 (MAX10_CLK1_50),   
    .c0     (clk_pix),
    .locked (locked)
);




always_ff @(posedge clk_pix or negedge locked) begin

if(!locked)begin

count <= 0;
LED[0] <= 0;

end

else if(count == 25200000) begin
	count <= 0;
	if(~LED[0]) begin
		LED[0] <= 1'b1;
	end else begin
	LED[0] <= 1'b0;
end
end
else begin 
count <= count + 1;
end


end
endmodule