	.text
	.file	"ref.c"
	.globl	ger
	.p2align	4, 0x90
	.type	ger,@function
ger:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	xorl	%r15d, %r15d
	testl	%esi, %esi
	movl	$0, %eax
	cmovgl	%esi, %eax
	testl	%edi, %edi
	cmovgl	%edi, %r15d
	jle	.LBB0_15
	testl	%esi, %esi
	jle	.LBB0_15
	movq	%r8, %r14
	movslq	%esi, %r11
	leaq	(%rcx,%rax,4), %rsi
	movq	%rsi, -16(%rsp)
	movl	%eax, %r10d
	andl	$2147483640, %r10d
	movq	%rax, %rsi
	negq	%rsi
	movq	%rsi, -8(%rsp)
	leaq	16(%r8), %rbx
	leaq	(,%r11,4), %r8
	xorl	%esi, %esi
	movq	%r14, %rdi
	movq	%r8, -24(%rsp)
	jmp	.LBB0_3
	.p2align	4, 0x90
.LBB0_14:
	addq	$1, %rsi
	addq	%r8, %rbx
	addq	%r8, %rdi
	cmpq	%r15, %rsi
	je	.LBB0_15
.LBB0_3:
	movq	%rsi, %r13
	imulq	%r11, %r13
	cmpl	$8, %eax
	jae	.LBB0_5
	xorl	%r12d, %r12d
.LBB0_11:
	movq	%r12, %rbp
	testb	$1, %al
	je	.LBB0_13
	movss	(%rdx,%rsi,4), %xmm0
	addq	%r12, %r13
	mulss	(%rcx,%r12,4), %xmm0
	addss	(%r14,%r13,4), %xmm0
	movss	%xmm0, (%r14,%r13,4)
	movq	%r12, %rbp
	orq	$1, %rbp
.LBB0_13:
	notq	%r12
	cmpq	-8(%rsp), %r12
	je	.LBB0_14
	.p2align	4, 0x90
.LBB0_16:
	movss	(%rdx,%rsi,4), %xmm0
	mulss	(%rcx,%rbp,4), %xmm0
	addss	(%rdi,%rbp,4), %xmm0
	movss	%xmm0, (%rdi,%rbp,4)
	movss	(%rdx,%rsi,4), %xmm0
	mulss	4(%rcx,%rbp,4), %xmm0
	addss	4(%rdi,%rbp,4), %xmm0
	movss	%xmm0, 4(%rdi,%rbp,4)
	addq	$2, %rbp
	cmpq	%rbp, %rax
	jne	.LBB0_16
	jmp	.LBB0_14
	.p2align	4, 0x90
.LBB0_5:
	movq	%r11, %r9
	leaq	(%rax,%r13), %r11
	leaq	(%r14,%r13,4), %rbp
	movq	%r14, %r8
	leaq	(%r14,%r11,4), %r11
	leaq	(%rdx,%rsi,4), %r12
	addq	$4, %r12
	leaq	(%rdx,%rsi,4), %r14
	cmpq	%r12, %rbp
	setb	%r12b
	cmpq	%r11, %r14
	setb	%r14b
	cmpq	-16(%rsp), %rbp
	setb	%bpl
	cmpq	%rcx, %r11
	seta	%r11b
	testb	%r14b, %r12b
	jne	.LBB0_6
	movl	$0, %r12d
	andb	%r11b, %bpl
	movq	%r9, %r11
	movq	%r8, %r14
	movq	-24(%rsp), %r8
	jne	.LBB0_11
	movss	(%rdx,%rsi,4), %xmm0
	shufps	$0, %xmm0, %xmm0
	xorl	%ebp, %ebp
	.p2align	4, 0x90
.LBB0_9:
	movups	(%rcx,%rbp,4), %xmm1
	movups	16(%rcx,%rbp,4), %xmm2
	movups	-16(%rbx,%rbp,4), %xmm3
	movups	(%rbx,%rbp,4), %xmm4
	mulps	%xmm0, %xmm1
	addps	%xmm3, %xmm1
	mulps	%xmm0, %xmm2
	addps	%xmm4, %xmm2
	movups	%xmm1, -16(%rbx,%rbp,4)
	movups	%xmm2, (%rbx,%rbp,4)
	addq	$8, %rbp
	cmpq	%rbp, %r10
	jne	.LBB0_9
	movq	%r10, %r12
	cmpq	%rax, %r10
	je	.LBB0_14
	jmp	.LBB0_11
.LBB0_6:
	xorl	%r12d, %r12d
	movq	%r9, %r11
	movq	%r8, %r14
	movq	-24(%rsp), %r8
	jmp	.LBB0_11
.LBB0_15:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.Lfunc_end0:
	.size	ger, .Lfunc_end0-ger

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
