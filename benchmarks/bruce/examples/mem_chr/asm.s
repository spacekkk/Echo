	.text
	.file	"ref.c"
	.globl	mem_chr
	.p2align	4, 0x90
	.type	mem_chr,@function
mem_chr:
	xorl	%eax, %eax
	testl	%edx, %edx
	cmovlel	%eax, %edx
	jle	.LBB0_6
	cmpl	$1, %edx
	jne	.LBB0_7
	xorl	%eax, %eax
	xorl	%r9d, %r9d
.LBB0_3:
	testb	$1, %dl
	je	.LBB0_6
	testq	%rax, %rax
	je	.LBB0_5
.LBB0_6:
	retq
.LBB0_7:
	movl	%edx, %r8d
	andl	$2147483646, %r8d
	leaq	1(%rdi), %rcx
	xorl	%eax, %eax
	xorl	%r9d, %r9d
	jmp	.LBB0_8
	.p2align	4, 0x90
.LBB0_15:
	addq	$2, %r9
	addq	$2, %rcx
	cmpq	%r9, %r8
	je	.LBB0_3
.LBB0_8:
	testq	%rax, %rax
	jne	.LBB0_12
	cmpb	%sil, -1(%rcx)
	je	.LBB0_10
	xorl	%eax, %eax
	.p2align	4, 0x90
.LBB0_12:
	testq	%rax, %rax
	jne	.LBB0_15
.LBB0_13:
	movq	%rcx, %rax
	cmpb	%sil, (%rcx)
	je	.LBB0_15
	xorl	%eax, %eax
	jmp	.LBB0_15
.LBB0_10:
	leaq	-1(%rcx), %rax
	testq	%rax, %rax
	jne	.LBB0_15
	jmp	.LBB0_13
.LBB0_5:
	leaq	(%rdi,%r9), %rcx
	xorl	%eax, %eax
	cmpb	%sil, (%rdi,%r9)
	cmoveq	%rcx, %rax
	retq
.Lfunc_end0:
	.size	mem_chr, .Lfunc_end0-mem_chr

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
