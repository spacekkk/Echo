	.text
	.file	"ref.c"
	.globl	square_root
	.p2align	4, 0x90
	.type	square_root,@function
square_root:
	pushq	%r15
	pushq	%r14
	pushq	%r12
	pushq	%rbx
	pushq	%rax
	xorl	%r15d, %r15d
	testl	%esi, %esi
	cmovgl	%esi, %r15d
	jle	.LBB0_9
	movq	%rdi, %r12
	leaq	-1(%r15), %rax
	movl	%r15d, %r14d
	andl	$3, %r14d
	cmpq	$3, %rax
	jae	.LBB0_10
	xorl	%ebx, %ebx
.LBB0_3:
	testq	%r14, %r14
	je	.LBB0_9
	leaq	(%r12,%rbx,4), %r15
	xorl	%ebx, %ebx
	xorps	%xmm1, %xmm1
	jmp	.LBB0_5
	.p2align	4, 0x90
.LBB0_7:
	callq	sqrtf@PLT
	xorps	%xmm1, %xmm1
	movss	%xmm0, (%r15,%rbx,4)
	addq	$1, %rbx
	cmpq	%rbx, %r14
	je	.LBB0_9
.LBB0_5:
	movss	(%r15,%rbx,4), %xmm0
	ucomiss	%xmm1, %xmm0
	jb	.LBB0_7
	sqrtss	%xmm0, %xmm0
	movss	%xmm0, (%r15,%rbx,4)
	addq	$1, %rbx
	cmpq	%rbx, %r14
	jne	.LBB0_5
.LBB0_9:
	addq	$8, %rsp
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
	retq
.LBB0_10:
	andl	$2147483644, %r15d
	xorl	%ebx, %ebx
	xorps	%xmm1, %xmm1
	jmp	.LBB0_11
	.p2align	4, 0x90
.LBB0_22:
	callq	sqrtf@PLT
	xorps	%xmm1, %xmm1
.LBB0_23:
	movss	%xmm0, 12(%r12,%rbx,4)
	addq	$4, %rbx
	cmpq	%rbx, %r15
	je	.LBB0_3
.LBB0_11:
	movss	(%r12,%rbx,4), %xmm0
	ucomiss	%xmm1, %xmm0
	jb	.LBB0_13
	sqrtss	%xmm0, %xmm0
	movss	%xmm0, (%r12,%rbx,4)
	movss	4(%r12,%rbx,4), %xmm0
	ucomiss	%xmm1, %xmm0
	jae	.LBB0_15
.LBB0_16:
	callq	sqrtf@PLT
	xorps	%xmm1, %xmm1
	movss	%xmm0, 4(%r12,%rbx,4)
	movss	8(%r12,%rbx,4), %xmm0
	ucomiss	%xmm1, %xmm0
	jae	.LBB0_18
.LBB0_19:
	callq	sqrtf@PLT
	xorps	%xmm1, %xmm1
	movss	%xmm0, 8(%r12,%rbx,4)
	movss	12(%r12,%rbx,4), %xmm0
	ucomiss	%xmm1, %xmm0
	jb	.LBB0_22
	jmp	.LBB0_21
	.p2align	4, 0x90
.LBB0_13:
	callq	sqrtf@PLT
	xorps	%xmm1, %xmm1
	movss	%xmm0, (%r12,%rbx,4)
	movss	4(%r12,%rbx,4), %xmm0
	ucomiss	%xmm1, %xmm0
	jb	.LBB0_16
.LBB0_15:
	sqrtss	%xmm0, %xmm0
	movss	%xmm0, 4(%r12,%rbx,4)
	movss	8(%r12,%rbx,4), %xmm0
	ucomiss	%xmm1, %xmm0
	jb	.LBB0_19
.LBB0_18:
	sqrtss	%xmm0, %xmm0
	movss	%xmm0, 8(%r12,%rbx,4)
	movss	12(%r12,%rbx,4), %xmm0
	ucomiss	%xmm1, %xmm0
	jb	.LBB0_22
.LBB0_21:
	sqrtss	%xmm0, %xmm0
	jmp	.LBB0_23
.Lfunc_end0:
	.size	square_root, .Lfunc_end0-square_root

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
