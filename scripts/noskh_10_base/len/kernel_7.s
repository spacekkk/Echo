len:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	cmpl	$4, %esi
	jae	 .L1
	xorl	%ecx, %ecx
	xorps	%xmm0, %xmm0
	cmpl	%esi, %ecx
	jl	 .L2
	jmp	 .L3
.L0:
	xorps	%xmm0, %xmm0
	retq
.L1:
	leal	-4(%rsi), %eax
	xorps	%xmm0, %xmm0
	xorl	%ecx, %ecx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L4:
	movss	(%rdi,%rcx,4), %xmm1
	movss	4(%rdi,%rcx,4), %xmm2
	mulss	%xmm2, %xmm2
	mulss	%xmm1, %xmm1
	addss	%xmm2, %xmm1
	movss	8(%rdi,%rcx,4), %xmm2
	mulss	%xmm2, %xmm2
	addss	%xmm1, %xmm2
	movss	12(%rdi,%rcx,4), %xmm1
	mulss	%xmm1, %xmm1
	addss	%xmm2, %xmm1
	addss	%xmm1, %xmm0
	addq	$4, %rcx
	cmpq	%rax, %rcx
	jbe	 .L4
	movl	%esi, %ecx
	andl	$-4, %ecx
	cmpl	%esi, %ecx
	jge	 .L3
.L2:
	movl	%ecx, %eax
	notl	%ecx
	addl	%esi, %ecx
	movl	%esi, %edx
	andl	$3, %edx
	je	 .L5
nopw	%cs:(%rax,%rax)
.L6:
	movss	(%rdi,%rax,4), %xmm1
	mulss	%xmm1, %xmm1
	addss	%xmm1, %xmm0
	addq	$1, %rax
	addl	$-1, %edx
	jne	 .L6
.L5:
	cmpl	$3, %ecx
	jb	 .L3
	nopl	(%rax,%rax)
.L7:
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
	cmpl	%esi, %eax
	jl	 .L7
.L3:
	xorps	%xmm1, %xmm1
	ucomiss	%xmm1, %xmm0
	jb	 .L8
	sqrtss	%xmm0, %xmm0
	retq
.L8:
	jmp	 <len+0x101>