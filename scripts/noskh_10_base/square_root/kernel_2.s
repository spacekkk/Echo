square_root:
	.cfi_startproc
	pushq	%r15
	pushq	%r14
	pushq	%r12
	pushq	%rbx
	pushq	%rax
	testl	%esi, %esi
	jle	 .L0
	movq	%rdi, %r14
	movl	%esi, %r15d
	cmpl	$1, %esi
	jne	 .L1
	xorl	%ebx, %ebx
.L6:
	testb	$1, %r15b
	je	 .L0
	movss	(%r14,%rbx,4), %xmm0
	xorps	%xmm1, %xmm1
	ucomiss	%xmm1, %xmm0
	jbe	 .L0
	jb	 .L2
	sqrtss	%xmm0, %xmm0
	jmp	 .L3
.L1:
	movl	%r15d, %r12d
	andl	$-2, %r12d
	xorl	%ebx, %ebx
	xorps	%xmm1, %xmm1
	jmp	 .L4
nopw	%cs:(%rax,%rax)
.L13:
	callq	 .L5
.L5:
	xorps	%xmm1, %xmm1
.L14:
	movss	%xmm0, 4(%r14,%rbx,4)
.L8:
	addq	$2, %rbx
	cmpq	%rbx, %r12
	je	 .L6
.L4:
	movss	(%r14,%rbx,4), %xmm0
	ucomiss	%xmm1, %xmm0
	ja	 .L7
	movss	4(%r14,%rbx,4), %xmm0
	ucomiss	%xmm1, %xmm0
	jbe	 .L8
	jmp	 .L9
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L7:
	jb	 .L10
	sqrtss	%xmm0, %xmm0
	jmp	 .L11
	nopl	(%rax,%rax)
.L10:
	callq	 .L12
.L12:
	xorps	%xmm1, %xmm1
.L11:
	movss	%xmm0, (%r14,%rbx,4)
	movss	4(%r14,%rbx,4), %xmm0
	ucomiss	%xmm1, %xmm0
	jbe	 .L8
.L9:
	jb	 .L13
	sqrtss	%xmm0, %xmm0
	jmp	 .L14
.L2:
	callq	 .L3
.L3:
	movss	%xmm0, (%r14,%rbx,4)
.L0:
	addq	$8, %rsp
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
	retq