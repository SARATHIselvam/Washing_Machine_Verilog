# Washing Machine Controller using Verilog HDL

FSM-based Washing Machine Controller designed using Verilog HDL.  
This project simulates the working of an automatic washing machine with multiple washing stages such as filling, washing, draining, rinsing, and spinning.

---

# 📌 Project Overview

This project implements a **Finite State Machine (FSM)** based washing machine controller capable of automating:

- Water filling
- Washing
- Draining
- Rinsing
- Spinning
- Completion indication

The design demonstrates core digital design concepts including:

- FSM architecture
- Sequential and combinational logic
- Timer/counter implementation
- State transition control
- RTL design methodology
- Simulation and verification

---

# ⚙️ Features

- FSM-based control architecture
- Automatic washing cycle management
- Water level monitoring
- Timer-based operation control
- Wash, rinse, and spin cycle implementation
- Start and reset functionality
- Modular RTL design
- Simulation-ready Verilog code

---

# 🧠 FSM Architecture

The controller operates through the following states:

```text
IDLE → FILL → WASH → DRAIN → RINSE → SPIN → DONE
```

---

# 📊 State Description

| State | Function |
|---|---|
| IDLE | Waiting for start signal |
| FILL | Filling water into machine |
| WASH | Washing clothes using motor |
| DRAIN | Draining dirty water |
| RINSE | Rinsing clothes with clean water |
| SPIN | High-speed spinning for drying |
| DONE | Washing process completed |

---

# 🏗️ Hardware Concepts Used

- Finite State Machine (Moore FSM)
- Flip-Flops
- Counters
- Combinational Logic
- Sequential Logic
- State Encoding
- Comparator Logic
- Control Signal Generation

---

# 🖥️ Inputs and Outputs

## Inputs

| Signal | Description |
|---|---|
| clk | System clock |
| reset | System reset |
| start | Start washing cycle |
| water_full | Water level sensor |

---

## Outputs

| Signal | Description |
|---|---|
| valve_on | Controls water inlet valve |
| motor_on | Controls washing motor |
| drain_on | Controls drain pump |
| spin_on | Controls spinning motor |
| done | Indicates completion |

---

# 🔄 State Transition Flow

```text
START
  ↓
FILL WATER
  ↓
WASH
  ↓
DRAIN
  ↓
RINSE
  ↓
SPIN
  ↓
DONE
```

---

# 🧾 Verilog Design Highlights

## FSM-Based Design

The controller uses a Moore FSM where outputs depend only on the current state.

## Timer Logic

A timer counter is used to control the duration of:

- Wash cycle
- Drain cycle
- Rinse cycle
- Spin cycle

## State Encoding

```verilog
localparam IDLE  = 3'b000,
           FILL  = 3'b001,
           WASH  = 3'b010,
           DRAIN = 3'b011,
           RINSE = 3'b100,
           SPIN  = 3'b101,
           DONE  = 3'b110;
```

---

# ▶️ Simulation

The design can be simulated using:

- ModelSim
- Vivado Simulator
- Icarus Verilog
- GTKWave

---

# 🧪 Testbench

The included testbench verifies:

- Reset operation
- State transitions
- Water fill detection
- Timer-based transitions
- Output signal behavior

---


# 📈 Future Improvements

- Multiple washing modes
- Door lock safety system
- Pause/Resume functionality
- LCD display integration
- Sensor-based automation
- FPGA implementation
- UART monitoring system
- Buzzer notification

---

# 🎯 Learning Outcomes

This project helps in understanding:

- FSM Design
- RTL Coding
- Verilog HDL
- Sequential Circuit Design
- Digital System Design
- FPGA-Based Controller Design
- Hardware Modeling

---

# 🛠️ Applications

- Smart Home Appliances
- Embedded Control Systems
- FPGA Mini Projects
- Digital Electronics Labs
- Automation Systems

---

# 📚 Technologies Used

- Verilog HDL
- FSM Architecture
- Digital Logic Design
- FPGA/RTL Design Flow

---

# 👨‍💻 Author

**Sarathi Selvam D**

- Electronics & Communication Engineering
- Interested in Digital Design, FPGA, RTL Design, and Embedded Systems

### Portfolio Links

- LinkedIn: https://www.linkedin.com/in/sarathi-selvam-d

---

# ⭐ Repository Goals

This repository is created for:

- Learning Verilog HDL
- Understanding FSM-based controllers
- Academic mini-project implementation
- FPGA and RTL practice
- Digital design experimentation

---

# 📜 License

This project is open-source and available for educational and learning purposes.
