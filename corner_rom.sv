module corner_rom(input logic [8:0] adress, input logic clk, output logic [15:0] corner);

logic [15:0] corners [0:511];

initial 
begin

$readmemh("cube.txt", corners);

end
always_ff @(posedge clk) begin

corner <= corners[adress];

end


endmodule