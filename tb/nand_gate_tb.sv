// SystemVerilog testbench for NAND gate using Icarus Verilog
module nand_gate_tb;

    // Test signals
    logic a, b;
    logic y;
    
    // DUT instantiation
    nand_gate dut (
        .a(a),
        .b(b), 
        .y(y)
    );
    
    // Test procedure
    initial begin
        $display("=== SystemVerilog NAND Gate Test ===");
        $display("Time\tA\tB\tY\tExpected\tStatus");
        $display("----\t-\t-\t-\t--------\t------");
        
        // Test case 1: A=0, B=0, Expected Y=1
        a = 1'b0; b = 1'b0;
        #10; // Wait for combinational logic to settle
        $display("%0t\t%b\t%b\t%b\t%b\t\t%s", $time, a, b, y, 1'b1, (y === 1'b1) ? "PASS" : "FAIL");
        
        // Test case 2: A=0, B=1, Expected Y=1
        a = 1'b0; b = 1'b1;
        #10;
        $display("%0t\t%b\t%b\t%b\t%b\t\t%s", $time, a, b, y, 1'b1, (y === 1'b1) ? "PASS" : "FAIL");
        
        // Test case 3: A=1, B=0, Expected Y=1
        a = 1'b1; b = 1'b0;
        #10;
        $display("%0t\t%b\t%b\t%b\t%b\t\t%s", $time, a, b, y, 1'b1, (y === 1'b1) ? "PASS" : "FAIL");
        
        // Test case 4: A=1, B=1, Expected Y=0
        a = 1'b1; b = 1'b1;
        #10;
        $display("%0t\t%b\t%b\t%b\t%b\t\t%s", $time, a, b, y, 1'b0, (y === 1'b0) ? "PASS" : "FAIL");
        
        // Summary
        $display("\nNAND Gate Truth Table (Reference):");
        $display("A | B | Y");
        $display("--|---|--");
        $display("0 | 0 | 1");
        $display("0 | 1 | 1");
        $display("1 | 0 | 1");
        $display("1 | 1 | 0");
        
        $display("\nSystemVerilog testbench completed successfully!");
        $finish;
    end
    
    // Generate VCD file for waveform viewing
    initial begin
        $dumpfile("nand_gate.vcd");
        $dumpvars(0, nand_gate_tb);
    end

endmodule
