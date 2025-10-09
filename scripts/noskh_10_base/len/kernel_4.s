len:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %eax
	cmpl	$4, %esi
	jb	 .L1
	xorps	%xmm0, %xmm0
	movl	$3, %edx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L2:
	movss	-12(%rdi,%rdx,4), %xmm1
	movss	-8(%rdi,%rdx,4), %xmm2
	mulss	%xmm1, %xmm1
	addss	%xmm0, %xmm1
	mulss	%xmm2, %xmm2
	addss	%xmm1, %xmm2
	movss	-4(%rdi,%rdx,4), %xmm1
	mulss	%xmm1, %xmm1
	addss	%xmm2, %xmm1
	movss	(%rdi,%rdx,4), %xmm0
	mulss	%xmm0, %xmm0
	addss	%xmm1, %xmm0
	addq	$4, %rdx
	cmpq	%rax, %rdx
	jb	 .L2
	addl	$-3, %edx
	cmpl	%esi, %edx
	jl	 .L3
	jmp	 .L4
.L0:
	xorps	%xmm0, %xmm0
	retq
.L1:
	xorl	%edx, %edx
	xorps	%xmm0, %xmm0
	cmpl	%esi, %edx
	jge	 .L4
.L3:
	movl	%edx, %ecx
	subl	%edx, %esi
	movq	%rcx, %rdx
	notq	%rdx
	addq	%rax, %rdx
	andq	$3, %rsi
	je	 .L5
	nopl	(%rax)
.L6:
	movss	(%rdi,%rcx,4), %xmm1
	mulss	%xmm1, %xmm1
	addss	%xmm1, %xmm0
	addq	$1, %rcx
	addq	$-1, %rsi
	jne	 .L6
.L5:
	cmpq	$3, %rdx
	jb	 .L4
	nopl	(%rax)
.L7:
	movss	(%rdi,%rcx,4), %xmm1
	movss	4(%rdi,%rcx,4), %xmm2
	mulss	%xmm1, %xmm1
	addss	%xmm0, %xmm1
	mulss	%xmm2, %xmm2
	addss	%xmm1, %xmm2
	movss	8(%rdi,%rcx,4), %xmm1
	mulss	%xmm1, %xmm1
	addss	%xmm2, %xmm1
	movss	12(%rdi,%rcx,4), %xmm0
	mulss	%xmm0, %xmm0
	addss	%xmm1, %xmm0
	addq	$4, %rcx
	cmpq	%rcx, %rax
	jne	 .L7
.L4:
	xorps	%xmm1, %xmm1
	ucomiss	%xmm1, %xmm0
	jb	 .L8
	sqrtss	%xmm0, %xmm0
	retq
.L8:
	jmp	 <len+0x102>