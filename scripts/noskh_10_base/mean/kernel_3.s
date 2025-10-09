mean:
	.cfi_startproc
	testl	%edi, %edi
	jle	 .L0
	cmpl	$8, %edi
	jae	 .L1
	xorl	%ecx, %ecx
	xorps	%xmm0, %xmm0
	cmpl	%edi, %ecx
	jl	 .L2
	jmp	 .L3
.L0:
	xorps	%xmm0, %xmm0
	retq
.L1:
	leal	-8(%rdi), %eax
	xorps	%xmm0, %xmm0
	xorl	%ecx, %ecx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L4:
	movss	(%rsi,%rcx,4), %xmm1
	addss	4(%rsi,%rcx,4), %xmm1
	addss	8(%rsi,%rcx,4), %xmm1
	addss	12(%rsi,%rcx,4), %xmm1
	addss	16(%rsi,%rcx,4), %xmm1
	addss	20(%rsi,%rcx,4), %xmm1
	addss	24(%rsi,%rcx,4), %xmm1
	addss	28(%rsi,%rcx,4), %xmm1
	addss	%xmm1, %xmm0
	addq	$8, %rcx
	cmpq	%rax, %rcx
	jbe	 .L4
	movl	%edi, %ecx
	andl	$-8, %ecx
	cmpl	%edi, %ecx
	jge	 .L3
.L2:
	movl	%ecx, %eax
	notl	%ecx
	addl	%edi, %ecx
	movl	%edi, %edx
	andl	$7, %edx
	je	 .L5
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L6:
	addss	(%rsi,%rax,4), %xmm0
	addq	$1, %rax
	addl	$-1, %edx
	jne	 .L6
.L5:
	cmpl	$7, %ecx
	jb	 .L3
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L7:
	addss	(%rsi,%rax,4), %xmm0
	addss	4(%rsi,%rax,4), %xmm0
	addss	8(%rsi,%rax,4), %xmm0
	addss	12(%rsi,%rax,4), %xmm0
	addss	16(%rsi,%rax,4), %xmm0
	addss	20(%rsi,%rax,4), %xmm0
	addss	24(%rsi,%rax,4), %xmm0
	addss	28(%rsi,%rax,4), %xmm0
	addq	$8, %rax
	cmpl	%edi, %eax
	jl	 .L7
.L3:
	xorps	%xmm1, %xmm1
	cvtsi2ss	%edi, %xmm1
	divss	%xmm1, %xmm0
	retq