	.text
	.file	"kernel_0.c"
	.globl	str_rchr                        # -- Begin function str_rchr
	.p2align	4, 0x90
	.type	str_rchr,@function
str_rchr:                               # @str_rchr
	.cfi_startproc
# %bb.0:
	movb	(%rdi), %cl
	testb	%cl, %cl
	je	.LBB0_1
# %bb.2:
	movsbl	%sil, %edx
	xorl	%eax, %eax
	.p2align	4, 0x90
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	movsbl	%cl, %ecx
	cmpl	%ecx, %edx
	cmoveq	%rdi, %rax
	movzbl	1(%rdi), %ecx
	addq	$1, %rdi
	testb	%cl, %cl
	jne	.LBB0_3
# %bb.4:
	retq
.LBB0_1:
	xorl	%eax, %eax
	retq
.Lfunc_end0:
	.size	str_rchr, .Lfunc_end0-str_rchr
	.cfi_endproc
                                        # -- End function
	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
