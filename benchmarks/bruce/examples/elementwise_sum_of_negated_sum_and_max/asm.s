	.text
	.file	"ref.c"
	.globl	elementwise_sum_of_negated_sum_and_max
	.p2align	4, 0x90
	.type	elementwise_sum_of_negated_sum_and_max,@function
elementwise_sum_of_negated_sum_and_max:
	pushq	%rbp
	movq	%rsp, %rbp
	pushq	%r14
	pushq	%rbx
	movl	%ecx, %eax
	movq	%rsp, %r10
	leaq	15(,%rax,4), %rax
	andq	$-16, %rax
	subq	%rax, %r10
	movq	%r10, %rsp
	xorl	%r8d, %r8d
	testl	%ecx, %ecx
	cmovgl	%ecx, %r8d
	jle	.LBB0_17
	leaq	-1(%r8), %rax
	movl	%r8d, %r9d
	andl	$3, %r9d
	cmpq	$3, %rax
	jae	.LBB0_18
	movl	$1, %eax
	xorl	%r11d, %r11d
	jmp	.LBB0_3
.LBB0_18:
	movl	%r8d, %ebx
	andl	$2147483644, %ebx
	movl	$1, %eax
	xorl	%r11d, %r11d
	.p2align	4, 0x90
.LBB0_19:
	subl	(%rdi,%r11,4), %eax
	movl	%eax, (%r10,%r11,4)
	subl	4(%rdi,%r11,4), %eax
	movl	%eax, 4(%r10,%r11,4)
	subl	8(%rdi,%r11,4), %eax
	movl	%eax, 8(%r10,%r11,4)
	subl	12(%rdi,%r11,4), %eax
	movl	%eax, 12(%r10,%r11,4)
	addq	$4, %r11
	cmpq	%r11, %rbx
	jne	.LBB0_19
.LBB0_3:
	testq	%r9, %r9
	je	.LBB0_6
	leaq	(%r10,%r11,4), %r14
	leaq	(%rdi,%r11,4), %r11
	xorl	%ebx, %ebx
	.p2align	4, 0x90
.LBB0_5:
	subl	(%r11,%rbx,4), %eax
	movl	%eax, (%r14,%rbx,4)
	addq	$1, %rbx
	cmpq	%rbx, %r9
	jne	.LBB0_5
.LBB0_6:
	testl	%ecx, %ecx
	jle	.LBB0_17
	cmpl	$8, %r8d
	jae	.LBB0_9
	xorl	%ecx, %ecx
	jmp	.LBB0_14
.LBB0_9:
	leaq	(%rdx,%r8,4), %rcx
	leaq	(%rdi,%r8,4), %rax
	cmpq	%rdx, %rax
	seta	%r11b
	leaq	(%rsi,%r8,4), %rax
	cmpq	%rdi, %rcx
	seta	%bl
	cmpq	%rdx, %rax
	seta	%al
	cmpq	%rsi, %rcx
	seta	%r9b
	xorl	%ecx, %ecx
	testb	%bl, %r11b
	jne	.LBB0_14
	andb	%r9b, %al
	jne	.LBB0_14
	movl	%r8d, %ecx
	andl	$2147483640, %ecx
	xorl	%eax, %eax
	.p2align	4, 0x90
.LBB0_12:
	movdqu	(%rdi,%rax,4), %xmm0
	movdqu	16(%rdi,%rax,4), %xmm1
	movdqu	(%rsi,%rax,4), %xmm2
	movdqu	16(%rsi,%rax,4), %xmm3
	movdqa	%xmm0, %xmm4
	pcmpgtd	%xmm2, %xmm4
	pand	%xmm4, %xmm0
	pandn	%xmm2, %xmm4
	por	%xmm0, %xmm4
	movdqa	%xmm1, %xmm0
	pcmpgtd	%xmm3, %xmm0
	pand	%xmm0, %xmm1
	pandn	%xmm3, %xmm0
	por	%xmm1, %xmm0
	paddd	(%r10,%rax,4), %xmm4
	paddd	16(%r10,%rax,4), %xmm0
	movdqu	%xmm4, (%rdx,%rax,4)
	movdqu	%xmm0, 16(%rdx,%rax,4)
	addq	$8, %rax
	cmpq	%rax, %rcx
	jne	.LBB0_12
	cmpq	%r8, %rcx
	je	.LBB0_17
.LBB0_14:
	movq	%rcx, %rax
	notq	%rax
	testb	$1, %r8b
	je	.LBB0_16
	movl	(%rdi,%rcx,4), %r9d
	movl	(%rsi,%rcx,4), %ebx
	cmpl	%ebx, %r9d
	cmovgl	%r9d, %ebx
	addl	(%r10,%rcx,4), %ebx
	movl	%ebx, (%rdx,%rcx,4)
	orq	$1, %rcx
.LBB0_16:
	addq	%r8, %rax
	je	.LBB0_17
	.p2align	4, 0x90
.LBB0_20:
	movl	(%rdi,%rcx,4), %eax
	movl	(%rsi,%rcx,4), %ebx
	cmpl	%ebx, %eax
	cmovgl	%eax, %ebx
	addl	(%r10,%rcx,4), %ebx
	movl	%ebx, (%rdx,%rcx,4)
	movl	4(%rdi,%rcx,4), %eax
	movl	4(%rsi,%rcx,4), %ebx
	cmpl	%ebx, %eax
	cmovgl	%eax, %ebx
	addl	4(%r10,%rcx,4), %ebx
	movl	%ebx, 4(%rdx,%rcx,4)
	addq	$2, %rcx
	cmpq	%rcx, %r8
	jne	.LBB0_20
.LBB0_17:
	leaq	-16(%rbp), %rsp
	popq	%rbx
	popq	%r14
	popq	%rbp
	retq
.Lfunc_end0:
	.size	elementwise_sum_of_negated_sum_and_max, .Lfunc_end0-elementwise_sum_of_negated_sum_and_max

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
