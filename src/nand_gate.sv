// Simple NAND Gate in SystemVerilog
// Basic 2-input NAND gate implementation

module nand_gate (
    input  logic a,    // Input A
    input  logic b,    // Input B
    output logic y     // Output Y = ~(A & B)
);

    // NAND gate logic
    assign y = ~(a & b);

endmodule
