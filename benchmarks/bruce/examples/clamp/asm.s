	.text
	.file	"ref.c"
	.globl	clamp
	.p2align	4, 0x90
	.type	clamp,@function
clamp:
	xorl	%eax, %eax
	testl	%esi, %esi
	cmovgl	%esi, %eax
	jle	.LBB0_25
	cmpl	$8, %eax
	jae	.LBB0_3
	xorl	%ecx, %ecx
	jmp	.LBB0_22
.LBB0_3:
	movl	%eax, %ecx
	andl	$2147483640, %ecx
	xorl	%edx, %edx
	jmp	.LBB0_4
	.p2align	4, 0x90
.LBB0_20:
	addq	$8, %rdx
	cmpq	%rdx, %rcx
	je	.LBB0_21
.LBB0_4:
	movdqu	(%rdi,%rdx,4), %xmm1
	pxor	%xmm0, %xmm0
	pcmpgtd	%xmm1, %xmm0
	movd	%xmm0, %esi
	testb	$1, %sil
	jne	.LBB0_5
	pextrw	$2, %xmm0, %esi
	testb	$1, %sil
	jne	.LBB0_7
.LBB0_8:
	pextrw	$4, %xmm0, %esi
	testb	$1, %sil
	jne	.LBB0_9
.LBB0_10:
	pextrw	$6, %xmm0, %esi
	testb	$1, %sil
	je	.LBB0_12
.LBB0_11:
	movl	$0, 12(%rdi,%rdx,4)
.LBB0_12:
	movdqu	16(%rdi,%rdx,4), %xmm1
	pxor	%xmm0, %xmm0
	pcmpgtd	%xmm1, %xmm0
	movd	%xmm0, %esi
	testb	$1, %sil
	jne	.LBB0_13
	pextrw	$2, %xmm0, %esi
	testb	$1, %sil
	jne	.LBB0_15
.LBB0_16:
	pextrw	$4, %xmm0, %esi
	testb	$1, %sil
	jne	.LBB0_17
.LBB0_18:
	pextrw	$6, %xmm0, %esi
	testb	$1, %sil
	je	.LBB0_20
	jmp	.LBB0_19
	.p2align	4, 0x90
.LBB0_5:
	movl	$0, (%rdi,%rdx,4)
	pextrw	$2, %xmm0, %esi
	testb	$1, %sil
	je	.LBB0_8
.LBB0_7:
	movl	$0, 4(%rdi,%rdx,4)
	pextrw	$4, %xmm0, %esi
	testb	$1, %sil
	je	.LBB0_10
.LBB0_9:
	movl	$0, 8(%rdi,%rdx,4)
	pextrw	$6, %xmm0, %esi
	testb	$1, %sil
	jne	.LBB0_11
	jmp	.LBB0_12
	.p2align	4, 0x90
.LBB0_13:
	movl	$0, 16(%rdi,%rdx,4)
	pextrw	$2, %xmm0, %esi
	testb	$1, %sil
	je	.LBB0_16
.LBB0_15:
	movl	$0, 20(%rdi,%rdx,4)
	pextrw	$4, %xmm0, %esi
	testb	$1, %sil
	je	.LBB0_18
.LBB0_17:
	movl	$0, 24(%rdi,%rdx,4)
	pextrw	$6, %xmm0, %esi
	testb	$1, %sil
	je	.LBB0_20
.LBB0_19:
	movl	$0, 28(%rdi,%rdx,4)
	jmp	.LBB0_20
.LBB0_21:
	cmpq	%rax, %rcx
	jne	.LBB0_22
.LBB0_25:
	retq
	.p2align	4, 0x90
.LBB0_24:
	addq	$1, %rcx
	cmpq	%rcx, %rax
	je	.LBB0_25
.LBB0_22:
	cmpl	$0, (%rdi,%rcx,4)
	jns	.LBB0_24
	movl	$0, (%rdi,%rcx,4)
	jmp	.LBB0_24
.Lfunc_end0:
	.size	clamp, .Lfunc_end0-clamp

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
