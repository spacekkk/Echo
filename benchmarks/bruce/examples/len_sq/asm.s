	.text
	.file	"ref.c"
	.globl	len_sq
	.p2align	4, 0x90
	.type	len_sq,@function
len_sq:
	xorl	%ecx, %ecx
	testl	%esi, %esi
	cmovgl	%esi, %ecx
	jle	.LBB0_1
	leaq	-1(%rcx), %rdx
	movl	%ecx, %eax
	andl	$3, %eax
	cmpq	$3, %rdx
	jae	.LBB0_8
	xorps	%xmm0, %xmm0
	xorl	%edx, %edx
	jmp	.LBB0_4
.LBB0_1:
	xorps	%xmm0, %xmm0
	retq
.LBB0_8:
	andl	$2147483644, %ecx
	xorps	%xmm0, %xmm0
	xorl	%edx, %edx
	.p2align	4, 0x90
.LBB0_9:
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
	cmpq	%rdx, %rcx
	jne	.LBB0_9
.LBB0_4:
	testq	%rax, %rax
	je	.LBB0_7
	leaq	(%rdi,%rdx,4), %rcx
	xorl	%edx, %edx
	.p2align	4, 0x90
.LBB0_6:
	movss	(%rcx,%rdx,4), %xmm1
	mulss	%xmm1, %xmm1
	addss	%xmm1, %xmm0
	addq	$1, %rdx
	cmpq	%rdx, %rax
	jne	.LBB0_6
.LBB0_7:
	retq
.Lfunc_end0:
	.size	len_sq, .Lfunc_end0-len_sq

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
