# Registradores usados:
# x1 = Endereço KEY (0x110)
# x2 = Endereço SW  (0x120)
# x3 = Endereço HEX (0x108)
# x4 = Endereço LED (0x104)
# x5 = Valor atual dos Switches
# x6 = Leitura da KEY

start:
    addi x1, x0, 272      # x1 = 0x110 (KEY)
    addi x2, x0, 288      # x2 = 0x120 (SW)
    addi x3, x0, 264      # x3 = 0x108 (HEX)
    addi x4, x0, 260      # x4 = 0x104 (LEDR)

loop:
    # 1. Copia SW para LEDR (Feedback visual)
    lw   x5, 0(x2)        # Lê SW
    sw   x5, 0(x4)        # Escreve LEDR

    # 2. Verifica KEY[3] (Bit 3)
    lw   x6, 0(x1)        # Lê KEYs
    andi x6, x6, 8        # Isola o bit 3 (8 em decimal é 1000 binário)
    # Se x6 != 0, a tecla NÃO está apertada (Keys geralmente são active-low)
    # Se o seu kit for active-high, mude bne para beq
    bne  x6, x0, loop     

    # --- INICIO DA VERIFICAÇÃO DE PALÍNDROMO ---
    # x5 contém o valor original (10 bits)
    # Vamos criar o valor invertido em x7
    addi x7, x0, 0        # x7 = Invertido (começa com 0)
    addi x8, x0, 10       # x8 = Contador (10 bits)
    add  x9, x0, x5       # x9 = Cópia temporária do valor original

reverse_loop:
    slli x7, x7, 1        # Empurra o resultado para a esquerda
    andi x10, x9, 1       # Pega o último bit do original
    or   x7, x7, x10      # Soma no resultado invertido
    srli x9, x9, 1        # Empurra o original para a direita
    addi x8, x8, -1       # Decrementa contador
    bne  x8, x0, reverse_loop

    # --- COMPARAÇÃO ---
    # Agora x5 é o original e x7 é o invertido (apenas os 10 bits)
    # Como x7 pode ter lixo nos bits superiores se fosse 32 bits, mas aqui controlamos,
    # vamos comparar direto.
    
    bne  x5, x7, not_palin

is_palin:
    addi x11, x0, 1       # Carrega 1 (Sim)
    j    update_hex

not_palin:
    addi x11, x0, 0       # Carrega 0 (Não)

update_hex:
    sw   x11, 0(x3)       # Escreve no HEX0
    
    # Pequeno delay ou espera soltar o botão para não piscar
    # Mas como voltamos ao loop, ele vai recalcular instantaneamente
    jal  x0, loop

# PROTOTIPO DO CODIGO EM ASSEMBLY

.globl_start

_start: # loop até a pessoa clicar no botão do fpga
	addi x5, x0, 0x100		# verifica o key3
	addi x4, x0, 0x110
	beq x5, x0, botao_pressionado
	j _start
	
botao_pressionado:
	addi x2, x0, 0x104      	# x2 = LEDs
    addi x3, x0, 0x120      	# x3 = Switches
	addi x7, x0, 0 
	lw x1, 0(x3) 
	addi x6, x1, 0
	
inverter_numero:			
	beq x6, x0, comparar # se a cópia de x1 for zero é pq já inverteu
	slli x7, x7, 1 # x7 armazena o numero invertido
	andi x8, x6, 1 # pega o bit menos significativo do número
	or x7, x7, x8 # coloca o bit menos significativo em x7
	srli x6, x6, 1 # divide por 2 a cópia de x1
	j inverter_numero
	
comparar:
	beq x1, x7, eh_palindromo
	j nao_palindromo

eh_palindromo:
	# mensagem de correto
nao_palindromo:
	# mensagem de erro

.data:

