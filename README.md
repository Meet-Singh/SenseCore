# SenseCore
A parameterized INT8 AI accelerator with Verilog RTL implementation, Python-based verification, and ML-driven hardware optimization.

### AI + VLSI + Hardware-Software Integration

**Project:** SenseCore  
**Developer:** Meet Singh  
**Branch of Study:** Electronics and Communication Engineering  
**Work Progress Period:** 30 November – 6 December 2026

<<<<<<< Updated upstream
---

=======
>>>>>>> Stashed changes
## About SenseCore

SenseCore is a learning and development project focused on combining Artificial Intelligence, Machine Learning, Digital Electronics, and VLSI Design.

The main goal is to understand how a machine learning model can be converted into hardware using Verilog.

The project will eventually include:

- Machine Learning model development using Python.
- Conversion of model parameters into integer values.
- Hardware implementation using Verilog.
- Functional verification through testbenches.
- Hardware synthesis using Yosys.
- Hardware performance analysis.
- Machine Learning-based hardware optimization.

This project is being developed step by step, starting with basic digital circuits and gradually moving towards a complete neural network accelerator.

---

# Work Progress: 30 November – 6 December 2026

During this period, I focused on learning Verilog HDL, understanding digital circuit design, implementing counters and Finite State Machines (FSMs), and developing basic hardware components required for a neural network accelerator.

All experiments were implemented using Verilog and tested using Icarus Verilog. GTKWave was used to observe simulation waveforms.

## 1. Basic Digital Logic Circuits

### 1. AND Gate
An AND gate is a basic digital logic gate. Its output is HIGH (1) only when all its inputs are HIGH.

**What I learned:** Basic logic operations and Verilog module structure.

### 2. Half Adder
A Half Adder is a combinational circuit that adds two single-bit binary numbers and produces Sum and Carry outputs.

**What I learned:** Binary addition and basic arithmetic circuit design.

### 3. 2:1 Multiplexer (MUX)
A Multiplexer selects one of two input signals and sends the selected signal to the output based on a select input.

**What I learned:** Data selection and conditional logic in hardware.

### 4. Full Adder
A Full Adder adds three single-bit inputs: two data bits and one carry input. It produces Sum and Carry outputs.

**What I learned:** Carry handling and multi-bit binary addition.

### 5. 4-bit Ripple Carry Adder
A Ripple Carry Adder connects multiple Full Adders to add two 4-bit binary numbers. The carry output of one stage becomes the carry input of the next stage.

**What I learned:** Multi-bit arithmetic and carry propagation.

### 6. 4-bit Ripple Carry Adder Using Generate Loop
This version implements the Ripple Carry Adder using Verilog's `generate` construct instead of manually connecting every Full Adder.

**What I learned:** Reusable and structured hardware design using generate loops.

### 7. Signed 8-bit Adder
A signed adder performs addition on two 8-bit signed numbers using two's complement representation.

**What I learned:** Signed binary arithmetic and two's complement representation.

### 8. Signed 8-bit Multiplier
A signed multiplier multiplies two 8-bit signed numbers and produces a 16-bit result.

**What I learned:** Signed multiplication and the importance of output width in arithmetic hardware.

---

## 2. Sequential Circuits

### 9. D Flip-Flop
A D Flip-Flop stores one bit of data and updates its output at the active clock edge.

**What I learned:** Clock-based data storage and sequential logic.

### 10. Register with Enable
A register with enable stores new data only when its enable signal is HIGH. Otherwise, it retains its previous value.

**What I learned:** Controlled data storage and enable signals.

### 11. Register with Synchronous Reset
A synchronous reset register clears its stored data when the reset signal is HIGH at the active clock edge.

**What I learned:** Reset behaviour and initialization of sequential circuits.

---

## 3. Counters

### 12. 4-bit Up Counter
An up counter increases its stored value by one on every active clock edge.

**What I learned:** Counting operations, clock signals, and rollover behaviour.

### 13. 4-bit Down Counter
A down counter decreases its stored value by one on every active clock edge.

**What I learned:** Decrement operations and underflow behaviour.

### 14. 4-bit Up/Down Counter
An up/down counter can count upwards or downwards depending on a control signal.

**What I learned:** Direction-controlled counting and conditional sequential logic.

### 15. MOD-10 Counter
A MOD-10 counter counts from 0 to 9 and then returns to 0. It is commonly used in decimal counting applications.

**What I learned:** Limited-range counting and automatic rollover.

### 16. MOD-6 Counter
A MOD-6 counter counts from 0 to 5 and then returns to 0.

**What I learned:** Custom counter design and state-range control.

---

## 4. Finite State Machines (FSMs)

A Finite State Machine is a digital circuit that operates through a fixed number of states. It changes states depending on clock signals and input conditions.

FSMs are important for designing controllers in processors, digital systems, and hardware accelerators.

### 17. Moore FSM
A Moore FSM is a state machine in which the output depends only on the current state.

**Implementation:** A four-state processing controller with IDLE, LOAD, PROCESS, and DONE states.

**What I learned:** State registers, next-state logic, and state-based outputs.

### 18. Mealy FSM
A Mealy FSM is a state machine in which the output depends on the current state as well as the inputs.

**Implementation:** A processing controller with IDLE, LOAD, PROCESS, and DONE states.

**What I learned:** Input-dependent outputs and the difference between Moore and Mealy machines.

### 19. FSM State Encoding
State encoding is the process of assigning binary values to the different states of an FSM.

Three types were implemented:

- **Binary Encoding:** Uses fewer flip-flops by assigning compact binary values to states.
- **One-Hot Encoding:** Uses one flip-flop for each state, with only one state bit active at a time.
- **Gray Encoding:** Assigns state values so that only one bit changes between consecutive states.

