noteq:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	testq	%rdx, %rdx
	je	 .L0
	movq	%rdx, %r8
	andq	$-8, %r8
	je	 .L1
	xorl	%r10d, %r10d
	xorl	%ecx, %ecx
	xorl	%r9d, %r9d
	nopl	(%rax,%rax)
.L3:
	movdqu	(%rdi,%r9,4), %xmm0
	movdqu	16(%rdi,%r9,4), %xmm1
	movdqu	(%rsi,%r9,4), %xmm2
	pcmpeqd	%xmm0, %xmm2
	movdqu	16(%rsi,%r9,4), %xmm0
	pcmpeqd	%xmm1, %xmm0
	packssdw	%xmm0, %xmm2
	packsswb	%xmm2, %xmm2
	pmovmskb	%xmm2, %ebp
	movl	%ebp, %r11d
	shrb	$7, %r11b
	movl	%ebp, %r14d
	andb	$64, %r14b
	shrb	$6, %r14b
	movl	%ebp, %r15d
	andb	$32, %r15b
	shrb	$5, %r15b
	movl	%ebp, %r12d
	andb	$16, %r12b
	shrb	$4, %r12b
	movl	%ebp, %r13d
	andb	$8, %r13b
	shrb	$3, %r13b
	movl	%ebp, %eax
	andb	$4, %al
	shrb	$2, %al
	movl	%ebp, %ebx
	andb	$2, %bl
	shrb	%bl
	andl	$1, %ebp
	orq	%rcx, %rbp
	movzbl	%bl, %ebx
	shlq	$8, %rbx
	orq	%rbp, %rbx
	movzbl	%al, %eax
	shlq	$16, %rax
	movzbl	%r13b, %ecx
	shlq	$24, %rcx
	orq	%rax, %rcx
	orq	%rbx, %rcx
	movzbl	%r12b, %eax
	orq	%r10, %rax
	movzbl	%r15b, %ebx
	shlq	$8, %rbx
	orq	%rax, %rbx
	movzbl	%r14b, %eax
	shlq	$16, %rax
	movzbl	%r11b, %r10d
	shlq	$24, %r10
	orq	%rax, %r10
	orq	%rbx, %r10
	movq	%r10, %rbp
	andq	%rcx, %rbp
	movl	$1, %eax
	cmpq	$-1, %rbp
	jne	 .L2
	addq	$8, %r9
	cmpq	%r8, %r9
	jb	 .L3
	cmpq	%rdx, %r9
	jae	 .L0
	nop
.L4:
	movl	(%rdi,%r9,4), %ecx
	cmpl	(%rsi,%r9,4), %ecx
	jne	 .L2
	addq	$1, %r9
	cmpq	%r9, %rdx
	jne	 .L4
	jmp	 .L0
.L1:
	xorl	%eax, %eax
	nopw	(%rax,%rax)
.L6:
	movl	(%rdi,%rax,4), %ecx
	cmpl	(%rsi,%rax,4), %ecx
	jne	 .L5
	addq	$1, %rax
	cmpq	%rax, %rdx
	jne	 .L6
.L0:
	xorl	%eax, %eax
.L2:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.L5:
	movl	$1, %eax
	jmp	 .L2