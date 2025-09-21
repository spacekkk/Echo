	.text
	.file	"ref.c"
	.globl	convol
	.p2align	4, 0x90
	.type	convol,@function
convol:
	pushq	%r14
	pushq	%rbx
	pushq	%rax
	xorl	%r9d, %r9d
	testl	%esi, %esi
	movl	$0, %r10d
	cmovgl	%esi, %r10d
	testl	%edi, %edi
	cmovgl	%edi, %r9d
	jle	.LBB0_9
	testl	%esi, %esi
	jle	.LBB0_8
	movl	%r10d, %esi
	andl	$2147483646, %esi
	movq	$-1, %r11
	xorl	%r14d, %r14d
	jmp	.LBB0_3
	.p2align	4, 0x90
.LBB0_10:
	movl	%eax, %eax
	movss	(%rdx,%rax,4), %xmm1
	cvtss2sd	%xmm1, %xmm1
.LBB0_11:
	cvtsd2ss	%xmm1, %xmm1
	mulss	(%rcx,%rdi,4), %xmm1
	addss	%xmm1, %xmm0
.LBB0_12:
	movss	%xmm0, (%r8,%r14,4)
	addq	$1, %r14
	addq	$1, %r11
	cmpq	%r9, %r14
	je	.LBB0_9
.LBB0_3:
	cmpl	$1, %r10d
	jne	.LBB0_13
	xorps	%xmm0, %xmm0
	xorl	%edi, %edi
.LBB0_5:
	testb	$1, %r10b
	je	.LBB0_12
	movq	%r14, %rax
	subq	%rdi, %rax
	jns	.LBB0_10
	xorps	%xmm1, %xmm1
	jmp	.LBB0_11
	.p2align	4, 0x90
.LBB0_13:
	xorps	%xmm1, %xmm1
	movq	%r11, %rax
	xorl	%edi, %edi
	jmp	.LBB0_14
	.p2align	4, 0x90
.LBB0_18:
	cvtsd2ss	%xmm2, %xmm2
	mulss	(%rcx,%rdi,4), %xmm2
	addss	%xmm2, %xmm1
	cvtsd2ss	%xmm0, %xmm0
	mulss	4(%rcx,%rdi,4), %xmm0
	addss	%xmm1, %xmm0
	addq	$2, %rdi
	addq	$-2, %rax
	movaps	%xmm0, %xmm1
	cmpq	%rdi, %rsi
	je	.LBB0_5
.LBB0_14:
	movq	%rax, %rbx
	incq	%rbx
	xorps	%xmm0, %xmm0
	xorps	%xmm2, %xmm2
	js	.LBB0_16
	movl	%ebx, %ebx
	movss	(%rdx,%rbx,4), %xmm2
	cvtss2sd	%xmm2, %xmm2
.LBB0_16:
	testq	%rax, %rax
	js	.LBB0_18
	movl	%eax, %ebx
	movss	(%rdx,%rbx,4), %xmm0
	cvtss2sd	%xmm0, %xmm0
	jmp	.LBB0_18
.LBB0_8:
	shlq	$2, %r9
	movq	%r8, %rdi
	xorl	%esi, %esi
	movq	%r9, %rdx
	callq	memset@PLT
.LBB0_9:
	addq	$8, %rsp
	popq	%rbx
	popq	%r14
	retq
.Lfunc_end0:
	.size	convol, .Lfunc_end0-convol

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
