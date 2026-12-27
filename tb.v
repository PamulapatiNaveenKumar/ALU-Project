`timescale 1ns/1ps

module tb;

reg [3:0] A;
reg [3:0] B;
reg [2:0] opcode;

wire [3:0] result;
wire carry;
wire zero;
wire overflow;

alu uut (
.A(A),
.B(B),
.opcode(opcode),
.result(result),
.carry(carry),
.zero(zero),
.overflow(overflow)
);

initial begin

// Create waveform file  
$dumpfile("dump.vcd");  
$dumpvars(0, tb);  

// ADD  
A = 4'b0011;  
B = 4'b0010;  
opcode = 3'b000;  
#10;  

// SUB  
opcode = 3'b001;  
#10;  

// AND  
opcode = 3'b010;  
#10;  

// OR  
opcode = 3'b011;  
#10;  

// XOR  
opcode = 3'b100;  
#10;  

// SHIFT LEFT  
opcode = 3'b101;  
#10;  

// SHIFT RIGHT  
opcode = 3'b110;  
#10;  

// DEFAULT  
opcode = 3'b111;  
#10;  

// Carry test  
A = 4'b1111;  
B = 4'b0001;  
opcode = 3'b000;  
#10;  

// Overflow test  
A = 4'b0111;  
B = 4'b0001;  
opcode = 3'b000;  
#10;  

// Zero flag test  
A = 4'b0010;  
B = 4'b0010;  
opcode = 3'b001;  
#10;  

// Subtraction borrow test  
A = 4'b0010;  
B = 4'b0101;  
opcode = 3'b001;  
#10;  

// Additional shift tests  
A = 4'b1011;  
B = 4'b0001;  
opcode = 3'b101;  
#10;  

opcode = 3'b110;  
#10;  

$display("ALU SIMULATION COMPLETED");  

#10;  
$finish;

end

endmodule
