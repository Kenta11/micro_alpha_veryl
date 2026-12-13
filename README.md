# MICRO-alpha processor in Veryl

A Veryl port of [MICRO-alpha](https://github.com/Kenta11/micro-alpha).

## About

MICRO-alpha is a CISC implementation. It is the tiny microprogram-controlled computer for educational purposes. It runs all MICRO-1 control programs and machine programs.

## Features

- A 16-bit CISC core written in Veryl, it consists of microprogrammed control unit and a simple datapath
- Synthesizable in Xilinx Vivado
- Rich unit tests for the components
- Serial communication support with read and write instructions

## Directories

|  name  | Contents                                      |
|:------:|:----------------------------------------------|
| fpga   | Files for creating a Xilinx Vivado project    |
| rtl    | MICRO-alpha in Veryl                          |
| sim    | Tests for rtl                                 |

## Try on a FPGA board

### Environment

- OS: Linux
- Xilinx Vivado 2025.2

### Usage

- Supported FPGA board
  - [Arty A7-100](https://digilent.com/reference/programmable-logic/arty-a7/start)
  - [Basys 3](https://digilent.com/reference/programmable-logic/basys-3/start) (**NOTE: Due to lack of resources, control and main memory are limited to 512 bytes and 1024 bytes respectively**)

```console
make -C fpga/board/arty-a7-100
```

## Reference

- 馬場敬信：マイクロプログラミング，昭晃堂（1985）

## Links

### basic software

- simulator: [m1sim](https://github.com/kaien3/micro1)
- machine assembler: [rm1asm](https://github.com/Kenta11/rm1asm)
- micro assembler: [rm1masm](https://github.com/Kenta11/rm1masm)

### application software

- C compiler: [lcc-micro1](https://github.com/Kenta11/lcc-micro1)
- libc: [micro1-libc](https://github.com/Kenta11/micro1-libc)
- operating system: [micro1-os](https://github.com/Kenta11/micro1-os)
- MNIST: [mnist-on-micro1](https://github.com/Kenta11/mnist-on-micro1)

### posts

- [assemblers](https://kenta11.github.io/posts/2022-09-23-micro1/)
- [MICRO-alpha in SystemVerilog](https://kenta11.github.io/posts/2023-03-18-micro-alpha/)
- [32bit extension](https://kenta11.github.io/posts/2026-12-07-micro1-long-jump/)
- [compiler & OS](https://kenta11.github.io/posts/2026-12-12-micro1-os/)

## License

It is licensed under MIT license. See [LICENSE](LICENSE) for details.
