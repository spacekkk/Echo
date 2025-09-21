	.text
	.file	"ref.c"
	.globl	str_spn
	.p2align	4, 0x90
	.type	str_spn,@function
str_spn:
	movb	(%rdi), %r10b
	xorl	%eax, %eax
	testb	%r10b, %r10b
	je	.LBB0_7
	movb	(%rsi), %r8b
	testb	%r8b, %r8b
	je	.LBB0_7
	addq	$1, %rsi
	xorl	%eax, %eax
	movl	$1, %r9d
	.p2align	4, 0x90
.LBB0_3:
	xorl	%ecx, %ecx
	movq	%rsi, %rdx
	movl	%r8d, %r11d
	.p2align	4, 0x90
.LBB0_4:
	cmpb	%r11b, %r10b
	movzbl	%cl, %ecx
	cmovel	%r9d, %ecx
	movzbl	(%rdx), %r11d
	addq	$1, %rdx
	testb	%r11b, %r11b
	jne	.LBB0_4
	testb	$1, %cl
	je	.LBB0_7
	addl	$1, %eax
	movb	1(%rdi), %r10b
	addq	$1, %rdi
	testb	%r10b, %r10b
	jne	.LBB0_3
.LBB0_7:
	retq
.Lfunc_end0:
	.size	str_spn, .Lfunc_end0-str_spn

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
