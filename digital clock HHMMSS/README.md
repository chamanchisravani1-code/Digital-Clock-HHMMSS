# Digital Clock (HH:MM:SS) using Verilog HDL

## 📌 Project Overview

This project implements a **24-hour Digital Clock (HH:MM:SS)** using Verilog HDL.

The clock counts:
- Hours (00–23)
- Minutes (00–59)
- Seconds (00–59)

Each positive edge of the clock signal represents one second during simulation.

---

## Features

- 24-Hour Clock Format
- Hour Counter (00–23)
- Minute Counter (00–59)
- Second Counter (00–59)
- Synchronous Reset
- FPGA Compatible
- Easy Simulation

---

## Inputs

- clk
- reset

## Outputs

- hour [4:0]
- minute [5:0]
- second [5:0]

---

## Working

The clock increments:
1. Seconds from 00 to 59.
2. Minutes increase after every 60 seconds.
3. Hours increase after every 60 minutes.
4. After 23:59:59, the clock resets to 00:00:00.

---

## Project Files

- digital_clock.v
- digital_clock_tb.v
- simulation.png
- waveform.vcd

---

## Software Used

- Verilog HDL
- ModelSim
- Vivado Simulator
- Icarus Verilog
- GTKWave

---

## Author

Harshitha Gangireddy