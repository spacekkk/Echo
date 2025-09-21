	.text
	.file	"ref.c"
	.globl	len
	.p2align	4, 0x90
	.type	len,@function
len:
	xorl	%ecx, %ecx
	xorps	%xmm1, %xmm1
	xorps	%xmm0, %xmm0
	testl	%esi, %esi
	cmovgl	%esi, %ecx
	jle	.LBB0_6
	leaq	-1(%rcx), %rdx
	movl	%ecx, %eax
	andl	$3, %eax
	cmpq	$3, %rdx
	jae	.LBB0_8
	xorps	%xmm0, %xmm0
	xorl	%edx, %edx
	jmp	.LBB0_3
.LBB0_8:
	andl	$2147483644, %ecx
	xorps	%xmm0, %xmm0
	xorl	%edx, %edx
	.p2align	4, 0x90
.LBB0_9:
	movss	(%rdi,%rdx,4), %xmm2
	movss	4(%rdi,%rdx,4), %xmm3
	mulss	%xmm2, %xmm2
	addss	%xmm0, %xmm2
	mulss	%xmm3, %xmm3
	addss	%xmm2, %xmm3
	movss	8(%rdi,%rdx,4), %xmm2
	mulss	%xmm2, %xmm2
	addss	%xmm3, %xmm2
	movss	12(%rdi,%rdx,4), %xmm0
	mulss	%xmm0, %xmm0
	addss	%xmm2, %xmm0
	addq	$4, %rdx
	cmpq	%rdx, %rcx
	jne	.LBB0_9
.LBB0_3:
	testq	%rax, %rax
	je	.LBB0_6
	leaq	(%rdi,%rdx,4), %rcx
	xorl	%edx, %edx
	.p2align	4, 0x90
.LBB0_5:
	movss	(%rcx,%rdx,4), %xmm2
	mulss	%xmm2, %xmm2
	addss	%xmm2, %xmm0
	addq	$1, %rdx
	cmpq	%rdx, %rax
	jne	.LBB0_5
.LBB0_6:
	ucomiss	%xmm1, %xmm0
	jb	.LBB0_10
	sqrtss	%xmm0, %xmm0
	retq
.LBB0_10:
	jmp	sqrtf@PLT
.Lfunc_end0:
	.size	len, .Lfunc_end0-len

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
