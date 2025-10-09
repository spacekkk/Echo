len:
	.cfi_startproc
	cmpl	$4, %esi
	jl	 .L0
	leal	-3(%rsi), %eax
	xorps	%xmm0, %xmm0
	xorl	%edx, %edx
	nopl	(%rax)
.L1:
	movss	(%rdi,%rdx,4), %xmm1
	movss	4(%rdi,%rdx,4), %xmm2
	mulss	%xmm1, %xmm1
	addss	%xmm0, %xmm1
	mulss	%xmm2, %xmm2
	addss	%xmm1, %xmm2
	movss	8(%rdi,%rdx,4), %xmm1
	mulss	%xmm1, %xmm1
	addss	%xmm2, %xmm1
	movss	12(%rdi,%rdx,4), %xmm0
	mulss	%xmm0, %xmm0
	addss	%xmm1, %xmm0
	addq	$4, %rdx
	cmpq	%rax, %rdx
	jb	 .L1
	cmpl	%esi, %edx
	jl	 .L2
	jmp	 .L3
.L0:
	xorl	%edx, %edx
	xorps	%xmm0, %xmm0
	cmpl	%esi, %edx
	jge	 .L3
.L2:
	movl	%edx, %eax
	movl	%esi, %ecx
	subl	%edx, %esi
	movq	%rax, %rdx
	notq	%rdx
	addq	%rcx, %rdx
	andq	$3, %rsi
	je	 .L4
	nopl	(%rax,%rax)
.L5:
	movss	(%rdi,%rax,4), %xmm1
	mulss	%xmm1, %xmm1
	addss	%xmm1, %xmm0
	addq	$1, %rax
	addq	$-1, %rsi
	jne	 .L5
.L4:
	cmpq	$3, %rdx
	jb	 .L3
	nopl	(%rax)
.L6:
	movss	(%rdi,%rax,4), %xmm1
	movss	4(%rdi,%rax,4), %xmm2
	mulss	%xmm1, %xmm1
	addss	%xmm0, %xmm1
	mulss	%xmm2, %xmm2
	addss	%xmm1, %xmm2
	movss	8(%rdi,%rax,4), %xmm1
	mulss	%xmm1, %xmm1
	addss	%xmm2, %xmm1
	movss	12(%rdi,%rax,4), %xmm0
	mulss	%xmm0, %xmm0
	addss	%xmm1, %xmm0
	addq	$4, %rax
	cmpq	%rax, %rcx
	jne	 .L6
.L3:
	xorps	%xmm1, %xmm1
	ucomiss	%xmm1, %xmm0
	jb	 .L7
	xorps	%xmm1, %xmm1
	ucomiss	%xmm1, %xmm0
	jb	 .L8
	xorps	%xmm1, %xmm1
	sqrtss	%xmm0, %xmm1
.L7:
	movaps	%xmm1, %xmm0
	retq
.L8:
	jmp	 <len+0x100>