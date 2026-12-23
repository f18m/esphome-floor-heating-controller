# Development tasks for the ESPHome example configurations.
# Requires just and ESPHome CLI (`pip install esphome`).

set shell := ["bash", "-cu"]

default:
    @just --list

# Validate both example configurations without building firmware.
validate:
    esphome config example-instance.yaml
    esphome config example-instance-with-different-sensors.yaml

# Compile firmware for both example configurations.
compile:
    esphome compile example-instance.yaml
    esphome compile example-instance-with-different-sensors.yaml

# Remove ESPHome build artifacts.
clean:
    esphome clean example-instance.yaml
    esphome clean example-instance-with-different-sensors.yaml
