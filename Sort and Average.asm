.data
first: .asciiz "please enter how many elements: "
second: .asciiz "Enter the elements:\n"
average: .asciiz "\nThe average is: "
space: .asciiz " "

.text

#print first message
la $a0, first
li $v0, 4
syscall

#take number of elements
li $v0, 5
syscall

move $s1, $v0

#create the array based on n given from user
addi $t1, $zero, 8 
mul $a0, $s1, $t1

li $v0, 9
syscall
move $s0, $v0

#print second message
la $a0, second
li $v0, 4
syscall

#set $t0 to 0 to be a counter
addi $t0, $zero, 0
move $t1, $s0

#loop to take values from user and store them in the array, break when $t0 = equal value entered by user in $s1
takingValues:
beq $t0, $s1, done
	li $v0, 7
	syscall
	
	s.d $f0, 0($t1)
	addi $t1, $t1, 8
	addi $t0, $t0, 1
	j takingValues
done:

#sort the array
move $a1, $s1
move $a2, $s0
jal sorter

#print the array
move $a1, $s1
move $a2, $s0
jal printlist

#calculate and print average
move $a1, $s1
move $a2, $s0
jal calcavg

#terminate the program
li $v0, 10
syscall

sorter:
move $t0, $zero
move $t1, $a1
addi $t1, $t1, -2
move $t2, $a1
addi $t2, $t2, -1
move $t3, $a2
move $t4, $zero
move $t7, $zero

outerLoop:
bgt $t0, $t1, doneSorting

	#i
	move $t5, $t4
	sll $t5, $t5, 3
	add $t5, $t5, $t3
	#i + 1
	addi $t6, $t5, 8	
	innerLoop:
	bgt $t7, $t2 sorting

		l.d $f2, 0($t5)
		l.d $f4, 0($t6)
		c.lt.d $f4, $f2
		bc1t true
		
		mov.d $f6, $f2
		mov.d $f2, $f4
		mov.d $f4, $f6 
		
		s.d $f2, 0($t5)
		s.d $f4, 0($t6)	
		

		true:
		addi $t7, $t7, 1
		addi $t6, $t6, 8
		j innerLoop
		sorting:
		addi $t4, $t4, 1
		move $t7, $zero
	addi $t0, $t0, 1
	j outerLoop
doneSorting:

jr $ra

printlist:
move $t0, $zero
move $t1, $a2
move $t2, $a1

mtc1.d $zero, $f0
cvt.d.w $f0, $f0


printing:
beq $t0, $t2 end

l.d $f12, 0($t1)
li $v0, 3
syscall

la $a0, space
li $v0, 4
syscall

addi $t1, $t1, 8
addi $t0, $t0, 1
j printing

end:

jr $ra

calcavg:
move $t0, $a2 #address
move $t1, $a1 #index
move $t2, $zero

doSum:
beq $t2, $t1 sumDone
	
	l.d $f0, ($t0)
	add.d $f8, $f8, $f0
	addi $t2, $t2, 1
	addi $t0, $t0, 8
	j doSum
sumDone:

#convert n to double to be used in div
mtc1.d $t1, $f2
cvt.d.w $f2, $f2

#print average message
la $a0, average
li $v0, 4
syscall

div.d $f12, $f8, $f2

li $v0, 3
syscall

jr $ra