	.text
	.file	"ref.c"
	.globl	mean
	.p2align	4, 0x90
	.type	mean,@function
mean:
	xorl	%ecx, %ecx
	testl	%esi, %esi
	cmovgl	%esi, %ecx
	jle	.LBB0_1
	leaq	-1(%rcx), %rdx
	movl	%ecx, %eax
	andl	$7, %eax
	cmpq	$7, %rdx
	jae	.LBB0_8
	xorps	%xmm0, %xmm0
	xorl	%edx, %edx
	jmp	.LBB0_4
.LBB0_1:
	xorps	%xmm0, %xmm0
	jmp	.LBB0_7
.LBB0_8:
	andl	$2147483640, %ecx
	xorps	%xmm0, %xmm0
	xorl	%edx, %edx
	.p2align	4, 0x90
.LBB0_9:
	addss	(%rdi,%rdx,4), %xmm0
	addss	4(%rdi,%rdx,4), %xmm0
	addss	8(%rdi,%rdx,4), %xmm0
	addss	12(%rdi,%rdx,4), %xmm0
	addss	16(%rdi,%rdx,4), %xmm0
	addss	20(%rdi,%rdx,4), %xmm0
	addss	24(%rdi,%rdx,4), %xmm0
	addss	28(%rdi,%rdx,4), %xmm0
	addq	$8, %rdx
	cmpq	%rdx, %rcx
	jne	.LBB0_9
.LBB0_4:
	testq	%rax, %rax
	je	.LBB0_7
	leaq	(%rdi,%rdx,4), %rcx
	xorl	%edx, %edx
	.p2align	4, 0x90
.LBB0_6:
	addss	(%rcx,%rdx,4), %xmm0
	addq	$1, %rdx
	cmpq	%rdx, %rax
	jne	.LBB0_6
.LBB0_7:
	cvtsi2ss	%esi, %xmm1
	divss	%xmm1, %xmm0
	retq
.Lfunc_end0:
	.size	mean, .Lfunc_end0-mean

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
