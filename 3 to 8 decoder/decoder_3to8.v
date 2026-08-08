```verilog
// ============================================================
// 3-to-8 Decoder
//
// Input:
// A[2:0] - 3-bit binary input
//
// Output:
// Y[7:0] - 8-bit decoded output
//
// For each input combination, exactly one output is HIGH.
// ============================================================

module decoder_3to8 (
    input  wire [2:0] A,
    output reg  [7:0] Y
);

always @(*) begin

    // Default output
    Y = 8'b00000000;

    case (A)

        3'b000: Y = 8'b00000001;
        3'b001: Y = 8'b00000010;
        3'b010: Y = 8'b00000100;
        3'b011: Y = 8'b00001000;
        3'b100: Y = 8'b00010000;
        3'b101: Y = 8'b00100000;
        3'b110: Y = 8'b01000000;
        3'b111: Y = 8'b10000000;

        default: Y = 8'b00000000;

    endcase

end

endmodule
```
