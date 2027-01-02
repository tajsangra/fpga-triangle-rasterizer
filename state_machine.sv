module state_machine(input logic  [15:0] adressin, input logic clk, done, framestart, output logic [14:0] clear, output logic [8:0] colour_out, output logic memwrite,  
output logic signed[9:0]  vx_1, vy_1, vx_2, vy_2, vx_3, vy_3, output logic start, output logic toggle, output logic [8:0] adressout);

logic [2:0] present_state;
int framecount = 0;
int triangle_count = 0;

int corner_count = 0;
int a;
int b;
int c;
logic [8:0] tri_colour;

always_ff @(posedge clk) begin
	if(present_state == 3'b000) begin
		clear <= clear + 1;
			if(clear == 19199) begin 
				clear <= 0;
				present_state <= 3'b001;
			end
	end
	else if(present_state == 3'b001) begin
		if(corner_count == 0) begin
			adressout <= a + framecount * 8;
			corner_count <= corner_count + 1;
		end
		else if(corner_count == 1) begin
			adressout <= b + framecount * 8;
			corner_count <= corner_count + 1;
		end
		else if(corner_count == 2) begin
			adressout <= c + framecount * 8;
			vx_1 <= adressin[15:8];
			vy_1 <= adressin[7:0];
			corner_count <= corner_count + 1;
		end
		else if(corner_count == 3) begin
			vx_2 <= adressin[15:8];
			vy_2 <= adressin[7:0];
			corner_count <= corner_count + 1;
		end
		else if(corner_count == 4) begin
			vx_3 <= adressin[15:8];
			vy_3 <= adressin[7:0];
			corner_count <= 0;
			present_state <= 3'b010; 
		end
	end
	else if(present_state == 3'b010) begin
		present_state <= 3'b100;
	end
	else if(present_state == 3'b100) begin
		if(done) begin
			triangle_count <= triangle_count + 1;
			present_state <= 3'b001; 
			if(triangle_count == 11) begin
				triangle_count <= 0;
				present_state <= 3'b011;
			end
		end
	end
	else if(present_state == 3'b011) begin
		if(framestart) begin
			toggle <= ~toggle;
			framecount <= framecount +1;
			if(framecount == 63) begin
				framecount <= 0;
			end
			present_state <= 3'b000;
		end
	end
	else begin
		present_state <= 3'b000;
		clear <= 0;
		toggle <= 0;
	end
end

always_comb begin
	case (triangle_count) 
			0: begin 
		a = 0;
		b = 1;
		c = 2;
		tri_colour = 9'b111_000_000;
		end
		1: begin 
		a = 0;
		b = 2;
		c = 3;
		tri_colour = 9'b111_000_000;
		end
		2: begin 
		a = 5;
		b = 4;
		c = 7;
		tri_colour = 9'b000_111_000;
		end
		3: begin 
		a = 5;
		b = 7;
		c = 6;
		tri_colour = 9'b000_111_000;
		end
		4: begin 
		a = 4;
		b = 0;
		c = 3;
		tri_colour = 9'b000_000_111;
		end
		5: begin 
		a = 4;
		b = 3;
		c = 7;
		tri_colour = 9'b000_000_111;
		end
		6: begin 
		a = 1;
		b = 5;
		c = 6;
		tri_colour = 9'b111_111_000;
		end
		7: begin 
		a = 1;
		b = 6;
		c = 2;
		tri_colour = 9'b111_111_000;
		end
		8: begin 
		a = 4;
		b = 5;
		c = 1;
		tri_colour = 9'b111_011_000;
		end
		9: begin 
		a = 4;
		b = 1;
		c = 0;
		tri_colour = 9'b111_011_000;
		end
		10: begin 
		a = 3;
		b = 2;
		c = 6;
		tri_colour = 9'b111_000_111;
		end
		11: begin 
		a = 3;
		b = 6;
		c = 7;
		tri_colour = 9'b111_000_111;
		end
		default: begin 
		a = 0;
		b = 0;
		c = 0;
		tri_colour = 9'b000_000_000;
		end
	endcase
end


always_comb begin
if(present_state == 3'b000) begin
	colour_out = 9'd0;
	memwrite = 1'b1; 
	start = 1'b0;
end else if(present_state == 3'b010) begin
	colour_out = tri_colour;
	memwrite = 1'b0; 
	start = 1'b1;
end
else begin
	colour_out = tri_colour;
	memwrite = 1'b0; 
	start = 1'b0;
end
end
endmodule