# PLAN:
# if array[i] < min -> newMin
# else if array[i] > max -> newMax
# loop until i == length

.data
length: .word 8
array:  .word 5, -3, 12, -40, 7, 0, 33, -8
minMsg: .asciiz "Min: "
maxMsg: .asciiz "\nMax: "

.text
li $s0, 1					# i = 1
lw $s1, length
la $s2, array

lw $s3, 0($s2)				# min = array[0]
move $s4, $s3					# max = array[0]

loop:
	slt $t2, $s0, $s1			# if i < length, t2 = 1
	beq $t2, $zero, done

	sll $t0, $s0, 2			# t0 = s0/i * 4
	add $t1, $s2, $t0			# t1 = address of array at t0
	lw $t3, 0($t1)			# t3 = array[i]
	
	slt $t2, $t3, $s3			# if array[i] < min, t2 = 1
	beq $t2, 1, newMin			# if t2 == 1, branch to newMin
	
	slt $t2, $s4, $t3			# if max < array[i], t2 = 1
	beq $t2, 1, newMax			# if t2 == 1, branch to newMax
	j end
	
newMin:
	add $s3, $t3, $zero			# min = array[i]
	j end
	
newMax:
	add $s4, $t3, $zero			# max = array[i]
	
end:
	addi $s0, $s0, 1			# i++
	j loop					# reloop

done:
	li $v0, 4				# print "Min: "
	la $a0, minMsg
	syscall
	
	li $v0, 1				# print min
	move $a0, $s3
	syscall
	
	li $v0, 4				# print "\nMax: "
	la $a0, maxMsg
	syscall
	
	li $v0, 1				# print max
	move $a0, $s4
	syscall
	
	li $v0, 10				# exit
	syscall
