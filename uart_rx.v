module uart_rx (
    input wire clk,
    input wire rst,
    input wire rx,

    output reg [7:0] data_out,
    output reg data_valid
);

    reg [3:0] bit_count;
    reg [7:0] shift_reg;
    reg receiving;

    always @(posedge clk) begin

        if (rst) begin

            data_out   <= 8'b0;
            data_valid <= 1'b0;
            bit_count  <= 4'd0;
            shift_reg  <= 8'b0;
            receiving  <= 1'b0;

        end

        else begin

            data_valid <= 1'b0;

            // Wait for start bit
            if (!receiving) begin

                if (rx == 1'b0) begin

                    receiving <= 1'b1;
                    bit_count <= 4'd0;

                end
            end

            else begin

                // Receive one bit
                shift_reg <= {rx, shift_reg[7:1]};

                bit_count <= bit_count + 1'b1;

                // Received 8 bits
                if (bit_count == 4'd7) begin

                    data_out <= {rx, shift_reg[7:1]};

                    data_valid <= 1'b1;

                    receiving <= 1'b0;

                end
            end
        end
    end

endmodule