norm:
	.cfi_startproc
	testl	%edx, %edx
	jle	 .L0
	movl	%edx, %r8d
	leaq	-1(%r8), %rax
	movl	%r8d, %r9d
	andl	$7, %r9d
	cmpq	$7, %rax
	jae	 .L1
	xorps	%xmm0, %xmm0
	xorl	%eax, %eax
	jmp	 .L2
.L1:
	movl	%r8d, %ecx
	andl	$-8, %ecx
	xorps	%xmm0, %xmm0
	xorl	%eax, %eax
	nop
.L3:
	addss	(%rdi,%rax,4), %xmm0
	addss	4(%rdi,%rax,4), %xmm0
	addss	8(%rdi,%rax,4), %xmm0
	addss	12(%rdi,%rax,4), %xmm0
	addss	16(%rdi,%rax,4), %xmm0
	addss	20(%rdi,%rax,4), %xmm0
	addss	24(%rdi,%rax,4), %xmm0
	addss	28(%rdi,%rax,4), %xmm0
	addq	$8, %rax
	cmpq	%rax, %rcx
	jne	 .L3
.L2:
	testq	%r9, %r9
	je	 .L4
	leaq	(%rdi,%rax,4), %rax
	xorl	%ecx, %ecx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L5:
	addss	(%rax,%rcx,4), %xmm0
	addq	$1, %rcx
	cmpq	%rcx, %r9
	jne	 .L5
.L4:
	testl	%edx, %edx
	jle	 .L0
	cmpl	$4, %edx
	jae	 .L6
	xorl	%ecx, %ecx
	jmp	 .L7
.L6:
	movl	%r8d, %ecx
	andl	$-4, %ecx
	movaps	%xmm0, %xmm1
	shufps	$0, %xmm0, %xmm1
	leaq	-4(%rcx), %rdx
	movq	%rdx, %rax
	shrq	$2, %rax
	addq	$1, %rax
	testq	%rdx, %rdx
	je	 .L8
	movq	%rax, %rdi
	andq	$-2, %rdi
	xorl	%edx, %edx
	nopl	(%rax)
.L9:
	movups	(%rsi,%rdx,4), %xmm2
	movups	16(%rsi,%rdx,4), %xmm3
	divps	%xmm1, %xmm2
	movups	%xmm2, (%rsi,%rdx,4)
	divps	%xmm1, %xmm3
	movups	%xmm3, 16(%rsi,%rdx,4)
	addq	$8, %rdx
	addq	$-2, %rdi
	jne	 .L9
	testb	$1, %al
	je	 .L10
.L11:
	movups	(%rsi,%rdx,4), %xmm2
	divps	%xmm1, %xmm2
	movups	%xmm2, (%rsi,%rdx,4)
.L10:
	cmpq	%r8, %rcx
	je	 .L0
nopw	%cs:(%rax,%rax)
.L7:
	movss	(%rsi,%rcx,4), %xmm1
	divss	%xmm0, %xmm1
	movss	%xmm1, (%rsi,%rcx,4)
	addq	$1, %rcx
	cmpq	%rcx, %r8
	jne	 .L7
.L0:
	retq
.L8:
	xorl	%edx, %edx
	testb	$1, %al
	jne	 .L11
	jmp	 .L10