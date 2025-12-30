module andor(A,B,C,D,Y);
	input A,B,C,D;		//inputs for the circuit are a,b,c,d
	output Y;			//y is the output of the circuit
	wire and_op1,and_op2;
		and g1(and_op1,A,B);		//g1 represents an and gate
		and g2(and_op2,C,D); 		//g2 represents an and gate 
		or g3(Y,and_op1,and_op2);   	//g3 represents the or gate
endmodule

module test_andor;
	reg a,b,c,d;	//a,b,c,d treated as data storage elements
	wire y;
	andor ao(a,b,c,d,y);
	initial			//initial processes execute only once
	begin
		$dumpfile("diagram_test.vcd");
		$dumpvars(0,test_andor);
		a=0;b=1;c=1;d=1;		//for the first 10ns a,b,c,d have the values 0,1,1,1
		  #10;
		$display("Time=%0t a=%b b=%b c=%b d=%b | Y=%b", $time, a, b, c, d, y);
		a=0;b=0;c=1;d=0;		//for the next 10ns a,b,c,d have the values 0,0,1,0
		  #10;
		$display("Time=%0t a=%b b=%b c=%b d=%b | Y=%b", $time, a, b, c, d, y);
		$finish;			 //$finish denotes the end of time duration for
	end					      //which input values are given to a,b,c
endmodule
	

