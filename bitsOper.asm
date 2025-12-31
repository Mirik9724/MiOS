[BITS 32]
[ORG 0x1000]

en64:
	call stp64
	lgdt[gdt64bLoc]
	jmp 0x08:safeMode64

align 8
gdt64b:
	dq 0x0000000000000000
	dq 0x00AF9A000000FFFF
	dq 0x00AF92000000FFFF
gdt64bEnd:
gdt64bLoc:
	dw gdt64bEnd - gdt64b - 1
	dd gdt64b
	
align 4096
pml4_table:
	dq pdpt_table + 3
align 4096
pdpt_table:
	dq pd_table + 3
align 4096
pd_table:
	dq pt_table + 3
	times 511 dq 0
align 4096
pt_table:
	%assign i 0
%rep 512
	dq (i * 0x1000) + 3
	%assign i i+1
%endrep

stp64:
	mov eax, cr4
	or eax, 1 << 5
	mov cr4, eax
	
	mov eax, pml4_table
	mov cr3, eax
	
	mov ecx, 0xC0000080
	rdmsr
	or eax, 1 << 8
	wrmsr
	
	mov eax, cr0
	or eax, 1 << 31
	mov cr0, eax
	
	ret


	
[BITS 64]

safeMode64:
	mov ax, 0x10
	mov ds, ax
	mov es, ax
	mov ss, ax
	mov fs, ax
	mov gs, ax
	
	mov rsp, 0xA0000

    mov rdi, 0xB8000
    mov al, '6'
    mov ah, 0x0F
    stosw  
	jmp $;0x200000