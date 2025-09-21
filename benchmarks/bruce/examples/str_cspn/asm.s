	.text
	.file	"ref.c"
	.globl	str_cspn
	.p2align	4, 0x90
	.type	str_cspn,@function
str_cspn:
	movb	(%rdi), %r8b
	xorl	%eax, %eax
	testb	%r8b, %r8b
	je	.LBB0_5
.LBB0_2:
	movq	%rsi, %rdx
	.p2align	4, 0x90
.LBB0_3:
	movzbl	(%rdx), %ecx
	testb	%cl, %cl
	je	.LBB0_6
	addq	$1, %rdx
	cmpb	%cl, %r8b
	jne	.LBB0_3
	jmp	.LBB0_5
	.p2align	4, 0x90
.LBB0_6:
	addl	$1, %eax
	movb	1(%rdi), %r8b
	addq	$1, %rdi
	testb	%r8b, %r8b
	jne	.LBB0_2
.LBB0_5:
	retq
.Lfunc_end0:
	.size	str_cspn, .Lfunc_end0-str_cspn

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
