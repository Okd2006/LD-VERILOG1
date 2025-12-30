// Experiment 11: Gates using Dataflow Modeling
module gates(input a,b,output[2:0]y);   // Circuit is described by means of their function.
assign y[2]= a & b;             //The first output y[2] is defined by 'AND' of a,b
assign y[1]= a |b;                //The output y[1] is defined by 'OR' of a,b
assign y[0]= ~a;                   //The output y[0] is defined by NOT of a
endmodule

module gates_tb;
wire [2:0]y;
reg a, b;
gates aon(a,b,y);
initial
begin
$dumpfile("gates_test.vcd");
$dumpvars(0,gates_tb);
a = 1'b0;                    //for first 50ns inputs a,b have values 0,0(represented by
b = 1'b0;                       //single bit)
#50;
a = 1'b0;                    //for next 50ns inputs a,b have values 0,1(represented by
b = 1'b1;                       //single bit)
#50;
a = 1'b1;                    //for next 50ns inputs a,b have values 1,0(represented by
b = 1'b0;                      //single bit)
#50;
a = 1'b1;                    //for next 50ns inputs a,b have values 1,1(represented by
b = 1'b1;                      //single bit)
#50;
$finish;
end
endmodule