; This simple program simply adds to 32-bit integers together
; and stores the results bac in memory

%include "asm_io.inc"

segment .data	
	hex_values times 9 db 0
	prompt db "Enter an integer: ", 0
	
segment .bss

segment .text
	global asm_main
asm_main:
	enter	0,0
	pusha	

	mov eax, prompt
	call print_string
	call read_int

	mov ecx, 8
	mov edx, 0
here:
	mov bl, al
	and bl, 15
	cmp bl, 9
	jg letter
	add bl, 48
	jmp skip
letter:
	add bl, 55
skip:
	mov [hex_values + edx], bl
	inc edx
	shr eax, 4
	loop here
	
	mov eax, 0
	mov ecx, 8
second_loop:
	mov eax, [hex_values + ecx - 1]
	call print_char
	loop second_loop
	call print_nl

	popa
	mov	eax, 0
	leave
	ret

