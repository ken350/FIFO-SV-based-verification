import FIFO_scoreboard_pack::*;
import FIFO_transaction_pack::*;
import shared_package::*;
import FIFO_coverage_pack::*;

module monitor(FIFO_IF.MON fifo_if);
 
//create objects
    FIFO_coverage mon_cov = new();
    FIFO_transaction mon_tr = new(); 
    FIFO_scoreboard mon_sc = new();

    //sampling 
    initial begin
        
        forever begin

            @(mon);
            @(negedge fifo_if.clk);
            mon_tr.data_in = fifo_if.data_in;
            mon_tr.clk = fifo_if.clk; 
            mon_tr.rst_n = fifo_if.rst_n;
            mon_tr.wr_en = fifo_if.wr_en; 
            mon_tr.rd_en = fifo_if.rd_en;
            mon_tr.data_out = fifo_if.data_out;
            mon_tr.wr_ack = fifo_if.wr_ack; 
            mon_tr.overflow = fifo_if.overflow;
            mon_tr.full = fifo_if.full;
            mon_tr.empty = fifo_if.empty;
            mon_tr.almostempty = fifo_if.almostempty; 
            mon_tr.almostfull = fifo_if.almostfull;
            mon_tr.underflow = fifo_if.underflow;
        
            fork
                //thread one
                begin
                    mon_cov.sample_data(mon_tr);
                end

                //thread two
                begin
                    if(!fifo_if.rst_n)begin
                        mon_sc.checking_reset(mon_tr);        
                    end
                    else if(fifo_if.rst_n) begin
                        mon_sc.check_data(mon_tr);
                    end          
                end
            join
        
            if(test_finished == 1)begin
                $display("test summary: passed samples are %0d and failures are %0d",correct_count , error_count);
                
                if(error_count == 0)begin
                    $display("fifo project is ready  :)");
                end

                $stop;
            end

            
        end
    end
endmodule
















