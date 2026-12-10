all:
	gcc -S -O0 main.c -o x86-linux.s
	x86_64-w64-mingw32-gcc -S -O0 main.c -o x86-windows.s
	riscv64-linux-gnu-gcc -S -O0 main.c -o riscv-linux.s