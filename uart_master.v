module uart_master(
    input clk, reset,
    input [7:0] data,
    output reg tx,
    output reg done
);
    reg [3:0] bit_cnt;
    reg [9:0] shift_reg; // start + 8-bit data + stop

    always @(posedge clk or posedge reset) begin
        if(reset) begin
            tx <= 1;
            done <= 0;
            bit_cnt <= 0;
            shift_reg <= 10'b1111111111;
        end else begin
            shift_reg <= {1'b1, data, 1'b0}; // {stop, data, start}
            if(bit_cnt < 10) begin
                tx <= shift_reg[0];
                shift_reg <= {1'b1, shift_reg[9:1]};
                bit_cnt <= bit_cnt + 1;
            end else begin
                done <= 1;
                tx <= 1; // idle state
            end
        end
    end
endmodule

