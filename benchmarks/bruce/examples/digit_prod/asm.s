	.text
	.file	"ref.c"
	.globl	digit_prod
	.p2align	4, 0x90
	.type	digit_prod,@function
digit_prod:
	movl	$1, %eax
	cmpl	$2, %edi
	jl	.LBB0_3
	movl	$1, %eax
	movl	$3435973837, %r8d
	.p2align	4, 0x90
.LBB0_2:
	movl	%edi, %edx
	imulq	%r8, %rdx
	shrq	$35, %rdx
	leal	(%rdx,%rdx), %esi
	leal	(%rsi,%rsi,4), %esi
	movl	%edi, %ecx
	subl	%esi, %ecx
	imull	%ecx, %eax
	cmpl	$19, %edi
	movl	%edx, %edi
	ja	.LBB0_2
.LBB0_3:
	retq
.Lfunc_end0:
	.size	digit_prod, .Lfunc_end0-digit_prod

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
