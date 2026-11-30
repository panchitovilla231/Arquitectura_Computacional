# Inicialización de registros
addi $1, $0, 0      # $1 = F(0) = 0
addi $2, $0, 1      # $2 = F(1) = 1
addi $3, $0, 7      # $3 = n = 6 
addi $4, $0, 1      # $4 =  1 (el decremento del contador)
addi $6, $0, 0      # $6 =  puntero de dirección en memoria "inicia en 0"
addi $7, $0, 4      # $7 =  4 (salto de 4 bytes por cada palabra en memoria)

## Guardar los dos primeros términos en la memoria (el 1 y 0)
sw   $1, 0($6)      # Guarda 0 en dirección 0
add  $6, $6, $7     # Avanza dirección a 4
sw   $2, 0($6)      # Guarda 1 en dirección 4
add  $6, $6, $7     # Avanza dirección a 8

# Bucle principal para el fibanocci
next:
beq  $3, $0, out    # Si $3 == 0, termina
add  $5, $1, $2     # $5 = $1 + $2
sw   $5, 0($6)      # GUARDA   el nuevo término en la memoria 
add  $6, $6, $7     # Avanza a la siguiente casilla de memoria 
add  $1, $2, $0     # Desplaza: $1 = $2
add  $2, $5, $0     # Desplaza: $2 = $5
sub  $3, $3, $4     # Decrementa el contador
beq  $0, $0, next   # Repite todo otra vez

out:
