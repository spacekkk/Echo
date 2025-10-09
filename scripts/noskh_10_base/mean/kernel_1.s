mean:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %eax
	andl	$-8, %eax
	je	 .L1
	movl	%eax, %eax
	xorps	%xmm0, %xmm0
	xorl	%edx, %edx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L2:
	addss	(%rdi,%rdx,4), %xmm0
	addss	4(%rdi,%rdx,4), %xmm0
	addss	8(%rdi,%rdx,4), %xmm0
	addss	12(%rdi,%rdx,4), %xmm0
	addss	16(%rdi,%rdx,4), %xmm0
	addss	20(%rdi,%rdx,4), %xmm0
	addss	24(%rdi,%rdx,4), %xmm0
	addss	28(%rdi,%rdx,4), %xmm0
	addq	$8, %rdx
	cmpq	%rax, %rdx
	jb	 .L2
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
	movl	%edx, %eax
	movl	%esi, %r8d
	movl	%esi, %ecx
	subl	%edx, %ecx
	movq	%rax, %rdx
	notq	%rdx
	addq	%r8, %rdx
	andq	$7, %rcx
	je	 .L5
nopw	%cs:(%rax,%rax)
.L6:
	addss	(%rdi,%rax,4), %xmm0
	addq	$1, %rax
	addq	$-1, %rcx
	jne	 .L6
.L5:
	cmpq	$7, %rdx
	jb	 .L4
nopw	%cs:(%rax,%rax)
	nop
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
	cmpq	%rax, %r8
	jne	 .L7
.L4:
	cvtsi2ss	%esi, %xmm1
	divss	%xmm1, %xmm0
	retq