**What I learned:** Different ways of representing FSM states and their hardware implications.

### 20. Mealy FSM Sequence Detector (1011)
A sequence detector identifies a particular sequence of input bits. This experiment detects the binary sequence `1011`.

Overlapping sequence detection was also implemented.

**What I learned:** Pattern detection, state transitions, and practical FSM applications.

### 21. Moore FSM Traffic Light Controller
A traffic light controller uses an FSM to control the sequence of traffic lights.

The implemented controller manages:
- North-South Green
- North-South Yellow
- East-West Green
- East-West Yellow

**What I learned:** Using FSMs to control real-world systems and implementing timed state transitions.

### 22. Mealy FSM Vending Machine
A vending machine controller accepts ₹5 and ₹10 coins and dispenses a product costing ₹15. It also handles the ₹5 change required when ₹20 is inserted.

**What I learned:** Input-based state transitions, transaction handling, and output generation.

### 23. Moore FSM Elevator Controller
An elevator controller manages movement between three floors using requests, direction control, and door operations.

**What I learned:** Designing a practical controller using states, inputs, and outputs.

---

## 5. Neural Network Hardware Building Blocks

These experiments started the transition from basic digital electronics towards the actual SenseCore neural network accelerator.

### 24. MAC Unit (Multiply-Accumulate Unit)
A MAC unit performs multiplication and adds the result to an accumulator.

It is one of the most important components in neural network hardware because neural networks perform many multiply-and-add operations.

**Implementation features:**
- Signed 8-bit inputs.
- Signed 16-bit multiplication result.
- Signed 32-bit accumulator.
- Enable control.
- Synchronous reset.
- Accumulator clear.

**What I learned:** Arithmetic hardware used in neural network computations.

### 25. MAC Exhaustive Verification
Exhaustive verification tests every possible combination of two signed 8-bit inputs.

Since each input has 256 possible values, a total of 65,536 input combinations were tested.

**What I learned:** Exhaustive testing and checking arithmetic hardware against expected results.

### 26. MAC Edge-Case Verification
This experiment tested special operating conditions of the MAC unit.

Test cases included:
- Reset operation.
- Accumulation.
- Negative multiplication.
- Enable disabled.
- Accumulator clear.
- Maximum positive product.
- Minimum negative input.
- Signed overflow.
- Reset and clear priority.

**What I learned:** Handling boundary conditions and verifying hardware reliability.

### 27. Weight ROM (Read-Only Memory)
A Weight ROM stores the weights used by a neural network. It provides a stored weight based on the supplied address.

An 8-location ROM containing signed 8-bit weights was implemented.

**What I learned:** Memory-based data storage and retrieving neural network weights in hardware.

### 28. ReLU Activation Unit
ReLU stands for Rectified Linear Unit. It is an activation function commonly used in neural networks.

Its operation is:

- If the input is negative, the output is zero.
- If the input is positive or zero, the output remains unchanged.

Mathematically:

`ReLU(x) = max(0, x)`

**What I learned:** Implementing a basic neural network activation function using Verilog.

The ReLU module was tested using directed test cases and all 256 possible signed 8-bit input values.

---

## Tools and Technologies Used

| Tool / Technology | Purpose |
|---|---|
| Verilog HDL | Digital hardware design |
| Icarus Verilog | Compiling and simulating Verilog designs |
| GTKWave | Viewing simulation waveforms |
| OSS CAD Suite | Digital hardware development environment |
| VS Code | Writing and managing code |
| Git | Version control |
| GitHub | Project storage and progress tracking |

---

## Verification Progress

Verification was an important part of every experiment.

Self-checking testbenches were written to compare the actual hardware outputs with expected results.

The project included:

- Basic functional test cases.
- Sequential circuit verification.
- Counter rollover and underflow checks.
- FSM state transition verification.
- Signed arithmetic verification.
- Exhaustive testing of all 65,536 signed 8-bit multiplication input combinations.
- Edge-case testing of the MAC unit.
- Exhaustive testing of all 256 signed 8-bit ReLU input values.

**Verification status:** All completed experiments were reported to pass their respective testbenches.

---

## Current Progress Summary

| Area | Progress |
|---|---|
| Basic Digital Logic | Completed |
| Arithmetic Circuits | Completed |
| Sequential Circuits | Completed |
| Counters | Completed |
| FSM Design | Completed |
| MAC Unit | Completed |
| MAC Verification | Completed |
| Weight ROM | Completed |
| ReLU Activation | Completed |
| Single Neuron Hardware | Upcoming |
| Dense Layer Hardware | Upcoming |
| Neural Network Accelerator | Upcoming |
| Hardware Synthesis | Upcoming |
| ML-Based Hardware Optimization | Upcoming |

---

## Next Development Goals

The next stage will focus on combining the completed hardware components to build a neural network processing unit.

Planned tasks:

1. Implement a Single Neuron Hardware module.
2. Integrate the MAC unit, Weight ROM, and ReLU activation.
3. Develop a Multi-Input Neuron.
4. Implement a Dense Layer.
5. Add bias support.
6. Build the neural network accelerator.
7. Verify hardware outputs against a Python-based reference model.
8. Perform hardware synthesis using Yosys.
9. Explore hardware optimization using Machine Learning.

---

## Final Note

This progress period helped establish a strong foundation in Verilog HDL, digital circuit design, sequential logic, FSMs, arithmetic hardware, and neural network building blocks.

The main focus moving forward is to integrate these individual components into a working neural network accelerator.

<<<<<<< Updated upstream
**SenseCore is being developed as a practical learning project to explore the connection between Artificial Intelligence and VLSI Design.**
=======
**SenseCore is being developed as a practical learning project to explore the connection between Artificial Intelligence and VLSI Design.**
>>>>>>> Stashed changes
