fib_n:
	.cfi_startproc
	movl	$1, %eax
	cmpl	$3, %edi
	jl	 .L0
	leal	-2(%rdi), %eax
	addl	$-3, %edi
	movl	%eax, %ecx
	andl	$7, %ecx
	cmpl	$7, %edi
	jae	 .L1
	movl	$1, %edx
	movl	$1, %esi
	jmp	 .L2
.L1:
	andl	$-8, %eax
	movl	$1, %edx
	movl	$1, %esi
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L3:
	addl	%esi, %edx
	addl	%edx, %esi
	addl	%esi, %edx
	addl	%edx, %esi
	addl	%esi, %edx
	addl	%edx, %esi
	addl	%esi, %edx
	addl	%edx, %esi
	addl	$-8, %eax
	jne	 .L3
.L2:
	movl	%esi, %eax
	testl	%ecx, %ecx
	je	 .L0
	nopl	(%rax,%rax)
.L4:
	movl	%edx, %eax
	addl	%esi, %eax
	movl	%esi, %edx
	movl	%eax, %esi
	addl	$-1, %ecx
	jne	 .L4
.L0:
	retq