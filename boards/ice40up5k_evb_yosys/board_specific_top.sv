`include "config.svh"
`include "lab_specific_board_config.svh"
  
module board_specific_top
#(
  parameter clk_mhz = 20,
            pixel_mhz = 20,
  
            w_key   = 3,
            w_led   = 5,
  
            screen_width  = 640,
            screen_height = 480,

            w_red         = 4,
            w_green       = 4,
            w_blue        = 4,

            w_x           = $clog2 ( screen_width  ),
            w_y           = $clog2 ( screen_height )

)
(
 input  CLK,
 input  KEY,
 output LED,
 output P1A1,
 // PMOD 1A
 output  P1A1,
 output  P1A2,
 output  P1A3,
 output  P1A4,
 output  P1A7,
 output  P1A8,
 output  P1A9,
 output  P1A10,

 // PMOD 1B
 output  P1B1,
 output  P1B2,
 output  P1B3,
 output  P1B4,
 output  P1B7,
 output  P1B8,
 output  P1B9,
 output  P1B10
);
   wire clk;
   wire lab_led;
   wire rst;
   wire Vsync;
   assign P1B2 = Vsync;
   wire Hsync;
   assign P1B1 = Hsync;
   
   wire display_on;

   wire [w_x     - 1:0] x;
   wire [w_y     - 1:0] y;

   wire [w_red   - 1:0] red;
   wire [w_green - 1:0] green;
   wire [w_blue  - 1:0] blue;

   assign { P1A10, P1A9, P1A8, P1A7 } = display_on ? red : '0;
   assign { P1B10, P1B9, P1B8, P1B7 } = display_on ? green : '0;
   assign { P1A4,  P1A3, P1A2, P1A1 } = display_on ? blue : '0;
   
   wire slow_clk;
   wire slow_clk_local;

   localparam w_lab_key = w_key,
              w_lab_led = w_led;


   SB_PLL40_PAD #(
                  .FEEDBACK_PATH("SIMPLE"),
                  .DIVR(4'b0000),         // DIVR =  0
                  //.DIVF(7'b1010011),      // DIVF =  83
                  .DIVF(7'b0111000),      // DIVF =  83
                  .DIVQ(3'b101),          // DIVQ =  5
                  .FILTER_RANGE(3'b001)   // FILTER_RANGE = 1
                  ) uut (
                         .RESETB(1'b1),
                         .BYPASS(1'b0),
                         .PACKAGEPIN(CLK),
                         .PLLOUTCORE(clk)
                         );

   
   // instantiate slow clk generator
   slow_clk_gen #(.fast_clk_mhz(clk_mhz), 
                  .slow_clk_hz(1))
   i_slow_clk_gen
   (
    .slow_clk(slow_clk_local),
    .clk(clk),
    .rst(rst)
    );
   
   lab_top  
   #(
     .clk_mhz ( clk_mhz   ),
     .w_key   ( w_lab_key ),
     .w_led   ( w_lab_led ),

     .w_red         ( w_red          ),
     .w_green       ( w_green        ),
     .w_blue        ( w_blue         )
     
     )
     i_lab_top
     (
      .clk      ( clk       ),
      .key      ( lab_key   ),
      .led      ( lab_led   ),

      .x             ( x              ),
      .y             ( y              ),

      .red           ( red            ),
      .green         ( green          ),
      .blue          ( blue           )
      );

   wire [9:0] x10; assign x = x10;
   wire [9:0] y10; assign y = y10;

   vga
     # (
        .CLK_MHZ     ( clk_mhz     ),
        .PIXEL_MHZ   ( pixel_mhz   )
        )
   i_vga
     (
      .clk         ( clk         ),
      .rst         ( rst         ),
      .vsync       ( Vsync       ),
      .hsync       ( Hsync       ),
      .display_on  ( display_on  ),
      .hpos        ( x10         ),
      .vpos        ( y10         ),
      .pixel_clk   (             )
      );


   assign lab_key =  KEY;
   assign LED = lab_led;
   
endmodule
