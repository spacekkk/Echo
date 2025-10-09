search:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	cmpl	$1, %esi
	jne	 .L1
	xorl	%eax, %eax
	cmpl	%edx, (%rdi)
	setne	%al
	negl	%eax
	retq
.L0:
	movl	$4294967295, %eax
	retq
.L1:
	leal	-2(%rsi), %r8d
	movl	$4294967295, %eax
	xorl	%ecx, %ecx
nopw	%cs:(%rax,%rax)
	nop
.L4:
	cmpl	$-1, %eax
	jne	 .L2
	cmpl	%edx, (%rdi,%rcx,4)
	movl	$4294967295, %eax
	cmovel	%ecx, %eax
.L2:
	cmpl	%edx, 4(%rdi,%rcx,4)
	je	 .L3
	addq	$2, %rcx
	cmpl	%ecx, %r8d
	jge	 .L4
	cmpl	$-1, %eax
	je	 .L5
.L6:
	retq
.L3:
	addl	$1, %ecx
	movl	%ecx, %eax
	retq
.L5:
	movl	%esi, %eax
	shrl	$31, %eax
	addl	%esi, %eax
	andl	$-2, %eax
	movl	%esi, %ecx
	subl	%eax, %ecx
	movl	$4294967295, %eax
	cmpl	$1, %ecx
	jne	 .L6
	addl	$-1, %esi
	cmpl	%edx, (%rdi,%rsi,4)
	movl	$4294967295, %eax
	cmovel	%esi, %eax
	retq