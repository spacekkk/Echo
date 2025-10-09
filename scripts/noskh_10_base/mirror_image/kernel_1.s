mirror_image:
	.cfi_startproc
	pushq	%rbx
	movb	$1, %al
	testl	%edx, %edx
	jle	 .L0
	movl	%edx, %r8d
	shrl	%r8d
	cmpl	$1, %edx
	je	 .L1
	cmpl	$2, %r8d
	movl	$1, %r9d
	cmovael	%r8d, %r9d
	leal	-1(%rdx), %r10d
	xorl	%ecx, %ecx
nopw	%cs:(%rax,%rax)
.L3:
	movl	(%rdi,%rcx,4), %r11d
	movslq	%r10d, %rbx
	cmpl	(%rsi,%rbx,4), %r11d
	jne	 .L2
	addq	$1, %rcx
	addl	$-1, %r10d
	cmpq	%rcx, %r9
	jne	 .L3
	movl	%edx, %ecx
	shrl	$31, %ecx
	addl	%edx, %ecx
	andl	$-2, %ecx
	subl	%ecx, %edx
	cmpl	$1, %edx
	jne	 .L0
.L1:
	movl	%r8d, %ecx
	movl	(%rdi,%rcx,4), %edx
	cmpl	(%rsi,%rcx,4), %edx
	je	 .L0
.L2:
	xorl	%eax, %eax
.L0:
	popq	%rbx
	retq