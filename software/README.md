# Software Defined Radio Receiver

A digital Software Defined Radio (SDR) receiver implemented using SystemVerilog.

The project demonstrates the basic digital signal-processing stages used in an SDR receiver:

RF Input -> NCO -> I/Q Mixer -> Low-Pass Filter -> I/Q Output

## Project Overview

Software Defined Radio moves signal-processing functions traditionally implemented using analog hardware into digital hardware or software.

This project implements a simplified SDR receiver using FPGA-oriented SystemVerilog RTL.

The receiver accepts a sampled RF signal and digitally mixes it with a numerically controlled oscillator (NCO) to generate baseband I/Q signals.

The I and Q signals are then passed through digital low-pass filters.

## Architecture

```text
                RF Input
                   |
                   v
          +----------------+
          |     NCO/DDS    |
          | Local Oscillator|
          +--------+-------+
                   |
             Sine/Cosine
                   |
                   v
          +----------------+
          | Digital Mixer  |
          |                |
          | RF x Cos -> I  |
          | RF x Sin -> Q  |
          +--------+-------+
                   |
                   v
          +----------------+
          | Low Pass Filter|
          +--------+-------+
                   |
             +-----+-----+
             |           |
             v           v
           I OUT       Q OUT