
// This is here solely to test the Makefile behaviour regarding compilation of C and ASN

section .text
	global ft_write

ft_write:
	cmp rsi, 0
	je .down
	mov rdi, rdi	; mettre le fd
	mov rsi, rsi	; mettre l'adresse de la chaine
	mov rdx, rdx	; mettre la longueur de la chaine
	mov rax, 1		; syscall number : write
	syscall			; syscall
	mov rax, rdx
	ret

.down:
	mov rax, -1
	ret
