main:
    #Configuramos las Variables a utilizar
    
    li $a0, 2  #Variable a
    li $a1, 10 #Variable e
    li $a2, 1000 #Variable m
resultado:
    li      $v0, 1 #Dejamos la variable $v0 como el resultado
While:
    blez    $a1, fin 
    andi    $t0, $a1, 1         
    beqz    $t0, resta_variable
#Caso de que se cumpla la condicion
    multu   $v0, $a0            
    mflo    $t1
    divu    $t1, $a2            
    mfhi    $v0
##Luego de la condicion
resta_variable:
    multu $a0, $a0          
    mflo $t1
    divu $t1, $a2           
    mfhi $a0

    srl $a1, $a1, 1        
    j While        #Volvemos al inicio

fin:
    jr      $ra   #Tuve que ocupar un Jr a "0" para forzar el termino, porque sino no salia del loop