# Vending Machine Controller (FSM)

This project implements a vending machine controller using Finite State Machine (FSM) design in Verilog HDL. The system is simulated and verified using Xilinx Vivado.

## 🛠️ Tools Used

- Verilog HDL
- Xilinx Vivado

## 📌 Project Description

The vending machine accepts ₹5 and ₹10 coins and dispenses a product when the total inserted amount reaches ₹15.

## ⚙️ FSM Design

The system is designed using a Finite State Machine with the following states:

- S0 → Initial state (₹0)
- S5 → ₹5 inserted
- S10 → ₹10 inserted

## 🔄 Working

- Coin inputs (`coin_5`, `coin_10`) change the state of the machine
- When the total amount reaches ₹15, the machine dispenses the product
- After dispensing, the system resets to the initial state

## 🧪 Testbench

A testbench (`vending_machine_tb.v`) is included to verify the functionality of the system using different coin combinations:

- ₹5 + ₹5 + ₹5
- ₹10 + ₹5
- ₹10 + ₹10

## 📂 Repository Structure

- `vending_machine.v` → FSM design (main module)
- `vending_machine_tb.v` → Testbench for simulation
- `Vending_Machine_Report.pdf` → Simulation output

## 📊 Results

The design was successfully simulated in Vivado and verified using waveform analysis to ensure correct state transitions and output behavior.

## 🎯 Learning Outcomes

- Understanding of Finite State Machines (FSM)
- Verilog-based hardware design
- Simulation and testing using testbench
