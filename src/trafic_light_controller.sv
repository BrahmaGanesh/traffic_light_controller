module traffic_light_controller(
input clk,
input rst_n,
output reg red,
output reg yellow,
output reg green);
  
  typedef enum bit [1:0] {RED, YELLOW, GREEN} state_t;
  
  state_t state,next_state;
  
  always_ff @(posedge clk or negedge rst_n)begin
    if(!rst_n)
      state <= RED;
    else
      state <= next_state;
  end
  
  always_comb begin
    case(state)
      RED : next_state = YELLOW;
      YELLOW : next_state = GREEN;
      GREEN : next_state = RED;
      default : next_state = RED;
    endcase
  end
  
  always_comb begin
    red = ( state == RED );
    yellow = ( state == YELLOW );
    green = ( state == GREEN );
  end
endmodule