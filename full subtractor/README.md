# Full Subtractor Using Verilog HDL

## 1. Project Title

**Full Subtractor Design and Simulation Using Verilog HDL**

## 2. Introduction

A Full Subtractor is a combinational digital circuit used to subtract three binary inputs.

The three inputs are:

* **A** – Minuend
* **B** – Subtrahend
* **Bin** – Borrow input

The circuit produces two outputs:

* **Difference**
* **Borrow Out**

A Full Subtractor is commonly used in arithmetic circuits and can be used to construct larger binary subtraction circuits.

## 3. Objective

The objectives of this project are:

* To design a Full Subtractor using Verilog HDL.
* To implement Difference and Borrow logic.
* To create a Verilog testbench.
* To verify all possible input combinations.
* To simulate the design and observe the output waveform.

## 4. Logic Equations

The Difference output is:

```text
Difference = A XOR B XOR Bin
```

The Borrow output is:

```text
Borrow = (~A & B) | (~A & Bin) | (B & Bin)
```

## 5. Truth Table

| A | B | Bin | Difference | Borrow |
| - | - | --- | ---------- | ------ |
| 0 | 0 | 0   | 0          | 0      |
| 0 | 0 | 1   | 1          | 1      |
| 0 | 1 | 0   | 1          | 1      |
| 0 | 1 | 1   | 0          | 1      |
| 1 | 0 | 0   | 1          | 0      |
| 1 | 0 | 1   | 0          | 0      |
| 1 | 1 | 0   | 0          | 0      |
| 1 | 1 | 1   | 1          | 1      |

## 6. Block Diagram

```text
             A
             |
             |
             v
       +-------------+
       |             |
B ---->|    FULL     |----> Difference
       | SUBTRACTOR  |
Bin -->|             |----> Borrow
       +-------------+
```

## 7. Project Structure

```text
full-subtractor/
│
├── README.md
│
├── src/
│   └── full_subtractor.v
│
└── testbench/
    └── tb_full_subtractor.v
```

## 8. Tools Required

This project can be simulated using:

* Icarus Verilog
* GTKWave
* ModelSim
* Vivado

## 9. Simulation

### Compile the design

```bash
iverilog -o full_subtractor_sim src/full_subtractor.v testbench/tb_full_subtractor.v
```

### Run the simulation

```bash
vvp full_subtractor_sim
```

### Open the waveform

```bash
gtkwave full_subtractor.vcd
```

Add these signals in GTKWave:

```text
A
B
Bin
Difference
Borrow
```

## 10. Expected Simulation Output

```text
Time = 0  | A=0 B=0 Bin=0 | Difference=0 Borrow=0
Time = 10 | A=0 B=0 Bin=1 | Difference=1 Borrow=1
Time = 20 | A=0 B=1 Bin=0 | Difference=1 Borrow=1
Time = 30 | A=0 B=1 Bin=1 | Difference=0 Borrow=1
Time = 40 | A=1 B=0 Bin=0 | Difference=1 Borrow=0
Time = 50 | A=1 B=0 Bin=1 | Difference=0 Borrow=0
Time = 60 | A=1 B=1 Bin=0 | Difference=0 Borrow=0
Time = 70 | A=1 B=1 Bin=1 | Difference=1 Borrow=1
```

## 11. Applications

Full Subtractors are used in:

* Binary arithmetic circuits
* ALUs (Arithmetic Logic Units)
* Digital processors
* Calculators
* Microprocessors
* Multi-bit subtraction circuits

## 12. Advantages

* Simple combinational circuit.
* Supports borrow input.
* Can be connected to create multi-bit subtractors.
* Easy to implement using logic gates.
* Easy to verify using Verilog simulation.

## 13. Conclusion

The Full Subtractor was successfully designed using Verilog HDL.

The testbench checks all eight possible combinations of the three inputs. The simulation verifies that the Difference and Borrow outputs match the Full Subtractor truth table.

Therefore, the design is functionally correct.

## 14. Author

**Project:** Full Subtractor Using Verilog HDL
**Language:** Verilog HDL
**Simulation:** Icarus Verilog and GTKWave
