module regfile (d_out, d_in, addr_in, r_w, clk);
    output [7:0] d_out;
    input  [7:0] d_in;
    input  [3:0] addr_in;
    input  clk, r_w;

    wire [15:0] we_decoded;
    genvar g;
    generate  //"Repeat this hardware many times"
        for (g = 0; g < 16; g = g + 1) begin : we_gen
            assign we_decoded[g] = r_w && (addr_in == g); //decoder
        end
    endgenerate

    wire [7:0] q_array [15:0]; //this stores the outputs of all registers.
    genvar r, b;
    generate
        for (r = 0; r < 16; r = r + 1) begin : reg_row //registers
            for (b = 0; b < 8; b = b + 1) begin : bit_col // bits
                dff_bit U_DFF (
                    .d   (d_in[b]),
                    .clk (clk),
                    .we  (we_decoded[r]),
                    .q   (q_array[r][b])
                );
            end
        end
    endgenerate

    assign d_out = q_array[addr_in]; //for reading
