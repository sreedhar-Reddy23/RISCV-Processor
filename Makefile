# Simple SystemVerilog Digital Logic Makefile
# Uses Icarus Verilog for simulation, Yosys for synthesis

# Directories
SRC_DIR = src
TB_DIR = tb
SIM_DIR = sim
SYNTH_DIR = synth
WAVES_DIR = waves

# Default module
MODULE ?= nand_gate

# Source files
SOURCES = $(SRC_DIR)/$(MODULE).sv
TESTBENCH = $(TB_DIR)/$(MODULE)_tb.sv

# Simulation settings
SIM_EXEC = $(SIM_DIR)/$(MODULE)_sim
VCD_FILE = $(WAVES_DIR)/$(MODULE).vcd

.PHONY: all clean sim waves synth timing resources help

all: sim

# SystemVerilog simulation with Icarus Verilog
sim: $(SIM_EXEC)
	@echo "Running SystemVerilog simulation for $(MODULE)..."
	@mkdir -p $(WAVES_DIR)
	cd $(SIM_DIR) && ./$(MODULE)_sim
	@if [ -f "$(SIM_DIR)/$(MODULE).vcd" ]; then mv $(SIM_DIR)/$(MODULE).vcd $(WAVES_DIR)/; fi
	@echo "Simulation complete. Waveform: $(VCD_FILE)"

# Build simulation executable
$(SIM_EXEC): $(SOURCES) $(TESTBENCH)
	@echo "Building SystemVerilog simulation for $(MODULE)..."
	@mkdir -p $(SIM_DIR) $(WAVES_DIR)
	iverilog -g2012 -o $(SIM_EXEC) $(SOURCES) $(TESTBENCH)

# View waveforms
waves: 
	@echo "Opening waveforms in GTKWave..."
	@if [ -f "$(VCD_FILE)" ]; then \
		gtkwave $(VCD_FILE) & \
	else \
		echo "No waveform file found. Run 'make sim' first."; \
	fi

# Synthesis with Yosys
synth: $(SOURCES)
	@echo "Running synthesis with Yosys for $(MODULE)..."
	@mkdir -p $(SYNTH_DIR)
	yosys -p "read_verilog -sv $(SOURCES); \
		hierarchy -top $(MODULE); \
		proc; opt; \
		synth -top $(MODULE); \
		stat; \
		write_verilog $(SYNTH_DIR)/$(MODULE)_synth.v" \
		> $(SYNTH_DIR)/synthesis.log 2>&1
	@echo "Synthesis complete. Check $(SYNTH_DIR)/"

# Timing analysis
timing: synth
	@echo "Basic timing analysis for $(MODULE)..."
	yosys -p "read_verilog $(SYNTH_DIR)/$(MODULE)_synth.v; \
		hierarchy -top $(MODULE); \
		stat -width" \
		> $(SYNTH_DIR)/timing.log 2>&1

# Resource usage
resources: synth
	@echo "Resource utilization for $(MODULE):"
	@grep -A 10 "=== $(MODULE) ===" $(SYNTH_DIR)/synthesis.log

# Clean build files
clean:
	rm -rf $(SIM_DIR)/* $(SYNTH_DIR)/* $(WAVES_DIR)/*
	@echo "Cleaned build files"

# Help
help:
	@echo "Simple SystemVerilog Digital Logic Build System"
	@echo ""
	@echo "Usage: make [target] [MODULE=module_name]"
	@echo ""
	@echo "Examples:"
	@echo "  make sim MODULE=nand_gate       - Simulate NAND gate"
	@echo "  make synth MODULE=nand_gate     - Synthesize NAND gate" 
	@echo "  make waves MODULE=nand_gate     - View waveforms"
	@echo ""
	@echo "Targets:"
	@echo "  sim        - Run SystemVerilog simulation with Icarus Verilog"
	@echo "  waves      - View waveforms with GTKWave"
	@echo "  synth      - Synthesize with Yosys"
	@echo "  timing     - Basic timing analysis"
	@echo "  resources  - Show resource utilization"
	@echo "  clean      - Clean build files"
	@echo "  help       - Show this help"
	@echo ""
	@echo "Available modules:"
	@echo "  nand_gate  - Simple NAND gate"
	@echo ""
	@echo "Tools used:"
	@echo "  - Icarus Verilog: SystemVerilog simulation"
	@echo "  - GTKWave: Waveform viewing"
	@echo "  - Yosys: Synthesis"
