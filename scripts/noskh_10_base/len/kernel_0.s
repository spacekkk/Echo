len:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %eax
	andl	$-4, %eax
	je	 .L1
	movl	%eax, %eax
	xorps	%xmm0, %xmm0
	xorl	%edx, %edx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L2:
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
	jb	 .L2
	cmpl	%esi, %edx
	jl	 .L3
	jmp	 .L4
.L0:
	xorps	%xmm1, %xmm1
	jmp	 .L5
.L1:
	xorl	%edx, %edx
	xorps	%xmm0, %xmm0
	cmpl	%esi, %edx
	jge	 .L4
.L3:
	movl	%edx, %eax
	movl	%esi, %ecx
	subl	%edx, %esi
	movq	%rax, %rdx
	notq	%rdx
	addq	%rcx, %rdx
	andq	$3, %rsi
	je	 .L6
	nop
.L7:
	movss	(%rdi,%rax,4), %xmm1
	mulss	%xmm1, %xmm1
	addss	%xmm1, %xmm0
	addq	$1, %rax
	addq	$-1, %rsi
	jne	 .L7
.L6:
	cmpq	$3, %rdx
	jb	 .L4
	nopl	(%rax)
.L8:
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
	jne	 .L8
.L4:
	xorps	%xmm1, %xmm1
	ucomiss	%xmm1, %xmm0
	jbe	 .L5
	xorps	%xmm1, %xmm1
	ucomiss	%xmm1, %xmm0
	jb	 .L9
	sqrtss	%xmm0, %xmm0
	retq
.L5:
	movaps	%xmm1, %xmm0
	retq
.L9:
	jmp	 <len+0x10e>