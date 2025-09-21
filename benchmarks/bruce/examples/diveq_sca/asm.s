	.text
	.file	"ref.c"
	.globl	diveq_sca
	.p2align	4, 0x90
	.type	diveq_sca,@function
diveq_sca:
	xorl	%r8d, %r8d
	testl	%edx, %edx
	cmovgl	%edx, %r8d
	jle	.LBB0_5
	cmpl	$1, %r8d
	jne	.LBB0_6
	xorl	%ecx, %ecx
	jmp	.LBB0_3
.LBB0_6:
	movl	%r8d, %r10d
	andl	$2147483646, %r10d
	xorl	%ecx, %ecx
	.p2align	4, 0x90
.LBB0_7:
	movl	(%rdi,%rcx,4), %eax
	movl	4(%rdi,%rcx,4), %r9d
	cltd
	idivl	%esi
	movl	%eax, (%rdi,%rcx,4)
	movl	%r9d, %eax
	cltd
	idivl	%esi
	movl	%eax, 4(%rdi,%rcx,4)
	addq	$2, %rcx
	cmpq	%rcx, %r10
	jne	.LBB0_7
.LBB0_3:
	testb	$1, %r8b
	je	.LBB0_5
	movl	(%rdi,%rcx,4), %eax
	cltd
	idivl	%esi
	movl	%eax, (%rdi,%rcx,4)
.LBB0_5:
	retq
.Lfunc_end0:
	.size	diveq_sca, .Lfunc_end0-diveq_sca

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
