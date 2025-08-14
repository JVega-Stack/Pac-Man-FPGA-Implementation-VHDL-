# Pac-Man-FPGA-Implementation-VHDL-
A hardware-based implementation of a simplified Pac-Man game, fully designed in VHDL and run on an FPGA board with VGA output. The game renders a maze, points, Pac-Man, and ghosts directly in hardware without a CPU or software-based graphics engine. Player input is handled via directional controls, and game objects are drawn using sprite ROMs.
Features:

VGA display running at 640×480 resolution, 60 Hz refresh

Tile-based maze rendering from a ROM-based level map

Custom Pac-Man and ghost sprites stored in on-chip ROMs

Player-controlled Pac-Man with collision detection against walls

Autonomous ghost movement (bouncing movement logic)

Point rendering and collection logic

Fully synchronous design clocked from FPGA board’s clock signal

Technical Overview:

HDL Language: VHDL

Modules:

vga_controller — VGA timing generation, tile rendering, and sprite drawing

movement_controller — Pac-Man position updates based on player input

ghost_movement_controller — Autonomous ghost movement logic

level_controller — Maze and point data from ROM

sprite_roms — Pixel data for Pac-Man and ghosts

Hardware Requirements: FPGA board with VGA output (tested on <Your FPGA Model>)

How to Run:

Clone repository

Load project into your FPGA toolchain (e.g., Xilinx Vivado, Intel Quartus)

Synthesize and upload to FPGA board

Connect VGA display and controls

Play Pac-Man in hardware!
