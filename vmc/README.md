# Vending Machine Controller using Verilog HDL

## Project Overview

This project implements a **Vending Machine Controller** using Verilog HDL and a Finite State Machine (FSM).

The vending machine dispenses a product costing **₹15**. It accepts only **₹5** and **₹10** coins.

### Coin Inputs
- `00` → No coin
- `01` → ₹5 coin
- `10` → ₹10 coin
- `11` → Invalid

The machine keeps track of the inserted amount and dispenses the product once ₹15 or more has been received.

---

## Features

- FSM-based controller
- Accepts ₹5 and ₹10 coins
- Dispenses product at ₹15
- Automatic reset after dispensing
- Active-high reset
- Simulation-ready
- Compatible with Vivado, ModelSim, Icarus Verilog, and GTKWave

---

## Inputs

| Signal | Description |
|---------|-------------|
| clk | System clock |
| rst | Active-high reset |
| coin[1:0] | Coin input |

---

## Outputs

| Signal | Description |
|---------|-------------|
| dispense | Product dispense signal |

---

## FSM States

| State | Amount |
|-------|--------|
| S0 | ₹0 |
| S5 | ₹5 |
| S10 | ₹10 |
| S15 | Dispense Product |

---

## Project Files

- vending_machine_controller.v
- vending_machine_controller_tb.v
- simulation_output.txt
- simulation_waveform.png

---

## Compile

```bash
iverilog vending_machine_controller.v vending_machine_controller_tb.v
```

Run

```bash
vvp a.out
```

Waveform

```bash
gtkwave vending_machine.vcd
```

---

## Applications

- Automatic Vending Machines
- Smart Ticket Machines
- Embedded Systems
- FPGA Design
- Digital Logic Projects

---

## Author

Your Name