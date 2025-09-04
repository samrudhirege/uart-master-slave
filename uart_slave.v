module uart_slave(
    input clk,
    input reset,
    input tx,
    output reg [7:0] received,
    output reg ready
);
    reg [3:0] bit_cnt;
    reg [9:0] shift_reg;
    reg receiving;

    always @(posedge clk or posedge reset) begin
        if(reset) begin
            received <= 0;
            bit_cnt <= 0;
            ready <= 0;
            receiving <= 0;
        end else begin
            if(!receiving && tx == 0) begin
                receiving <= 1; // start bit detected
                bit_cnt <= 0;
            end
            if(receiving) begin
                shift_reg <= {tx, shift_reg[9:1]};
                bit_cnt <= bit_cnt + 1;
                if(bit_cnt == 9) begin
                    received <= shift_reg[8:1]; // data bits
                    ready <= 1;
                    receiving <= 0;
                end
            end
        end
    end
endmodule

