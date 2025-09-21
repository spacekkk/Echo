	.text
	.file	"ref.c"
	.globl	n_m_sum
	.p2align	4, 0x90
	.type	n_m_sum,@function
n_m_sum:
	cmpl	%edi, %esi
	cmovlel	%edi, %esi
	movl	%edi, %ecx
	notl	%ecx
	addl	%esi, %ecx
	movl	%esi, %eax
	subl	%edi, %eax
	movq	%rax, %rdx
	imulq	%rcx, %rdx
	shrq	%rdx
	imull	%edi, %eax
	addl	%edx, %eax
	retq
.Lfunc_end0:
	.size	n_m_sum, .Lfunc_end0-n_m_sum

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
