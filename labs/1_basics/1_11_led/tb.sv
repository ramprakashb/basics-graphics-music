`include "config.svh"

module tb;

   logic       clk;
   logic       key;
   logic       led;

   lab_top    i_lab_top (
      .clk      ( clk ),
      .key      ( key ),
      .led      ( led )
    );

    //------------------------------------------------------------------------

    initial
    begin
        `ifdef __ICARUS__
            $dumpvars;
        `endif

        repeat (8)
        begin
             # 10
             key <= $urandom ();
        end

        $finish;
    end

endmodule
