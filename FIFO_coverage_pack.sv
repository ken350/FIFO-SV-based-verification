package FIFO_coverage_pack;
    import shared_package::*;
    import FIFO_transaction_pack::*;

    class FIFO_coverage;

        FIFO_transaction F_cvg_txn = new();

        //covergroup
        covergroup cv_gr;
            write_en_cv: coverpoint F_cvg_txn.wr_en;
            read_en_cv : coverpoint F_cvg_txn.rd_en;

            //outputs_coverpoints
            wr_ack_lab      : coverpoint F_cvg_txn.wr_ack;
            overflow_lab    : coverpoint F_cvg_txn.overflow;
            full_lab        : coverpoint F_cvg_txn.full; 
            empty_lab       : coverpoint F_cvg_txn.empty; 
            almostfull_lab  : coverpoint F_cvg_txn.almostfull; 
            almostempty_lab : coverpoint F_cvg_txn.almostempty; 
            underflow_lab   : coverpoint F_cvg_txn.underflow; 


            //crossing coverage and final purpose
            wr_ack_flag:
            cross write_en_cv ,read_en_cv , wr_ack_lab iff (F_cvg_txn.rst_n) {
                ignore_bins ack_writing_is_off_c1 = binsof(write_en_cv) intersect{0} && binsof(read_en_cv) intersect{0} && binsof(wr_ack_lab) intersect {1};
                ignore_bins ack_writing_is_off_c2 = binsof(write_en_cv) intersect{0} && binsof(read_en_cv) intersect{1} && binsof(wr_ack_lab) intersect {1};
            }

            overflow_flag:
            cross write_en_cv,read_en_cv , overflow_lab iff(F_cvg_txn.rst_n) {
                ignore_bins overflow_never_reading = binsof(write_en_cv) intersect{0} && binsof(read_en_cv) intersect{1} && binsof(overflow_lab) intersect{1};
                ignore_bins o_o_no_op_no_falgs = binsof(write_en_cv) intersect{0} && binsof(read_en_cv) intersect{0} && binsof(overflow_lab) intersect{1};
            }

            full_flag:
            cross write_en_cv,read_en_cv , full_lab iff(F_cvg_txn.rst_n) {
                ignore_bins corners_up_border_1 = binsof(write_en_cv) intersect{0} && binsof(read_en_cv) intersect{1} && binsof(full_lab) intersect{1};
                ignore_bins corners_up_border_2 = binsof(write_en_cv) intersect{1} && binsof(read_en_cv) intersect{1} && binsof(full_lab) intersect{1};
            }

            empty_flag:
            cross write_en_cv,read_en_cv , empty_lab iff(F_cvg_txn.rst_n) {
                ignore_bins corners_down_borders_1 = binsof(write_en_cv) intersect{1} && binsof(read_en_cv) intersect{1} && binsof(empty_lab) intersect{1};
                ignore_bins corners_down_borders_2 = binsof(write_en_cv) intersect{1} && binsof(read_en_cv) intersect{0} && binsof(empty_lab) intersect{1};
            }

            almostfull_flag:
            cross write_en_cv,read_en_cv  , almostfull_lab iff(F_cvg_txn.rst_n);

            almostempty_flag:
            cross write_en_cv ,read_en_cv , almostempty_lab iff(F_cvg_txn.rst_n);
       

            underflow_flag:
            cross write_en_cv,read_en_cv  , underflow_lab iff(F_cvg_txn.rst_n) {
                ignore_bins underflow_never_write = binsof(write_en_cv) intersect{1} && binsof(read_en_cv) intersect{0} && binsof(underflow_lab) intersect{1};
                ignore_bins o_o_no_op_no_falgs = binsof(write_en_cv) intersect{0} && binsof(read_en_cv) intersect{0} && binsof(underflow_lab) intersect{1};
            }

        endgroup

        function new();
            cv_gr = new();
        endfunction

        function void sample_data(FIFO_transaction F_txn);
            F_cvg_txn = F_txn;
            cv_gr.sample;
        endfunction
    endclass
endpackage
