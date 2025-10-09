mean:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	cmpl	$8, %esi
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
	leal	-8(%rsi), %eax
	xorps	%xmm0, %xmm0
	xorl	%ecx, %ecx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L4:
	movss	(%rdi,%rcx,4), %xmm1
	addss	4(%rdi,%rcx,4), %xmm1
	addss	8(%rdi,%rcx,4), %xmm1
	addss	12(%rdi,%rcx,4), %xmm1
	addss	16(%rdi,%rcx,4), %xmm1
	addss	20(%rdi,%rcx,4), %xmm1
	addss	24(%rdi,%rcx,4), %xmm1
	addss	28(%rdi,%rcx,4), %xmm1
	addss	%xmm1, %xmm0
	addq	$8, %rcx
	cmpq	%rax, %rcx
	jbe	 .L4
	movl	%esi, %ecx
	andl	$-8, %ecx
	cmpl	%esi, %ecx
	jge	 .L3
.L2:
	movl	%ecx, %eax
	notl	%ecx
	addl	%esi, %ecx
	movl	%esi, %edx
	andl	$7, %edx
	je	 .L5
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L6:
	addss	(%rdi,%rax,4), %xmm0
	addq	$1, %rax
	addl	$-1, %edx
	jne	 .L6
.L5:
	cmpl	$7, %ecx
	jb	 .L3
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L7:
	addss	(%rdi,%rax,4), %xmm0
	addss	4(%rdi,%rax,4), %xmm0
	addss	8(%rdi,%rax,4), %xmm0
	addss	12(%rdi,%rax,4), %xmm0
	addss	16(%rdi,%rax,4), %xmm0
	addss	20(%rdi,%rax,4), %xmm0
	addss	24(%rdi,%rax,4), %xmm0
	addss	28(%rdi,%rax,4), %xmm0
	addq	$8, %rax
	cmpl	%esi, %eax
	jl	 .L7
.L3:
	xorps	%xmm1, %xmm1
	cvtsi2ss	%esi, %xmm1
	divss	%xmm1, %xmm0
	retq