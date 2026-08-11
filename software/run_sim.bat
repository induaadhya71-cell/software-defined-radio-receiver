@echo off

echo ==========================================
echo Software Defined Radio Receiver Simulation
echo ==========================================

if not exist ..\build mkdir ..\build

iverilog -g2012 ^
-o ..\build\sdr_receiver_sim ^
..\rtl\nco.sv ^
..\rtl\mixer.sv ^
..\rtl\low_pass_filter.sv ^
..\rtl\sdr_receiver.sv ^
..\testbench\tb_sdr_receiver.sv

if %errorlevel% neq 0 (
    echo Compilation FAILED
    pause
    exit /b 1
)

echo Compilation successful.
echo Running simulation...

cd ..\build

vvp sdr_receiver_sim

echo.
echo Simulation finished.
echo VCD file: build\sdr_receiver.vcd

pause