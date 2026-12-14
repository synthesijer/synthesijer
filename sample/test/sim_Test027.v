`default_nettype none
  
module sim_Test027;
   
   reg clk   = 1'b0;
   reg reset = 1'b0;
   reg [31:0] counter = 32'h0;
   reg run_req = 1'b0;
   
   wire test_return;
   wire run_busy;
   
   Test027 u(
             .clk(clk),
             .reset(reset),
             .i_in(0),
             .i_we(0),
             .i_out(),
             .infinite_for_busy(),
             .infinite_for_req(0),
             .infinite_for_with_init_return(),
             .infinite_for_with_init_busy(),
             .infinite_for_with_init_req(0),
             .test_return(test_return),
             .test_busy(run_busy),
             .test_req(run_req)
	     );
   
   initial begin
      `ifdef DUMP_ENABLE
      $dumpfile("sim_Test027.vcd");
      $dumpvars();
      `endif
   end
   
   always #5
     clk <= !clk;

   always @(posedge clk) begin
      counter <= counter + 1;
      if(counter >= 3 && counter <= 8) begin
	 reset <= 1'b1;
      end else begin
	 reset <= 1'b0;
      end
      
      if(counter > 100)
	run_req <= 1'b1;
      if(counter > 10000 || (run_busy == 0 && counter > 105)) begin
	 if(test_return == 1) begin
            $display("Test027: TEST SUCCESS");
	 end else begin
            $display("Test027: TEST *** FAILURE ***");
            $fatal(1);
	 end
	 $finish;
      end
   end
   
endmodule // sim_Test027
`default_nettype wire
