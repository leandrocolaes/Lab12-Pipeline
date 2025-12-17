
# PROTOTIPO DO CODIGO EM ASSEMBLY

_start: # loop até a pessoa clicar no botão do fpga
	addi x5, x0, 0x100		# verifica o key3
	addi x4, x0, 0x110
	li x1, 5
	
botao_pressionado:
	addi x2, x0, 0x104      	# x2 = LEDs
    addi x3, x0, 0x120      	# x3 = Switches
	addi x7, x0, 0 
	#lw x1, 0(x3) 
	addi x6, x1, 0
	
inverter_numero:			
	beq x6, x0, comparar # se a cópia de x1 for zero é pq já inverteu
	slli x7, x7, 0x1 # x7 armazena o numero invertido
	andi x8, x6, 0x1 # pega o bit menos significativo do número
	or x7, x7, x8 # coloca o bit menos significativo em x7
	srli x6, x6, 0x1 # divide por 2 a cópia de x1
	j inverter_numero
	
comparar:
	beq x1, x7, eh_palindromo
	j nao_palindromo

eh_palindromo:
	li x11, 1
	j exit
nao_palindromo:
	li x11, 0
	j exit
exit: 
