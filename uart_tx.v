module uart_tx (
    input wire clk,
    input wire rst,
    input wire tx_start,
    input wire [7:0] data_in,

    output reg tx,
    output reg busy
);

    reg [3:0] bit_count;
    reg [9:0] shift_reg;

    always @(posedge clk) begin

        if (rst) begin

            tx        <= 1'b1;
            busy      <= 1'b0;
            bit_count <= 4'd0;
            shift_reg <= 10'b1111111111;

        end

        else begin

            // Start transmission
            if (tx_start && !busy) begin

                // Stop bit + data + start bit
                shift_reg <= {1'b1, data_in, 1'b0};

                busy      <= 1'b1;
                bit_count <= 4'd0;

            end

            else if (busy) begin

                // Send one bit
                tx <= shift_reg[0];

                // Shift to next bit
                shift_reg <= {1'b1, shift_reg[9:1]};

                bit_count <= bit_count + 1'b1;

                // Finished 10 bits
                if (bit_count == 4'd9) begin

                    busy <= 1'b0;
                    tx   <= 1'b1;

                end
            end
        end
    end

endmodule