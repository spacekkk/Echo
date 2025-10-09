mirror_image:
	.cfi_startproc
	movb	$1, %al
	testq	%rdx, %rdx
	je	 .L0
	movq	%rdx, %r9
	xorl	%r8d, %r8d
	addq	$-1, %r9
	je	 .L1
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L3:
	movl	(%rdi,%r8,4), %ecx
	cmpl	(%rsi,%r9,4), %ecx
	jne	 .L2
	addq	$1, %r8
	addq	$-1, %r9
	cmpq	%r9, %r8
	jb	 .L3
	testb	$1, %dl
	je	 .L0
.L1:
	movl	(%rdi,%r8,4), %ecx
	cmpl	(%rsi,%r8,4), %ecx
	je	 .L0
.L2:
	xorl	%eax, %eax
.L0:
	retq