
## Tools Used

- **Icarus Verilog**: SystemVerilog simulation
- **GTKWave**: Waveform viewer 
- **Yosys**: Synthesis tool

## Quick Start

1. **Simulate**:
   ```bash
   make sim
   ```

2. **View waveforms**:
   ```bash
   make waves
   ```

3. **Synthesize**:
   ```bash
   make synth
   ```

## Project Structure

```
RISCV-Processor/
├── src/           # SystemVerilog source files
│   └── nand_gate.sv
├── tb/            # SystemVerilog testbenches
│   └── nand_gate_tb.sv
├── sim/           # Simulation files
├── synth/         # Synthesis outputs
├── waves/         # Waveform dumps
├── Makefile       # Build automation
└── README.md      # This file
```

## Commands

```bash
make sim MODULE=nand_gate     # Simulate
make waves MODULE=nand_gate   # View waveforms  
make synth MODULE=nand_gate   # Synthesize
make resources MODULE=nand_gate # Resource usage
make clean                    # Clean build files
make help                     # Show help
```

