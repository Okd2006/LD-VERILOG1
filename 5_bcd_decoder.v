// Experiment 5: BCD Decoder 2-to-4
module bcddecoder2to4(b0,b1,d0,d1,d2,d3);
input b0,b1;             //inputs b0,b1 and outputs d0,d1,d2 and d3
output d0,d1,d2,d3;
wire t0,t1;
not n1(t0,b0);          //n1,n2 represent the NOT gates
not n2(t1,b1);         
and a0(d0,t0,t1);    //a0 represents an and gate , d0 output and t0,t1,inputs
and a1(d1,t0,b1);   //Similarly a1,a2,a3 represent the other AND gates
and a2(d2,b0,t1);  
and a3(d3,b0,b1);  
endmodule

module test;
reg b0,b1;
wire d0,d1,d2,d3;
bcddecoder2to4 bcdg(b0,b1,d0,d1,d2,d3);
initial
begin
$dumpfile("bcd.vcd");
$dumpvars(0,test);
b0 = 0; b1 = 0;                           //for the first 40ns b0,b1 have values 0,0
#40
b0 = 0; b1 = 1;                           //for the next 40ns b0,b1 have values 0,1
#40
b0 = 1; b1 = 0;                           //for the next 40ns b0,b1 have values 1,0
#40
b0 = 1; b1 = 1;                           //for the next 40ns b0,b1 have values 1,1
#40
$finish;
end
endmodule