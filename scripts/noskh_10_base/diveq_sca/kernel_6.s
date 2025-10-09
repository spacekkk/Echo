diveq_sca:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	movl	%edx, %r8d
	cmpl	$1, %esi
	jne	 .L1
	xorl	%ecx, %ecx
	jmp	 .L2
.L1:
	leal	-2(%rsi), %r10d
	xorl	%ecx, %ecx
nopw	%cs:(%rax,%rax)
.L3:
	movl	(%rdi,%rcx,4), %eax
	movl	4(%rdi,%rcx,4), %r9d
	cltd
	idivl	%r8d
	movl	%eax, (%rdi,%rcx,4)
	movl	%r9d, %eax
	cltd
	idivl	%r8d
	movl	%eax, 4(%rdi,%rcx,4)
	addq	$2, %rcx
	cmpq	%r10, %rcx
	jbe	 .L3
	testb	$1, %sil
	je	 .L0
	andl	$-2, %ecx
.L2:
	movl	(%rdi,%rcx,4), %eax
	cltd
	idivl	%r8d
	movl	%eax, (%rdi,%rcx,4)
.L0:
	retq