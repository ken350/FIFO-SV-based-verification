package shared_package;
    parameter FIFO_WIDTH = 16;
    parameter FIFO_DEPTH = 8;
    localparam max_fifo_addr = $clog2(FIFO_DEPTH);

    event mon ;
    event mon_rst;

    int correct_count;
    int error_count;
    bit test_finished;
endpackage