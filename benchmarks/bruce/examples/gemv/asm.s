	.text
	.file	"ref.c"
	.globl	gemv
	.p2align	4, 0x90
	.type	gemv,@function
gemv:
	pushq	%r15
	pushq	%r14
	pushq	%r12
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
	movslq	%esi, %r14
	leaq	-1(%r10), %r11
	movl	%r10d, %r12d
	andl	$3, %r12d
	andl	$2147483644, %r10d
	leaq	12(%rdx), %rdi
	shlq	$2, %r14
	xorl	%r15d, %r15d
	jmp	.LBB0_3
	.p2align	4, 0x90
.LBB0_7:
	movss	%xmm0, (%r8,%r15,4)
	addq	$1, %r15
	addq	%r14, %rdi
	addq	%r14, %rdx
	cmpq	%r9, %r15
	je	.LBB0_9
.LBB0_3:
	xorps	%xmm0, %xmm0
	xorl	%esi, %esi
	cmpq	$3, %r11
	jb	.LBB0_4
	.p2align	4, 0x90
.LBB0_10:
	movss	-12(%rdi,%rsi,4), %xmm1
	movss	-8(%rdi,%rsi,4), %xmm2
	mulss	(%rcx,%rsi,4), %xmm1
	mulss	4(%rcx,%rsi,4), %xmm2
	addss	%xmm0, %xmm1
	movss	-4(%rdi,%rsi,4), %xmm3
	mulss	8(%rcx,%rsi,4), %xmm3
	addss	%xmm1, %xmm2
	movss	(%rdi,%rsi,4), %xmm0
	mulss	12(%rcx,%rsi,4), %xmm0
	addss	%xmm2, %xmm3
	addss	%xmm3, %xmm0
	addq	$4, %rsi
	cmpq	%rsi, %r10
	jne	.LBB0_10
.LBB0_4:
	testq	%r12, %r12
	je	.LBB0_7
	leaq	(%rcx,%rsi,4), %rbx
	leaq	(%rdx,%rsi,4), %rsi
	xorl	%eax, %eax
	.p2align	4, 0x90
.LBB0_6:
	movss	(%rsi,%rax,4), %xmm1
	mulss	(%rbx,%rax,4), %xmm1
	addss	%xmm1, %xmm0
	addq	$1, %rax
	cmpq	%rax, %r12
	jne	.LBB0_6
	jmp	.LBB0_7
.LBB0_8:
	shlq	$2, %r9
	movq	%r8, %rdi
	xorl	%esi, %esi
	movq	%r9, %rdx
	callq	memset@PLT
.LBB0_9:
	addq	$8, %rsp
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
	retq
.Lfunc_end0:
	.size	gemv, .Lfunc_end0-gemv

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
