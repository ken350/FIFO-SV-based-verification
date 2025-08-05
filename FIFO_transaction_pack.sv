package FIFO_transaction_pack;
    import shared_package::*;

    class FIFO_transaction;
        bit clk;
        rand bit wr_en , rd_en , rst_n;
        rand bit [FIFO_WIDTH-1:0]data_in;
        logic full, empty, almostfull, almostempty, overflow, underflow, wr_ack;
        logic [FIFO_WIDTH-1:0]data_out;

        int RD_EN_ON_DIST;
        int WR_EN_ON_DIST;

        function new(int RD_EN_ON_DIST_c = 30 , int WR_EN_ON_DIST_c = 70);
            RD_EN_ON_DIST = RD_EN_ON_DIST_c;
            WR_EN_ON_DIST = WR_EN_ON_DIST_c;
        endfunction

    
        //constrains 
        constraint assert_reset{
            rst_n dist {0:/2 , 1:/98};
        }

        constraint read_op{
            rd_en dist {1:/RD_EN_ON_DIST , 0:/(100-RD_EN_ON_DIST)};
        }

        constraint write_op{
            wr_en dist {1:/WR_EN_ON_DIST , 0:/(100-WR_EN_ON_DIST)};
        }
    endclass    
endpackage