norm:
	.cfi_startproc
	testl	%edx, %edx
	jle	 .L0
	movl	%edx, %r9d
	leaq	-1(%r9), %rax
	movl	%r9d, %r8d
	andl	$7, %r8d
	cmpq	$7, %rax
	jae	 .L1
	xorps	%xmm1, %xmm1
	xorl	%eax, %eax
	jmp	 .L2
.L1:
	movl	%r9d, %ecx
	andl	$-8, %ecx
	xorps	%xmm1, %xmm1
	xorl	%eax, %eax
	nop
.L3:
	addss	(%rdi,%rax,4), %xmm1
	addss	4(%rdi,%rax,4), %xmm1
	addss	8(%rdi,%rax,4), %xmm1
	addss	12(%rdi,%rax,4), %xmm1
	addss	16(%rdi,%rax,4), %xmm1
	addss	20(%rdi,%rax,4), %xmm1
	addss	24(%rdi,%rax,4), %xmm1
	addss	28(%rdi,%rax,4), %xmm1
	addq	$8, %rax
	cmpq	%rax, %rcx
	jne	 .L3
.L2:
	testq	%r8, %r8
	je	 .L4
	leaq	(%rdi,%rax,4), %rax
	xorl	%ecx, %ecx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L5:
	addss	(%rax,%rcx,4), %xmm1
	addq	$1, %rcx
	cmpq	%rcx, %r8
	jne	 .L5
.L4:
	xorps	%xmm0, %xmm0
	ucomiss	%xmm1, %xmm0
	jae	 .L0
	testl	%edx, %edx
	jle	 .L0
	movss	, %xmm0 <norm+0xaa>
	divss	%xmm1, %xmm0
	cmpl	$8, %edx
	jb	 .L6
	leaq	(%rdi,%r9,4), %rax
	cmpq	%rsi, %rax
	jbe	 .L7
	leaq	(%rsi,%r9,4), %rax
	cmpq	%rdi, %rax
	jbe	 .L7
.L6:
	xorl	%ecx, %ecx
.L14:
	movq	%rcx, %rax
	notq	%rax
	addq	%r9, %rax
	movq	%r9, %rdx
	andq	$3, %rdx
	je	 .L8
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L9:
	movss	(%rdi,%rcx,4), %xmm1
	mulss	%xmm0, %xmm1
	movss	%xmm1, (%rsi,%rcx,4)
	addq	$1, %rcx
	addq	$-1, %rdx
	jne	 .L9
.L8:
	cmpq	$3, %rax
	jb	 .L0
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L10:
	movss	(%rdi,%rcx,4), %xmm1
	mulss	%xmm0, %xmm1
	movss	%xmm1, (%rsi,%rcx,4)
	movss	4(%rdi,%rcx,4), %xmm1
	mulss	%xmm0, %xmm1
	movss	%xmm1, 4(%rsi,%rcx,4)
	movss	8(%rdi,%rcx,4), %xmm1
	mulss	%xmm0, %xmm1
	movss	%xmm1, 8(%rsi,%rcx,4)
	movss	12(%rdi,%rcx,4), %xmm1
	mulss	%xmm0, %xmm1
	movss	%xmm1, 12(%rsi,%rcx,4)
	addq	$4, %rcx
	cmpq	%rcx, %r9
	jne	 .L10
	jmp	 .L0
.L7:
	movl	%r9d, %ecx
	andl	$-8, %ecx
	movaps	%xmm0, %xmm1
	shufps	$0, %xmm0, %xmm1
	leaq	-8(%rcx), %rax
	movq	%rax, %r8
	shrq	$3, %r8
	addq	$1, %r8
	testq	%rax, %rax
	je	 .L11
	movq	%r8, %rax
	andq	$-2, %rax
	xorl	%edx, %edx
nopw	%cs:(%rax,%rax)
.L12:
	movups	(%rdi,%rdx,4), %xmm2
	movups	16(%rdi,%rdx,4), %xmm3
	mulps	%xmm1, %xmm2
	mulps	%xmm1, %xmm3
	movups	%xmm2, (%rsi,%rdx,4)
	movups	%xmm3, 16(%rsi,%rdx,4)
	movups	32(%rdi,%rdx,4), %xmm2
	movups	48(%rdi,%rdx,4), %xmm3
	mulps	%xmm1, %xmm2
	mulps	%xmm1, %xmm3
	movups	%xmm2, 32(%rsi,%rdx,4)
	movups	%xmm3, 48(%rsi,%rdx,4)
	addq	$16, %rdx
	addq	$-2, %rax
	jne	 .L12
	testb	$1, %r8b
	je	 .L13
.L15:
	movups	(%rdi,%rdx,4), %xmm2
	movups	16(%rdi,%rdx,4), %xmm3
	mulps	%xmm1, %xmm2
	mulps	%xmm1, %xmm3
	movups	%xmm2, (%rsi,%rdx,4)
	movups	%xmm3, 16(%rsi,%rdx,4)
.L13:
	cmpq	%r9, %rcx
	jne	 .L14
.L0:
	retq
.L11:
	xorl	%edx, %edx
	testb	$1, %r8b
	jne	 .L15
	jmp	 .L13