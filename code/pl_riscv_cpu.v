
module pl_riscv_cpu (
    input         clk, reset,
    input         Ext_MemWrite,
    input  [31:0] Ext_WriteData, Ext_DataAdr,
    output        MemWrite,
    output [31:0] WriteData, DataAdr, ReadData,
    output [31:0] PCW, Result, ALUResultW, WriteDataW
);

wire [31:0] Instr, PC;
wire [31:0] DataAdr_rv32, WriteData_rv32;
wire [2:0]  StoreFunct3;
wire        MemWrite_rv32;

// Pipelined RISC-V CPU
riscv_cpu rvcpu (
    .clk(clk),
    .reset(reset),
    .PC(PC),
    .Instr(Instr),
    .MemWrite(MemWrite_rv32),
    .Mem_WrAddr(DataAdr_rv32),
    .Mem_WrData(WriteData_rv32),
    .ReadData(ReadData),
    .Result(Result),
    .funct3(StoreFunct3),
    .PCW(PCW),
    .ALUResultW(ALUResultW),
    .WriteDataW(WriteDataW)
);

// Instruction memory: actual port names are instr_addr and instr
instr_mem instrmem (
    .instr_addr(PC),
    .instr(Instr)
);

// Data memory: actual output port is rd_data_mem
data_mem datamem (
    .clk(clk),
    .wr_en(MemWrite),
    .funct3(StoreFunct3),
    .wr_addr(DataAdr),
    .wr_data(WriteData),
    .rd_data_mem(ReadData)
);

// External memory override (preserved)
assign MemWrite =
    (Ext_MemWrite && reset) ? 1'b1 : MemWrite_rv32;

assign WriteData =
    (Ext_MemWrite && reset) ? Ext_WriteData : WriteData_rv32;

assign DataAdr =
    reset ? Ext_DataAdr : DataAdr_rv32;

endmodule
