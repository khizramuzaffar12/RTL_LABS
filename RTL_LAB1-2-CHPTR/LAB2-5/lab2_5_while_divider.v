/*module divider_by3 (
    input              clk,
    input              reset_n,      // Active-low reset
    input      [15:0]  din,
    output reg [14:0]  result,
    output reg [1:0]   remainder
);

    reg [15:0] temp;

    always @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            temp      <= din;
            result    <= 15'd0;
            remainder <= 2'd0;
        end
        else begin
            if (temp >= 3) begin
                temp   <= temp - 3;
                result <= result + 1;
            end
            else begin
                remainder <= temp[1:0];

                // Reload for next division
                temp   <= din;
                result <= 15'd0;
            end
        end
    end

endmodule
*/
module divider_by3 (
    input              clk,
    input              reset_n,      // Active-low reset
    input      [15:0]  din,
    output reg [14:0]  result,
    output reg [1:0]   remainder
);
    reg [15:0] temp;
    reg [14:0] quotient;

    always @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            temp      <= din;
            quotient  <= 15'd0;
            result    <= 15'd0;
            remainder <= 2'd0;
        end
        else begin
            // While-loop: keep subtracting 3 as long as possible, all in one cycle
            temp     = din;
            quotient = 15'd0;
            while (temp >= 3) begin
                temp     = temp - 3;
                quotient = quotient + 1;
            end
            result    <= quotient;
            remainder <= temp[1:0];
        end
    end
endmodule
