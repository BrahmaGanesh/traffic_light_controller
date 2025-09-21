module tb_traffic_light_controller;
logic clk,rst_n;
logic red;
logic yellow;
logic green;

traffic_light_controller dut(.clk(clk),.rst_n(rst_n),.red(red),.yellow(yellow),.green(green));

typedef enum bit [1:0] {RED, YELLOW, GREEN} state_n;
state_n expected_state;

initial clk = 0;
always #5 clk = ~clk;
  
initial begin
  rst_n = 0;
  expected_state = RED;
  #10 rst_n =1;
  
  repeat(10)begin
    @(posedge clk);
    case(expected_state)
      RED : assert(red && !yellow && !green) else $error("Red is failed [%0t]",$time);
      YELLOW : assert(!red && yellow && !green) else $error("Yellow is failed [%0t]",$time);
      GREEN : assert(!red && !yellow && green) else $error("Green is failed [%0t]",$time);
    endcase
    
    case(expected_state)
      RED : expected_state = YELLOW;
      YELLOW : expected_state = GREEN;
      GREEN : expected_state = RED;
    endcase
  end
  $display("Test completed successfully.");
  $finish;
end
initial begin
  $dumpfile("traffic_light_controller.vcd");
  $dumpvars(0,tb_traffic_light_controller);
end
endmodule