package FIFO_scoreboard_pack;
    import shared_package::*;
    import FIFO_transaction_pack::*;

    class FIFO_scoreboard;
                
        logic [FIFO_WIDTH-1:0] data_out_ref;  
        logic [FIFO_WIDTH-1:0] queue_gm[$];
        int counter_gm;

        task check_data(FIFO_transaction ch_tr);

            reference_model(ch_tr);
            //checking
            if(ch_tr.data_out !== data_out_ref)begin
                $display(".........................error_info...........................");
                $display("at %0t: data_out is %0d but expected is %0d ",$time ,ch_tr.data_out ,data_out_ref);
                $display(".............................................................");
                error_count++;
            end
            else begin
                correct_count++;
                $display("--------------------------------correct_info-----------------------------------");
                $display("passed at %0t",$time);
                $display("data_out is %0d and expected is %0d",ch_tr.data_out ,data_out_ref);
                $display("---------------------------------------------------------------------------------");
            end
            
        endtask

        //functoins for flags
        function bit full_gm;
            if(counter_gm == FIFO_DEPTH)
                return 1;
        endfunction

        function bit empty_gm;
            if(counter_gm == 0)
                return 1;            
        endfunction


        task reference_model(FIFO_transaction rm_tr);
            begin
                if(!rm_tr.rst_n)
                    reset_and_delete;
                else if (rm_tr.wr_en && counter_gm < FIFO_DEPTH) begin
		            queue_gm.push_back(rm_tr.data_in);
                end

                if(!rm_tr.rst_n)
                    reset_and_delete;
                else if(rm_tr.rd_en && counter_gm != 0) begin
		            data_out_ref = queue_gm.pop_front;
                end

                if(!rm_tr.rst_n)
                    reset_and_delete;
                else if	(({rm_tr.wr_en, rm_tr.rd_en} == 2'b10) && !(full_gm)) 
			        counter_gm = counter_gm + 1;
		        else if ( ({rm_tr.wr_en, rm_tr.rd_en} == 2'b01) && !(empty_gm))
			        counter_gm = counter_gm - 1;
		        else if ( ({rm_tr.wr_en, rm_tr.rd_en} == 2'b11) && empty_gm)
			        counter_gm = counter_gm + 1;
		        else if ( ({rm_tr.wr_en, rm_tr.rd_en} == 2'b11) && full_gm)
			        counter_gm = counter_gm - 1;                        
            end
        endtask

    
        task reset_and_delete;
            counter_gm = 0;
            data_out_ref = 0;
            queue_gm.delete(); // no more writing
        endtask

        task checking_reset(FIFO_transaction ch_tr);
           reference_model(ch_tr);

            if(data_out_ref !== 0) begin
                $display(".........................error_info_for_reset...........................");
                $display("at %0t: data_out is %0d but expected is %0d",$time ,ch_tr.data_out ,data_out_ref);
                $display(".............................................................");
                error_count++;
            end
            else begin        
                $display("--------------------------------correct_info_for_reset-----------------------------------");
                $display("passed at %0t",$time);
                $display("data_out is %0d and expected is %0d",ch_tr.data_out ,data_out_ref);
                $display("---------------------------------------------------------------------------------");
                correct_count++;
            end
        endtask

    endclass
endpackage

