`include "config.svh"

module lab_top
(
 input        clk,
 input        key, 
 output logic led,
 );

   assign led = key;
   
endmodule

