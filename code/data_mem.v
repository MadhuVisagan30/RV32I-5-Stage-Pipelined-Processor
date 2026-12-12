
module data_mem #(
    parameter DATA_WIDTH = 32,
    parameter ADDR_WIDTH = 32,
    parameter MEM_SIZE   = 64
) (
    input                       clk,
    input                       wr_en,
    input      [2:0]            funct3,
    input      [ADDR_WIDTH-1:0] wr_addr,
    input      [31:0]           wr_data,
    output reg [DATA_WIDTH-1:0] rd_data_mem
);

    localparam ADDR_BITS = $clog2(MEM_SIZE);

    reg [7:0] bank0 [0:MEM_SIZE-1];
    reg [7:0] bank1 [0:MEM_SIZE-1];
    reg [7:0] bank2 [0:MEM_SIZE-1];
    reg [7:0] bank3 [0:MEM_SIZE-1];

    wire [ADDR_BITS-1:0] word_addr =
        wr_addr[ADDR_BITS+1:2];

    // Synchronous memory-read outputs
    reg [7:0] b0, b1, b2, b3;
    reg [1:0] addr_low_q;
    reg [2:0] funct3_q;

    integer k;

    // Preserve the original zero initialization for testing.
    initial begin
        for (k = 0; k < MEM_SIZE; k = k + 1) begin
            bank0[k] = 8'b0;
            bank1[k] = 8'b0;
            bank2[k] = 8'b0;
            bank3[k] = 8'b0;
        end
    end

    // Read synchronously and perform byte-enabled writes.
    always @(posedge clk) begin
        b0 <= bank0[word_addr];
        b1 <= bank1[word_addr];
        b2 <= bank2[word_addr];
        b3 <= bank3[word_addr];

        addr_low_q <= wr_addr[1:0];
        funct3_q   <= funct3;

        if (wr_en) begin
            case (funct3)

                // SB
                3'b000: begin
                    case (wr_addr[1:0])
                        2'b00: bank0[word_addr] <= wr_data[7:0];
                        2'b01: bank1[word_addr] <= wr_data[7:0];
                        2'b10: bank2[word_addr] <= wr_data[7:0];
                        2'b11: bank3[word_addr] <= wr_data[7:0];
                    endcase
                end

                // SH
                3'b001: begin
                    if (!wr_addr[1]) begin
                        bank0[word_addr] <= wr_data[7:0];
                        bank1[word_addr] <= wr_data[15:8];
                    end
                    else begin
                        bank2[word_addr] <= wr_data[7:0];
                        bank3[word_addr] <= wr_data[15:8];
                    end
                end

                // SW
                3'b010: begin
                    bank0[word_addr] <= wr_data[7:0];
                    bank1[word_addr] <= wr_data[15:8];
                    bank2[word_addr] <= wr_data[23:16];
                    bank3[word_addr] <= wr_data[31:24];
                end

                default: ;
            endcase
        end
    end

    reg [7:0]  selected_byte;
    reg [15:0] selected_half;

    always @(*) begin
        case (addr_low_q)
            2'b00: selected_byte = b0;
            2'b01: selected_byte = b1;
            2'b10: selected_byte = b2;
            2'b11: selected_byte = b3;
            default: selected_byte = 8'b0;
        endcase

        if (addr_low_q[1] == 1'b0)
            selected_half = {b1, b0};
        else
            selected_half = {b3, b2};

        case (funct3_q)

            // LB
            3'b000:
                rd_data_mem = {
                    {24{selected_byte[7]}}, selected_byte
                };

            // LH
            3'b001:
                rd_data_mem = {
                    {16{selected_half[15]}}, selected_half
                };

            // LW
            3'b010:
                rd_data_mem = {b3, b2, b1, b0};

            // LBU
            3'b100:
                rd_data_mem = {24'b0, selected_byte};

            // LHU
            3'b101:
                rd_data_mem = {16'b0, selected_half};

            default:
                rd_data_mem = 32'b0;
        endcase
    end

endmodule
