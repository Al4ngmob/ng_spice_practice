# ngspice Circuit Simulations & Semiconductor Labs

A collection of SPICE netlists and circuit simulations developed for semiconductor physics and electronic circuit analysis using **ngspice**.

## Repository Structure

```text
├── circuits/          # SPICE netlists (.cir, .sp) for lab practices
├── models/            # Custom device models (.lib, .mod) if applicable
├── .zed/              # Local Zed editor tasks and WSL-to-Windows runner script
├── .gitignore         # Ignores simulation outputs and temporary artifacts
└── README.md
```

## Prerequisites

* **ngspice** (v47 or higher recommended)
* **Zed Editor** (optional, pre-configured with local tasks to run Windows `ngspice.exe` seamlessly from WSL)
* **DuSpicePlot** (optional, for external waveform inspection of `.raw` files)

## Getting Started

### Running from Command Line
To run an interactive simulation with plots:
```bash
ngspice circuits/diodo_prueba.cir
```

To run in batch mode and generate a `.raw` waveform file:
```bash
ngspice -b -r output.raw circuits/diodo_prueba.cir
```

### Running from Zed Editor (WSL + Windows Setup)
1. Open the project folder in Zed.
2. Open any `.cir` netlist inside `circuits/`.
3. Press `Alt + Shift + T` and select:
   * **Simular con ngspice (Interactivo + Graficas)** to launch the GUI and plot waveforms automatically.
   * **Simular con ngspice (Batch -> .raw)** to generate a `.raw` file next to your netlist.
4. Use `Alt + T` to quickly re-run the last simulation after editing parameters.

## Netlist Conventions

* Line 1 is reserved as the circuit title comment.
* All netlists include a `.control ... .endc` block for automated simulation execution and plotting in interactive mode.
* Every file terminates with `.end`.
