# Traffic Light Controller (SystemVerilog)

## 📌 Overview
This project implements a simple **Traffic Light Controller FSM** in SystemVerilog and verifies it using a self-checking testbench.

## 🏗️ Design
- FSM with three states: `RED → YELLOW → GREEN → RED`
- Asynchronous reset
- `always_ff` and `always_comb` blocks

## 🧪 Testbench
- Uses **SystemVerilog Assertions** to validate each state
- Runs for 10 cycles and checks outputs
- Dumps waveform for visualization

## 📊 Simulation Waveform
![Traffic Light Waveform](waves/traffic_light_controller_wave.png)

## ▶️ How to Run
```bash
# Compile
iverilog -o traffic_light.vvp src/traffic_light_controller.sv tb/tb_traffic_light_controller.sv

# Run
vvp traffic_light.vvp

# View waveform
gtkwave traffic_light_controller.vcd

---