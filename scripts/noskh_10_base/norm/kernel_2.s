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
	xorps	%xmm1, %xmm1
	ucomiss	%xmm1, %xmm0
	jne	 .L6
	jnp	 .L0
.L6:
	testl	%edx, %edx
	jle	 .L0
	cmpl	$4, %edx
	jb	 .L7
	leaq	(%rdi,%r8,4), %rax
	cmpq	%rsi, %rax
	jbe	 .L8
	leaq	(%rsi,%r8,4), %rax
	cmpq	%rdi, %rax
	jbe	 .L8
.L7:
	xorl	%ecx, %ecx
.L14:
	movq	%rcx, %rax
	notq	%rax
	testb	$1, %r8b
	je	 .L9
	movss	(%rdi,%rcx,4), %xmm1
	divss	%xmm0, %xmm1
	movss	%xmm1, (%rsi,%rcx,4)
	orq	$1, %rcx
.L9:
	addq	%r8, %rax
	je	 .L0
nopw	%cs:(%rax,%rax)
	nop
.L10:
	movss	(%rdi,%rcx,4), %xmm1
	divss	%xmm0, %xmm1
	movss	%xmm1, (%rsi,%rcx,4)
	movss	4(%rdi,%rcx,4), %xmm1
	divss	%xmm0, %xmm1
	movss	%xmm1, 4(%rsi,%rcx,4)
	addq	$2, %rcx
	cmpq	%rcx, %r8
	jne	 .L10
	jmp	 .L0
.L8:
	movl	%r8d, %ecx
	andl	$-4, %ecx
	movaps	%xmm0, %xmm1
	shufps	$0, %xmm0, %xmm1
	leaq	-4(%rcx), %rax
	movq	%rax, %r9
	shrq	$2, %r9
	addq	$1, %r9
	testq	%rax, %rax
	je	 .L11
	movq	%r9, %rax
	andq	$-2, %rax
	xorl	%edx, %edx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L12:
	movups	(%rdi,%rdx,4), %xmm2
	divps	%xmm1, %xmm2
	movups	%xmm2, (%rsi,%rdx,4)
	movups	16(%rdi,%rdx,4), %xmm2
	divps	%xmm1, %xmm2
	movups	%xmm2, 16(%rsi,%rdx,4)
	addq	$8, %rdx
	addq	$-2, %rax
	jne	 .L12
	testb	$1, %r9b
	je	 .L13
.L15:
	movups	(%rdi,%rdx,4), %xmm2
	divps	%xmm1, %xmm2
	movups	%xmm2, (%rsi,%rdx,4)
.L13:
	cmpq	%r8, %rcx
	jne	 .L14
.L0:
	retq
.L11:
	xorl	%edx, %edx
	testb	$1, %r9b
	jne	 .L15
	jmp	 .L13