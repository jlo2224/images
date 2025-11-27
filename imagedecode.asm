; This simple program simply adds to 32-bit integers together
; and stores the results bac in memory

%include "asm_io.inc"

segment .data	
	
segment .bss
	width resd 1
	height resd 1
	mask resd 1
	red resb 1
	green resb 1
	blue resb 1
	edx_val resd 1

segment .text
	global asm_main
asm_main:
	enter	0,0
	pusha	

	mov eax, 0
	call read_int
	mov [width], eax
	call print_int
	call print_nl
	call read_int
	mov [height], eax
	call print_int
	call print_nl

	mov ebx, 0
	mov edx, 0

start:
	mov [edx_val], edx
	mov ecx, 0
here:
	mov eax, ecx
	mul ecx
	mov edx, 101231
	mul edx
	mov ebx, eax
	mov eax, [edx_val]
	mul eax
	mov edx, 41231
	mul edx
	add ebx, eax
	mov edx, ebx

	call read_int
	mov ebx, eax
	shl ebx, 8
	call read_int
	add ebx, eax
	shl ebx, 8
	call read_int
	add ebx, eax

	xor ebx, edx; at this point, we have threebytes = (us << 8) + green
	mov eax, ebx
	mov [green], bl
	shr eax, 8 ; now we just finished (us << 5) | (us >> 11)
	mov ebx, eax
	and ebx, 31 ; first 5 bits of red
	shl ebx, 3
	shr eax, 5
	mov [blue], al
	shr eax, 8
	and eax, 7
	add eax, ebx
	movzx eax, al
	call print_int
	call print_nl
	mov al, [green]
	call print_int
	call print_nl
	mov al, [blue]
	call print_int
	call print_nl
	
	inc ecx
	cmp ecx, [width]
	jl here
	mov edx, [edx_val]
	inc edx
	cmp edx, [height]
	jl start

	; exited the loop if right after here
	

	popa
	mov	eax, 0
	leave
	ret

