import shared_package::*;

module top();
    
    bit clk;
    initial begin
        clk=0;
        forever begin
            #5 clk = !clk;
        end
    end

    FIFO_IF fifo_if(clk);
    FIFO DUT(fifo_if);
    test tb(fifo_if);
    monitor mon(fifo_if);
endmodule
