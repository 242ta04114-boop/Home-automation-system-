# Home Automation System – Verilog

## Description

This project implements a simple Home Automation System using Verilog HDL.

The system automatically controls a light, fan, and alarm based on different sensor inputs.

## Features

* Automatic light control using motion and light sensors
* Automatic fan control using a temperature sensor
* Door alarm control using a door sensor
* Synchronous control using a clock
* Asynchronous active-high reset

## Inputs

| Input              | Description                |
| ------------------ | -------------------------- |
| `clk`              | System clock               |
| `reset`            | Resets the system          |
| `motion_sensor`    | Detects movement           |
| `light_sensor`     | Detects darkness           |
| `temperature_high` | Indicates high temperature |
| `door_sensor`      | Detects door opening       |

## Outputs

| Output  | Description             |
| ------- | ----------------------- |
| `light` | Controls the light      |
| `fan`   | Controls the fan        |
| `alarm` | Controls the door alarm |

## Working

### Light

The light turns ON when motion is detected and the light sensor indicates darkness.

```text
Light = Motion Sensor AND Light Sensor
```

### Fan

The fan turns ON when the temperature is high.

```text
Fan = Temperature High
```

### Alarm

The alarm turns ON when the door sensor is active.

```text
Alarm = Door Sensor
```

## Files

* `home_automation.v` – Main Verilog design
* `home_automation_tb.v` – Testbench
* `README.md` – Project documentation

## Tools Used

* Verilog HDL
* VS Code
* Icarus Verilog / Vivado / ModelSim

## Applications

* Smart homes
* Automatic lighting
* Temperature-based fan control
* Door security systems
* IoT-based home automation

## Author

Maneesha
