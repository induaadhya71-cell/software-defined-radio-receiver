#!/bin/bash

echo "=========================================="
echo " Software Defined Radio Receiver"
echo " Simulation"
echo "=========================================="

mkdir -p ../build

iverilog -g2012 \
-o ../build/sdr_receiver_sim \
../rtl/nco.sv \
../rtl/mixer.sv \
../rtl/low_pass_filter.sv \
../rtl/sdr_receiver.sv \
../testbench/tb_sdr_receiver.sv

if [ $? -ne 0 ]; then
    echo "Compilation FAILED"
    exit 1
fi

echo "Compilation successful."
echo "Running simulation..."

cd ../build

vvp sdr_receiver_sim

echo "Simulation complete."
echo "Waveform: sdr_receiver.vcd"