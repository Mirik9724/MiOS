"C:\Program Files (x86)\NASM\nasm.exe" -f bin boot.asm -o boot.bin
"C:\Program Files (x86)\NASM\nasm.exe" -f bin bitsOper.asm -o bitsOper.bin
"F:\Program\x86_64-elf-tools-windows\bin/x86_64-elf-gcc.exe" -ffreestanding -m64 -c kernel.c -o kernel.o
"F:\Program\x86_64-elf-tools-windows\bin/x86_64-elf-ld.exe" -Ttext 0x200000 -o kernel.bin --oformat binary kernel.o 
copy /b boot.bin + bitsOper.bin + kernel.bin MiOS.img
del kernel.o
del bitsOper.bin
del boot.bin
del kernel.bin
pause
