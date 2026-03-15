# SRAM (Static Random Access Memory)

This project implements a **Static Random Access Memory (SRAM) module in Verilog**. SRAM is a type of memory used for **fast data storage and retrieval**, where data remains stored as long as power is supplied.

## 📌 Overview
SRAM is widely used in **processors, cache memory, and FPGA-based systems** due to its **high speed and low latency**. Unlike DRAM, SRAM does not require periodic refreshing, making it faster and simpler to access.

## ⚙️ Features
- Fast read and write operations
- No refresh cycle required
- Address-based memory access
- Synchronous memory design
- Efficient storage for temporary data

## 🏗️ Architecture
The SRAM module consists of the following key components:

- **Memory Array** → Stores the data values.
- **Address Lines** → Select the memory location to access.
- **Data Input** → Data written into the memory.
- **Data Output** → Data read from the memory.
- **Control Signals** → Manage read and write operations.

Basic Operation:
- **Write Operation** → Data is stored at the specified address.
- **Read Operation** → Data is retrieved from the specified address.

## 📂 Project Structure

```
.
├── dut.v        # SRAM design module
├── tb.v         # Testbench for simulation
├── README.md    # Project documentation
```

## ▶️ Simulation
The SRAM design can be simulated using common **Verilog simulation tools**, such as:

- ModelSim
- Vivado Simulator
- Icarus Verilog

Run the testbench to verify **read and write operations** of the SRAM.

## 🚀 Applications
SRAM is commonly used in:

- CPU cache memory
- Embedded systems
- FPGA-based designs
- High-speed memory buffers

## 👨‍💻 Author
Avronil
