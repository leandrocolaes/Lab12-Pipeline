.text 
.globl_start

_start:
	addi x2, $zero, 0x104
	addi x3, $zero, 0x120 #switches 
	addi x5, $zero, 0111
	addi x4, $zero, 0x110
	addi x0, $zero, 512
	addi x8, $zero, 1
	addi x12, $zero, 0
	
verificador_palindromo:
	lw x1, 0(x3)
	and x6, x1, x8 
	and x7, x1, x0
	beq x6, $zero
	add x9, x0, x8
	and x10, x6, x7
	bne x10, x9, nao_palindromo
	slli x8, x8, 1 #anda para esquerda
	srli x0, x0, 1 #anda para direita
	bge x8, x1, 
	

tamanho_numero:
	addi x11, x1, 0
	srli x11, x11, 1
	addi x12, x12, 1
	bne x11, 0, tamanho_numero

nao_palindromo:

.data:
