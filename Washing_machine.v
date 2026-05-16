module Washing_machine(
	input clk,
	input rst,
	input start,
	input water_full,
	
	output reg valve_on,
	output reg motor_on,
	output reg drain_on,
	output reg spin_on,
	output reg done
);
	parameter IDLE = 3'b000,FILL = 3'b001,WASH = 3'b010,DRAIN = 3'b011,RINSE = 3'b100,SPIN = 3'b101,DONE = 3'b110;
				 
	reg [2:0] current_state, next_state;
	reg [3:0] timer;
	
	always @(posedge clk or posedge rst)
	begin
		
		if(rst)
			current_state <= IDLE;
		else
			current_state <= next_state;
	end
	
	always @(posedge clk or posedge rst)
	begin
		
		if(rst)
			timer <=0;
		else begin
			case(current_state)
				WASH:
					timer <= timer + 1;
				DRAIN:
					timer <= timer + 1;
				RINSE:
					timer <= timer + 1;
				SPIN:
					timer <= timer + 1;
				default:
					timer <= 0;
			endcase
		end
	end
	
	always @(*) begin
	
		case (current_state)
		
			IDLE:
			if(start)
				next_state = FILL;
			else
				next_state = IDLE;
				
			FILL:
			if(water_full)
				next_state = WASH;
			else
				next_state = FILL;
			
			WASH:
			if(timer == 4'd5)
				next_state = DRAIN;
			else
				next_state = WASH;
				
			DRAIN:
			if(timer == 4'd3)
				next_state = RINSE;
			else
				next_state = DRAIN;
			
			SPIN:
			if(timer == 4'd4)
				next_state = DONE;
			else
				next_state = SPIN;
			DONE:
				next_state = IDLE;
			default:
				next_state = IDLE;
		endcase
	end
	
	always @(*)
	begin
		valve_on =0;
		drain_on =0;
		motor_on =0;
		spin_on =0;
		done =0;
		
		case(current_state)
		FILL:
			valve_on =1;
			
		WASH:
			motor_on =1;
				
		DRAIN:
			drain_on =1;
			
		RINSE:
			valve_on =1;
			
		SPIN:
			spin_on =1;
		
		DONE:
			done = 1;
		endcase
	
	end

endmodule
