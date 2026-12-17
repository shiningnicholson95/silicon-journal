// Testbench: drives every input combination into the AND gate
module and_tb;
  reg a, b;
  wire y;

  and_gate dut(.a(a), .b(b), .y(y));

  initial begin
    $dumpfile("and.vcd");
    $dumpvars(0, and_tb);
    a = 0; b = 0; #10;
    a = 0; b = 1; #10;
    a = 1; b = 0; #10;
    a = 1; b = 1; #10;
    $finish;
  end

  initial $monitor("t=%0t  a=%b b=%b -> y=%b", $time, a, b, y);
endmodule