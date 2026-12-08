# Traffic Light Controller using an FSM in Verilog

![simulate](https://github.com/sathalasaikumar/traffic-light-controller-verilog/actions/workflows/sim.yml/badge.svg)

Live demo: Not applicable (simulation project)

A four-state Moore finite state machine that controls a North-South / East-West intersection. Simulated with Icarus Verilog and viewed in GTKWave; can be synthesized with Yosys.

## Architecture

![FSM architecture](docs/architecture.png)

## State diagram

![State diagram](docs/state_diagram.png)

`reset` (asynchronous, active high) returns the FSM to S0. Each clock edge advances one state.

| State | Code | `NS_light` | `EW_light` |
|---|---|---|---|
| S0 | `00` | `10` Green | `00` Red |
| S1 | `01` | `01` Yellow | `00` Red |
| S2 | `10` | `00` Red | `10` Green |
| S3 | `11` | `00` Red | `01` Yellow |

Light encoding: `00` = Red, `01` = Yellow, `10` = Green.

## Timing diagram

Expected behaviour after reset is released (one state per clock cycle):

![Timing diagram](docs/timing_diagram.png)

## Repository layout

```
rtl/traffic_light_controller.v   FSM design (plain Verilog-2001)
tb/tb_traffic_light.v            Self-checking testbench (two full cycles + mid-run reset)
docs/                            Architecture, state and timing diagrams, waveform
Makefile                         make sim | make wave | make synth | make clean
```

## Tools

```bash
sudo apt install iverilog gtkwave yosys
```

## Run the simulation

```bash
make sim     # prints the state transitions and PASS/FAIL
make wave    # open traffic_light.vcd in GTKWave
```

Without `make`:

```bash
iverilog -g2012 -o traffic_light_tb.vvp rtl/traffic_light_controller.v tb/tb_traffic_light.v
vvp traffic_light_tb.vvp
gtkwave traffic_light.vcd
```

## Synthesis with Yosys

```bash
make synth
```

This runs `read_verilog`, `synth -top traffic_light_controller` and prints the cell statistics.

## Simulation waveform

![Simulation waveform](docs/waveform.png)

## Possible extensions

Different green/yellow/red durations using a timer, pedestrian request input, emergency vehicle override, FPGA demo with LEDs.

## Author

Sathala Sai Kumar

Licensed under the MIT License.
