str_ncmp:
	.cfi_startproc
	movb	(%rdi), %al
	testb	%al, %al
	je	 .L0
	testl	%edx, %edx
	jle	 .L0
	movl	%edx, %r8d
	movl	$1, %edx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L2:
	movsbl	-1(%rsi,%rdx), %ecx
	testl	%ecx, %ecx
	je	 .L0
	movzbl	%al, %eax
	subl	%ecx, %eax
	jne	 .L1
	movzbl	(%rdi,%rdx), %eax
	testb	%al, %al
	je	 .L0
	leaq	1(%rdx), %rcx
	cmpq	%r8, %rdx
	movq	%rcx, %rdx
	jb	 .L2
.L0:
	xorl	%eax, %eax
.L1:
	retq