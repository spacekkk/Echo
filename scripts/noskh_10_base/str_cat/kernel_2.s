str_cat:
	.cfi_startproc
.L0:
	movq	%rdi, %rcx
	addq	$1, %rdi
	cmpb	$0, (%rcx)
	jne	 <str_cat>
	movb	(%rsi), %al
	testb	%al, %al
	je	 .L1
	movq	$-1, %rcx
	nopl	(%rax)
.L2:
	movb	%al, (%rdi,%rcx)
	movzbl	2(%rsi,%rcx), %eax
	addq	$1, %rcx
	testb	%al, %al
	jne	 .L2
	addq	%rcx, %rdi
	movq	%rdi, %rcx
.L1:
	movb	$0, (%rcx)
	retq