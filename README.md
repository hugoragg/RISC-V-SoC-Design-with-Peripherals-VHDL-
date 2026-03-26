# RISC-V SoC Design with Peripherals (VHDL)

## Overview

This project implements a complete **System-on-Chip (SoC)** based on a custom ICAI–RISC-V processor, developed in VHDL and deployed on an FPGA.

The system integrates multiple components designed throughout the course, including the processor core, memory, communication interfaces, and peripheral devices connected through a standard bus architecture.

This project represents the final integration of all previous laboratory work into a functional embedded system.

---

## System Description

The SoC is composed of:

* A custom **RISC-V processor (RV32I architecture)**
* **RAM memory** integrated with the processor
* A **bus interface (APB2)** for peripheral communication
* Multiple **input/output peripherals**
* A program written in **assembly** executed by the processor

The system is capable of interacting with external hardware (switches, LEDs, etc.) through memory-mapped I/O.

---

## Architecture

### Processor Core

The processor is based on the ICAI–RISC-V architecture and includes:

* Datapath and control unit
* Instruction execution stages
* Support for memory and peripheral access
* Modified control logic to handle peripheral communication (`dato_val` signal)

---

### Memory Integration

* RAM is separated from the processor core
* Memory access is controlled using address decoding:

  * `addr[31] = 0` → RAM access
  * `addr[31] = 1` → Peripheral access via APB2

This allows clean separation between memory and I/O space 

---

### APB2 Bus Interface

A custom APB2 bridge is implemented to connect the processor with peripherals.

Key features:

* Multiplexing between RAM and peripheral data paths
* Write enable logic for memory vs peripherals
* Support for multiple peripherals (scalable design)

The bridge acts as the communication layer between the CPU and external devices 

---

### Peripherals

The system includes at least:

* 8-bit input peripheral (switches)
* 8-bit output peripheral (LEDs)

Additional peripherals can be integrated, such as:

* UART (serial communication)
* Display modules

Each peripheral follows a standardized interface compatible with the APB2 bus 

---

### Software (Assembly Program)

A program written in assembly is executed on the processor to interact with the peripherals.

Example functionalities:

* Reading input values
* Writing output values
* Performing simple computations (e.g., transformations, arithmetic operations)

---

## Technologies and Tools

* VHDL
* Quartus II
* ModelSim (simulation)
* FPGA (DE1 board)
* RISC-V Assembly

---

## Project Structure

```bash id="0pf59x"
src/        → VHDL files (processor, datapath, control, bus, peripherals)
testbench/  → simulation and verification files
software/   → assembly programs
docs/       → diagrams and documentation
```

---

## Key Concepts Demonstrated

* System-on-Chip (SoC) design
* RISC-V processor architecture (RV32I)
* Bus-based communication (APB2)
* Memory-mapped I/O
* Hardware/software co-design
* Modular digital system design
* Verification using testbenches

---

## Simulation and Verification

The system is verified through testbenches that validate:

* Correct processor execution
* Proper memory access behavior
* Communication between processor and peripherals
* Functional correctness of the implemented program

Simulation is performed before FPGA deployment to ensure system reliability 

---

## FPGA Implementation

The complete SoC is synthesized and deployed on an FPGA, enabling real interaction with hardware components such as switches and LEDs.

---

## Possible Improvements

* Pipeline implementation for performance optimization
* Interrupt and exception handling
* Integration of additional peripherals (UART, timers, etc.)
* Expansion to a more advanced bus architecture

---

## Author

Hugo Raggini Paternain
