# 3-to-8 Decoder using Verilog

![Verilog](https://img.shields.io/badge/HDL-Verilog-blue)
![Simulation](https://img.shields.io/badge/Simulation-Icarus%20Verilog-green)
![Waveform](https://img.shields.io/badge/Waveform-GTKWave-orange)

## 📌 Project Overview

This project implements a **3-to-8 Decoder using Verilog HDL**.

A decoder is a combinational logic circuit that converts an n-bit binary input into one of 2ⁿ possible output lines.

For a 3-to-8 decoder:

```text
Number of inputs  = 3
Number of outputs = 8

2³ = 8
```

Therefore, the circuit has eight possible output combinations.

For every 3-bit input combination, exactly one output is HIGH.

---

## 🎯 Objectives

* Understand the working principle of a decoder.
* Design a 3-to-8 decoder using Verilog HDL.
* Implement all eight input combinations.
* Verify the decoder using a testbench.
* Generate a simulation waveform.
* Analyze the output using GTKWave.
* Upload the complete project to GitHub.

---

## 🔧 Design Specifications

| Parameter       | Description    |
| --------------- | -------------- |
| Circuit         | 3-to-8 Decoder |
| Input           | 3 bits         |
| Output          | 8 bits         |
| Design Type     | Combinational  |
| HDL             | Verilog        |
| Simulator       | Icarus Verilog |
| Waveform Viewer | GTKWave        |

---

## 📐 Block Diagram

```text
                     ┌─────────────────────┐
                     │                     │
        A[2:0] ─────►│                     │
                     │     3-to-8          │────► Y0
                     │     DECODER         │────► Y1
                     │                     │────► Y2
                     │                     │────► Y3
                     │                     │────► Y4
                     │                     │────► Y5
                     │                     │────► Y6
                     │                     │────► Y7
                     └─────────────────────┘
```

---

## 🧠 What is a Decoder?

A decoder is a combinational circuit that converts binary information from `n` input lines into a maximum of `2ⁿ` unique output lines.

For a 3-to-8 decoder:

```text
n = 3

2³ = 8
```

Therefore, there are eight possible outputs.

Only one output is active for each input combination.

---

## 📊 Truth Table

|  A2 |  A1 |  A0 |  Y7 |  Y6 |  Y5 |  Y4 |  Y3 |  Y2 |  Y1 |  Y0 |
| :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: |
|  0  |  0  |  0  |  0  |  0  |  0  |  0  |  0  |  0  |  0  |  1  |
|  0  |  0  |  1  |  0  |  0  |  0  |  0  |  0  |  0  |  1  |  0  |
|  0  |  1  |  0  |  0  |  0  |  0  |  0  |  0  |  0  |  0  |  1  |
|  0  |  1  |  1  |  0  |  0  |  0  |  0  |  0  |  0  |  0  |  0  |
|  1  |  0  |  0  |  0  |  0  |  0  |  0  |  0  |  0  |  0  |  0  |
|  1  |  0  |  1  |  0  |  0  |  0  |  0  |  0  |  0  |  0  |  0  |
|  1  |  1  |  0  |  0  |  0  |  0  |  0  |  0  |  0  |  0  |  0  |
|  1  |  1  |  1  |  1  |  0  |  0  |  0  |  0  |  0  |  0  |  0  |

> **Note:** The table above is easier to read as a one-hot mapping, shown below.

### One-hot truth table

| Input A | Active Output |   Y[7:0]   |
| :-----: | ------------- | :--------: |
|  `000`  | Y0            | `00000001` |
|  `001`  | Y1            | `00000010` |
|  `010`  | Y2            | `00000100` |
|  `011`  | Y3            | `00001000` |
|  `100`  | Y4            | `00010000` |
|  `101`  | Y5            | `00100000` |
|  `110`  | Y6            | `01000000` |
|  `111`  | Y7            | `10000000` |

---

## ⚙️ Working Principle

The 3-bit input represents a binary number from 0 to 7.

The corresponding output line is activated.

For example:

### Input = 000

```text
A = 000
```

Output:

```text
Y = 00000001
```

Therefore:

```text
Y0 = 1
```

---

### Input = 101

```text
A = 101
```

Binary `101` represents decimal 5.

Therefore:

```text
Y5 = 1
```

Output:

```text
Y = 00100000
```

---

### Input = 111

```text
A = 111
```

Binary `111` represents decimal 7.

Therefore:

```text
Y7 = 1
```

Output:

```text
Y = 10000000
```

---

## 💻 Verilog Implementation

The decoder is implemented using a combinational `case` statement.

```verilog
always @(*) begin

    Y = 8'b00000000;

    case (A)

        3'b000: Y = 8'b00000001;
        3'b001: Y = 8'b00000010;
        3'b010: Y = 8'b00000100;
        3'b011: Y = 8'b00001000;
        3'b100: Y = 8'b00010000;
        3'b101: Y = 8'b00100000;
        3'b110: Y = 8'b01000000;
        3'b111: Y = 8'b10000000;

    endcase

end
```

---

## 🧪 Testbench

The testbench tests all eight possible input combinations:

1. `000`
2. `001`
3. `010`
4. `011`
5. `100`
6. `101`
7. `110`
8. `111`

A VCD file is generated for waveform analysis.

---

## ▶️ Simulation

### Step 1: Compile

From the project root directory:

```bash
iverilog -o decoder_sim src/decoder_3to8.v testbench/decoder_3to8_tb.v
```

### Step 2: Run

```bash
vvp decoder_sim
```

The simulation generates:

```text
waveform.vcd
```

### Step 3: Open GTKWave

```bash
gtkwave waveform.vcd
```

Add:

```text
A
Y
```

You can expand `Y` to observe each output separately.

---

## 📈 Expected Simulation Results

|  Time |   A   |      Y     |
| ----: | :---: | :--------: |
|  0 ns | `000` | `00000001` |
| 10 ns | `001` | `00000010` |
| 20 ns | `010` | `00000100` |
| 30 ns | `011` | `00001000` |
| 40 ns | `100` | `00010000` |
| 50 ns | `101` | `00100000` |
| 60 ns | `110` | `01000000` |
| 70 ns | `111` | `10000000` |

The output demonstrates that exactly one output is HIGH for every input combination.

---

## 📸 Simulation Waveform

After running the simulation in GTKWave, take a screenshot and save it as:

```text
simulation/decoder_waveform.png
```

Add the image to this README:

```markdown
![3-to-8 Decoder Simulation](simulation/decoder_waveform.png)
```

The waveform should contain:

```text
A
Y
```

and should demonstrate the one-hot output sequence:

```text
000 → 00000001
001 → 00000010
010 → 00000100
011 → 00001000
100 → 00010000
101 → 00100000
110 → 01000000
111 → 10000000
```

---

## 📁 Project Structure

```text
3-to-8-decoder-verilog/
│
├── README.md
│
├── src/
│   └── decoder_3to8.v
│
├── testbench/
│   └── decoder_3to8_tb.v
│
└── simulation/
    ├── waveform.vcd
    └── decoder_waveform.png
```

---

## 🛠️ Tools Used

* **Verilog HDL** – Hardware description
* **Icarus Verilog** – Simulation
* **GTKWave** – Waveform visualization
* **Git** – Version control
* **GitHub** – Project hosting

---

## 🌐 Applications

3-to-8 decoders are commonly used in:

* Memory address decoding
* Data routing
* Instruction decoding
* Digital control systems
* Microprocessors
* Microcontrollers
* Demultiplexing applications
* Digital display systems
* FPGA designs

---

## ✅ Advantages

* Simple combinational circuit.
* Fast operation.
* One-hot output selection.
* Easy to implement using Verilog.
* Can be expanded to larger decoders.
* Useful as a building block for digital systems.

---

## ⚠️ Limitations

This project implements a basic **3-to-8 decoder** without:

* Enable input
* Active-low outputs
* Multiple enable controls
* Cascaded decoder functionality

These features can be added in future versions.

---

## 🚀 Future Improvements

The project can be extended to include:

* Enable input
* 4-to-16 decoder
* Active-low decoder
* Cascaded decoders
* Gate-level implementation
* FPGA implementation
* Memory address decoder
* Decoder with enable control

---

## 🏁 Conclusion

A **3-to-8 Decoder** was successfully designed using Verilog HDL.

The circuit accepts a 3-bit binary input and activates exactly one of eight output lines. All eight possible input combinations were tested using a Verilog testbench.

The simulation waveform confirms the correct one-hot decoding behavior.

This project demonstrates an important combinational logic circuit and provides a foundation for understanding larger decoders and memory-address decoding systems.

```
```
