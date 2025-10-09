diveq_sca:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	movl	%edx, %r8d
	movl	%esi, %eax
	andl	$-2, %eax
	je	 .L1
	movl	%eax, %r10d
	xorl	%ecx, %ecx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L2:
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
	jb	 .L2
	testb	$1, %sil
	je	 .L0
.L3:
	movl	(%rdi,%rcx,4), %eax
	cltd
	idivl	%r8d
	movl	%eax, (%rdi,%rcx,4)
.L0:
	retq
.L1:
	xorl	%ecx, %ecx
	testb	$1, %sil
	jne	 .L3
	jmp	 .L0