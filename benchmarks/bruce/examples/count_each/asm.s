	.text
	.file	"ref.c"
	.globl	count_each
	.p2align	4, 0x90
	.type	count_each,@function
count_each:
	testl	%edi, %edi
	jle	.LBB0_3
	movl	$3435973837, %r8d
	.p2align	4, 0x90
.LBB0_2:
	movl	%edi, %ecx
	imulq	%r8, %rcx
	shrq	$35, %rcx
	leal	(%rcx,%rcx), %edx
	leal	(%rdx,%rdx,4), %edx
	movl	%edi, %eax
	subl	%edx, %eax
	addl	$1, (%rsi,%rax,4)
	cmpl	$9, %edi
	movl	%ecx, %edi
	ja	.LBB0_2
.LBB0_3:
	retq
.Lfunc_end0:
	.size	count_each, .Lfunc_end0-count_each

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
