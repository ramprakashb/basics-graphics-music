`include "config.svh"

module lab_top
  #(
    parameter clk_mhz       = 50,

              w_key         = 1,
              w_sw          = 8,
              w_led         = 1,

              screen_width  = 640,
              screen_height = 480,

              w_red         = 4,
              w_green       = 4,
              w_blue        = 4,

              w_x           = $clog2 ( screen_width  ),
              w_y           = $clog2 ( screen_height )
    
    )
   (
    input                        clk,
    input                        key,
    input [w_x - 1:0]            x,
    input [w_y - 1:0]            y,
 
    output logic                 led,
    output logic [w_red - 1:0]   red,
    output logic [w_green - 1:0] green,
    output logic [w_blue - 1:0]  blue
    );

   assign led = key;
   
endmodule

