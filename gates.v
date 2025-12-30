module gates(a,b,c,t0,t1,t2);	// start of module gates with following variables
	input a,b,c;		// the inputs to the given circuit are a,b,c
	output t0,t1,t2;	//the outputs from the gates are t0,t1,t2
	and ag(t0,a,b);	// and gate ag takes input a,b and gives output t0
	or og(t1,a,b);	// or gate og takes input a,b and gives output t1
	not notg(t2,c);	// not gate notg takes c as input and gives output t2
endmodule			//end of the module

module testbench;		//start of testbench
	reg a,b,c;   //a,b,c are data storage elements , synthesized to combinational circuit
	wire t0,t1,t2;    	//t0,t1,t2 are assigned to be connected
	gates g(a,b,c,t0,t1,t2);
	initial				//initial processes execute only once
	begin
	     $dumpfile("gates.vcd"); //Level set to 0 implies that all variables of module
	     $dumpvars(0,testbench);  //into the gates.vcd file(to show output in gtkwave)
	      a = 1'b0 ; b= 1'b0 ; c= 1'b0;	    //for the first 20ns inputs a,b,c are given values
	      #20;				       //0,0,1 represented by a single bit
	      $display("Time=%0t a=%b b=%b c=%b | t0(AND)=%b t1(OR)=%b t2(NOT)=%b", $time, a, b, c, t0, t1, t2);
	      a = 1'b0 ; b= 1'b1 ; c= 1'b0;	    //for the next 20ns inputs a,b,c are given values
	      #20;				      //0,1,0(single bit representation)
	      $display("Time=%0t a=%b b=%b c=%b | t0(AND)=%b t1(OR)=%b t2(NOT)=%b", $time, a, b, c, t0, t1, t2);
	      a = 1'b1 ; b= 1'b0 ; c= 1'b0;	    //for next 20ns a,b,c have the values 1,0,0 
	      #20;
	      $display("Time=%0t a=%b b=%b c=%b | t0(AND)=%b t1(OR)=%b t2(NOT)=%b", $time, a, b, c, t0, t1, t2);
	      a = 1'b1 ; b= 1'b1 ; c= 1'b0;	    //for next 20ns a,b,c have values 1,1,0
	      #20;
	      $display("Time=%0t a=%b b=%b c=%b | t0(AND)=%b t1(OR)=%b t2(NOT)=%b", $time, a, b, c, t0, t1, t2);
	      a = 1'b0 ; b= 1'b0 ; c= 1'b1;	    //for next 20ns a,b,c have values 0,0,1
	      #20;
	      $display("Time=%0t a=%b b=%b c=%b | t0(AND)=%b t1(OR)=%b t2(NOT)=%b", $time, a, b, c, t0, t1, t2);
	      a = 1'b0 ; b= 1'b0 ; c= 1'b0;	    //for next 20ns a,b,c have values 0,0,0
	      #20;
	      $display("Time=%0t a=%b b=%b c=%b | t0(AND)=%b t1(OR)=%b t2(NOT)=%b", $time, a, b, c, t0, t1, t2);
	      $finish;				    //$finish denotes the end of time duration for 
	end					      //which input values are given to a,b,c
endmodule
