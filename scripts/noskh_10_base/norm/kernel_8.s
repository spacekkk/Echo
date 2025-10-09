norm:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %r8d
	leaq	-1(%r8), %rax
	movl	%r8d, %ecx
	andl	$7, %ecx
	cmpq	$7, %rax
	jae	 .L1
	xorps	%xmm0, %xmm0
	xorl	%edx, %edx
	jmp	 .L2
.L1:
	movl	%r8d, %eax
	andl	$-8, %eax
	xorps	%xmm0, %xmm0
	xorl	%edx, %edx
	nopl	(%rax)
.L3:
	addss	(%rdi,%rdx,4), %xmm0
	addss	4(%rdi,%rdx,4), %xmm0
	addss	8(%rdi,%rdx,4), %xmm0
	addss	12(%rdi,%rdx,4), %xmm0
	addss	16(%rdi,%rdx,4), %xmm0
	addss	20(%rdi,%rdx,4), %xmm0
	addss	24(%rdi,%rdx,4), %xmm0
	addss	28(%rdi,%rdx,4), %xmm0
	addq	$8, %rdx
	cmpq	%rdx, %rax
	jne	 .L3
.L2:
	testq	%rcx, %rcx
	je	 .L4
	leaq	(%rdi,%rdx,4), %rax
	xorl	%edx, %edx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L5:
	addss	(%rax,%rdx,4), %xmm0
	addq	$1, %rdx
	cmpq	%rdx, %rcx
	jne	 .L5
.L4:
	xorps	%xmm1, %xmm1
	ucomiss	%xmm1, %xmm0
	jne	 .L6
	jnp	 .L0
.L6:
	testl	%esi, %esi
	jle	 .L0
	cmpl	$4, %esi
	jae	 .L7
	xorl	%ecx, %ecx
	jmp	 .L8
.L7:
	movl	%r8d, %ecx
	andl	$-4, %ecx
	movaps	%xmm0, %xmm1
	shufps	$0, %xmm0, %xmm1
	leaq	-4(%rcx), %rax
	movq	%rax, %rdx
	shrq	$2, %rdx
	addq	$1, %rdx
	testq	%rax, %rax
	je	 .L9
	movq	%rdx, %rsi
	andq	$-2, %rsi
	xorl	%eax, %eax
	nopw	(%rax,%rax)
.L10:
	movups	(%rdi,%rax,4), %xmm2
	movups	16(%rdi,%rax,4), %xmm3
	divps	%xmm1, %xmm2
	movups	%xmm2, (%rdi,%rax,4)
	divps	%xmm1, %xmm3
	movups	%xmm3, 16(%rdi,%rax,4)
	addq	$8, %rax
	addq	$-2, %rsi
	jne	 .L10
	testb	$1, %dl
	je	 .L11
.L12:
	movups	(%rdi,%rax,4), %xmm2
	divps	%xmm1, %xmm2
	movups	%xmm2, (%rdi,%rax,4)
.L11:
	cmpq	%r8, %rcx
	je	 .L0
	nopw	(%rax,%rax)
.L8:
	movss	(%rdi,%rcx,4), %xmm1
	divss	%xmm0, %xmm1
	movss	%xmm1, (%rdi,%rcx,4)
	addq	$1, %rcx
	cmpq	%rcx, %r8
	jne	 .L8
.L0:
	retq
.L9:
	xorl	%eax, %eax
	testb	$1, %dl
	jne	 .L12
	jmp	 .L11