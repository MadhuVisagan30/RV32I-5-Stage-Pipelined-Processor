onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /tb/clk
add wave -noupdate /tb/reset
add wave -noupdate /tb/Ext_MemWrite
add wave -noupdate /tb/Ext_WriteData
add wave -noupdate /tb/Ext_DataAdr
add wave -noupdate /tb/WriteData
add wave -noupdate /tb/DataAdr
add wave -noupdate /tb/ReadData
add wave -noupdate /tb/MemWrite
add wave -noupdate /tb/PCW
add wave -noupdate /tb/Result
add wave -noupdate /tb/DataAdrW
add wave -noupdate /tb/WriteDataW
add wave -noupdate /tb/fault_instrs
add wave -noupdate /tb/i
add wave -noupdate /tb/fw
add wave -noupdate /tb/flag
add wave -noupdate -radix hexadecimal /tb/uut/datamem/wr_addr
add wave -noupdate -radix hexadecimal /tb/uut/datamem/wr_data
add wave -noupdate /tb/uut/datamem/wr_en
add wave -noupdate -radix binary /tb/uut/datamem/funct3
add wave -noupdate -radix hexadecimal {/tb/uut/datamem/data_ram[8]}
add wave -noupdate -radix hexadecimal {/tb/uut/datamem/data_ram[9]}
add wave -noupdate -radix hexadecimal {/tb/uut/datamem/data_ram[10]}
add wave -noupdate /tb/uut/datamem/wr_addr
add wave -noupdate /tb/uut/datamem/word_addr
add wave -noupdate /tb/uut/datamem/wr_data
add wave -noupdate /tb/uut/datamem/wr_en
add wave -noupdate /tb/uut/datamem/funct3
add wave -noupdate /tb/uut/datamem/rd_data_mem
add wave -noupdate {/tb/uut/datamem/data_ram[8]}
add wave -noupdate {/tb/uut/datamem/data_ram[9]}
add wave -noupdate {/tb/uut/datamem/data_ram[10]}
add wave -noupdate /tb/ReadData
add wave -noupdate /tb/MemWrite
add wave -noupdate /tb/DataAdr
add wave -noupdate /tb/WriteData
add wave -noupdate /tb/uut/rvcpu/dp/ALUResultE
add wave -noupdate /tb/uut/rvcpu/dp/ALUResultM
add wave -noupdate /tb/uut/rvcpu/dp/WriteDataE
add wave -noupdate /tb/uut/rvcpu/dp/WriteDataM
add wave -noupdate /tb/uut/rvcpu/dp/Funct3E
add wave -noupdate /tb/uut/rvcpu/dp/Funct3M
add wave -noupdate /tb/uut/rvcpu/dp/MemWriteE
add wave -noupdate /tb/uut/rvcpu/dp/MemWriteM
add wave -noupdate /tb/uut/rvcpu/dp/InstrD
add wave -noupdate {/tb/uut/rvcpu/dp/InstrD[6:0]}
add wave -noupdate /tb/uut/rvcpu/dp/MemWriteCtrl
add wave -noupdate /tb/uut/rvcpu/dp/MemWriteE
add wave -noupdate /tb/uut/rvcpu/dp/MemWriteM
add wave -noupdate /tb/uut/rvcpu/dp/Funct3D
add wave -noupdate /tb/uut/rvcpu/dp/Funct3E
add wave -noupdate /tb/uut/rvcpu/dp/Funct3M
add wave -noupdate /tb/uut/rvcpu/dp/ALUResultE
add wave -noupdate /tb/uut/rvcpu/dp/ALUResultM
add wave -noupdate /tb/i
add wave -noupdate /tb/PCW
add wave -noupdate /tb/MemWrite
add wave -noupdate /tb/DataAdr
add wave -noupdate /tb/WriteData
add wave -noupdate /tb/ReadData
add wave -noupdate /tb/uut/rvcpu/dp/MemWriteE
add wave -noupdate /tb/uut/rvcpu/dp/MemWriteM
add wave -noupdate /tb/uut/rvcpu/dp/ALUResultE
add wave -noupdate /tb/uut/rvcpu/dp/ALUResultM
add wave -noupdate /tb/uut/rvcpu/dp/WriteDataE
add wave -noupdate /tb/uut/rvcpu/dp/WriteDataM
add wave -noupdate /tb/uut/rvcpu/dp/Funct3E
add wave -noupdate /tb/uut/rvcpu/dp/Funct3M
add wave -noupdate /tb/uut/datamem/wr_en
add wave -noupdate /tb/uut/datamem/wr_addr
add wave -noupdate /tb/uut/datamem/wr_data
add wave -noupdate /tb/uut/datamem/funct3
add wave -noupdate /tb/uut/datamem/word_addr
add wave -noupdate /tb/uut/datamem/rd_data_mem
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {264557 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 213
configure wave -valuecolwidth 208
configure wave -justifyvalue left
configure wave -signalnamewidth 0
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ns
update
WaveRestoreZoom {254555 ps} {294246 ps}
