vlib work
vlog -f src_files.list +cover -covercells
vsim -voptargs=+acc work.top -cover 
run 0
add wave /top/fifo_if/*
coverage save fifo_sv.ucdb -onexit
run -all