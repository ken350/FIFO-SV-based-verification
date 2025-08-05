import shared_package::*;
import FIFO_transaction_pack::*;

module test(FIFO_IF.TEST fifo_if);
    
    FIFO_transaction dr_tr =new();

    initial begin
       
        assert_reset;
        repeat(5000)begin
            test_finished = 0;
            assert(dr_tr.randomize());
            
            fifo_if.rst_n = dr_tr.rst_n;
            fifo_if.wr_en = dr_tr.wr_en;
            fifo_if.rd_en = dr_tr.rd_en;
            fifo_if.data_in = dr_tr.data_in;
            ->mon;
            @(negedge fifo_if.clk);                   
        end
        
        test_finished = 1;
        ->mon;
   end

    task assert_reset;
        #0;
        fifo_if.rst_n = 0;
        ->mon;
        @(negedge fifo_if.clk);

        fifo_if.rst_n = 1;
        ->mon;
        @(negedge fifo_if.clk);

        fifo_if.rst_n = 0;
        ->mon;
        @(negedge fifo_if.clk);

        fifo_if.rst_n = 1;
        ->mon;
        @(negedge fifo_if.clk);
        
    endtask
endmodule