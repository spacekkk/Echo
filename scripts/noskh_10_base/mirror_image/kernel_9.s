mirror_image:
	.cfi_startproc
	movb	$1, %al
	cmpq	$2, %rdx
	jb	 .L0
	addq	$-2, %rdx
	movl	$1, %ecx
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L1:
	movl	-4(%rdi,%rcx,4), %eax
	cmpl	4(%rsi,%rdx,4), %eax
	sete	%al
	jne	 .L0
	leaq	-1(%rdx), %r8
	leaq	1(%rcx), %r9
	cmpq	%rdx, %rcx
	movq	%r9, %rcx
	movq	%r8, %rdx
	jb	 .L1
.L0:
	retq