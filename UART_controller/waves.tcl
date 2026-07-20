database -open waves -into waves.shm -default
probe -create tb_uart_memory_top -all -depth all -memories
run
exit