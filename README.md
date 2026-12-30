<img width="2445" height="992" alt="image" src="https://github.com/user-attachments/assets/26067bc0-8701-4da7-9b8a-bf636a29a919" />
# FPGA Triangle Rasterizer

A hardware triangle rasterizer built from scratch in SystemVerilog on a DE10-Lite (Intel MAX 10) FPGA. The goal is to render a flicker-free, spinning 3D cube over VGA.
## Design
- 640×480 VGA output at 60 Hz
- 160×120, 8-bit colour frame buffer, double-buffered in on-chip RAM
- Triangle rasterizer using edge functions, testing one pixel per clock
- State machine that clears the screen, skips back faces, draws the triangles and swaps buffers
- Cube rotation frames precomputed in C and stored in ROM

## Status
- [x] VGA timing, verified with a self-checking testbench
- [x] Colour bars running on the board
- [ ] Frame buffer
- [ ] Double buffering
- [ ] Triangle rasterizer
- [ ] Spinning cube

## Colour Bars
<img width="5712" height="4284" alt="IMG_0870" src="https://github.com/user-attachments/assets/b01671fc-6666-4555-bb69-510856519bba" />



