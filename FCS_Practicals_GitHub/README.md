# Fundamentals of Computer Science Practicals

This repository organizes the practical work from the supplied FCS PDF into one folder per experiment (01–13). Each folder contains the extracted C source files and/or reproducible shell command scripts, a practical README, and a text file showing sample/expected terminal output.

## Experiments
1. Linux setup, GCC compilation and Makefile automation
2. Basic Linux commands
3. Directory-oriented commands
4. Linux system and user commands
5. Process management (`fork`, `exec`, `wait`)
6. Memory management (`sbrk`, `malloc`, `free`, `vmstat`)
7. Git fundamentals
8. Linux CLI file and directory operations
9. GitHub remote synchronization
10. Cloud service models (IaaS, PaaS, SaaS)
11. Cloud VM and Linux operations
12. Virtualization with VirtualBox
13. Linux performance monitoring

## Getting started
- Ubuntu/Linux is recommended.
- Install build tools for C examples: `sudo apt update && sudo apt install build-essential`
- For experiment 13 optional tools: `sudo apt install htop sysstat`
- Run shell practicals with `bash practical.sh` (or the script name in the experiment folder).
- Compile C examples with GCC. Experiment 1 includes a Makefile; run `make` and `make clean`.
- Experiment 9 requires your own GitHub repository and authentication. Set `REMOTE_URL` to your repository URL before running the script.

## About outputs and source fidelity
The source PDF includes sample-output headings/screenshots for several experiments but not all readable terminal text. The `output.txt` files therefore contain readable expected/sample outputs reconstructed from the documented commands. Variable values (PIDs, addresses, timestamps, CPU/memory statistics, paths, commit hashes) are examples and will differ on your machine. Cloud-console/VirtualBox GUI steps are documented as steps, not fabricated as runnable programs.

The source document contains two small code issues in Experiment 1(c): the multiplication print statement used the subtraction variable, and the Makefile commands/clean target had formatting inconsistencies. This organized version corrects those so the example builds and prints the multiplication result correctly. The introductory `hello.c` uses standard `int main(void)` rather than `void main()`.
