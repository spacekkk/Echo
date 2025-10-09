square_root:
	.cfi_startproc
	pushq	%r15
	pushq	%r14
	pushq	%r12
	pushq	%rbx
	pushq	%rax
	testl	%esi, %esi
	jle	 .L0
	movq	%rdi, %r12
	movl	%esi, %r15d
	leaq	-1(%r15), %rax
	movl	%r15d, %r14d
	andl	$3, %r14d
	cmpq	$3, %rax
	jae	 .L1
	xorl	%ebx, %ebx
.L7:
	testq	%r14, %r14
	je	 .L0
	leaq	(%r12,%rbx,4), %r15
	xorl	%ebx, %ebx
	xorps	%xmm1, %xmm1
	jmp	 .L2
nopw	%cs:(%rax,%rax)
	nop
.L4:
	callq	 .L3
.L3:
	xorps	%xmm1, %xmm1
	movss	%xmm0, (%r15,%rbx,4)
	addq	$1, %rbx
	cmpq	%rbx, %r14
	je	 .L0
.L2:
	movss	(%r15,%rbx,4), %xmm0
	ucomiss	%xmm1, %xmm0
	jb	 .L4
	sqrtss	%xmm0, %xmm0
	movss	%xmm0, (%r15,%rbx,4)
	addq	$1, %rbx
	cmpq	%rbx, %r14
	jne	 .L2
.L0:
	addq	$8, %rsp
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
	retq
.L1:
	andl	$-4, %r15d
	xorl	%ebx, %ebx
	xorps	%xmm1, %xmm1
	jmp	 .L5
	nopl	(%rax)
.L13:
	callq	 .L6
.L6:
	xorps	%xmm1, %xmm1
.L18:
	movss	%xmm0, 12(%r12,%rbx,4)
	addq	$4, %rbx
	cmpq	%rbx, %r15
	je	 .L7
.L5:
	movss	(%r12,%rbx,4), %xmm0
	ucomiss	%xmm1, %xmm0
	jb	 .L8
	sqrtss	%xmm0, %xmm0
	movss	%xmm0, (%r12,%rbx,4)
	movss	4(%r12,%rbx,4), %xmm0
	ucomiss	%xmm1, %xmm0
	jae	 .L9
.L16:
	callq	 .L10
.L10:
	xorps	%xmm1, %xmm1
	movss	%xmm0, 4(%r12,%rbx,4)
	movss	8(%r12,%rbx,4), %xmm0
	ucomiss	%xmm1, %xmm0
	jae	 .L11
.L17:
	callq	 .L12
.L12:
	xorps	%xmm1, %xmm1
	movss	%xmm0, 8(%r12,%rbx,4)
	movss	12(%r12,%rbx,4), %xmm0
	ucomiss	%xmm1, %xmm0
	jb	 .L13
	jmp	 .L14
nopw	%cs:(%rax,%rax)
	nop
.L8:
	callq	 .L15
.L15:
	xorps	%xmm1, %xmm1
	movss	%xmm0, (%r12,%rbx,4)
	movss	4(%r12,%rbx,4), %xmm0
	ucomiss	%xmm1, %xmm0
	jb	 .L16
.L9:
	sqrtss	%xmm0, %xmm0
	movss	%xmm0, 4(%r12,%rbx,4)
	movss	8(%r12,%rbx,4), %xmm0
	ucomiss	%xmm1, %xmm0
	jb	 .L17
.L11:
	sqrtss	%xmm0, %xmm0
	movss	%xmm0, 8(%r12,%rbx,4)
	movss	12(%r12,%rbx,4), %xmm0
	ucomiss	%xmm1, %xmm0
	jb	 .L13
.L14:
	sqrtss	%xmm0, %xmm0
	jmp	 .L18