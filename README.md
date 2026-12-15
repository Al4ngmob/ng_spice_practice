# ngspice Circuit Simulations & Semiconductor Labs

A collection of SPICE netlists and circuit simulations developed for semiconductor physics and electronic circuit analysis using **ngspice**.

## Repository Structure

```text
├── circuits/          # SPICE netlists (.cir, .sp) for lab practices
├── models/            # Custom or public device models (.lib, .mod) if applicable
├── .zed/              # Local Zed editor tasks, cleanup task, and WSL-to-Windows runner script
├── .gitignore         # Ignores simulation outputs (.raw, .lis) and temporary artifacts
└── README.md
```

## Prerequisites

* **ngspice** (v47 or higher recommended)
* **HSPICE Compatibility Mode (optional):** If using HSPICE-formatted device models, create a `spice.rc` file in your user home directory (`C:\Users\<username>\spice.rc` on Windows or `~/.spiceinit` on Linux) containing:
  ```spice
  set ngbehavior=hsa
  ```
* **Zed Editor** (optional, pre-configured with local tasks to run Windows `ngspice.exe` seamlessly from WSL)

## Model Libraries

Some circuit examples require external device model libraries (`.lib` or `.mod`), which may be public/open-source models or course-provided libraries. Make sure the required library is available on your system and update the `.lib` or `.include` path inside the netlist to match your local directory before running the simulation.

## Getting Started

### Running from Zed Editor (WSL + Windows Setup)
1. Open the project folder in Zed.
2. Open any `.cir` netlist inside `circuits/`.
3. Press `Alt + Shift + T` and choose one of the configured tasks:
   * **Simular con ngspice (Interactivo + Graficas):** Launches the interactive GUI and automatically plots waveforms defined in `.control`.
   * **Simular con ngspice (Batch -> .raw + .lis):** Runs a headless simulation and exports timestamped `.raw` and `.lis` files next to your netlist (include `write` inside `.control` if exporting `.raw` alongside multiple analyses).
   * **Limpiar resultados (.raw y .lis):** Deletes all generated `.raw` and `.lis` files across the workspace.
4. Press `Alt + T` to quickly re-run the last simulation after editing parameters.

### Running from Command Line
Interactive mode with plots:
```bash
ngspice circuits/diodo_prueba.cir
```

Batch mode generating waveform and listing outputs:
```bash
ngspice -b -r output.raw -o output.lis circuits/diodo_prueba.cir
```

## Netlist Conventions

* Line 1 is reserved as the circuit title comment.
* Netlists include a `.control ... .endc` block with `op`, `show`, `print`, and `plot` commands for numerical summaries and waveform visualization.
* Every file terminates with `.end`.
