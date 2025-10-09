multiply_min_diff:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r12
	pushq	%rbx
	testl	%ecx, %ecx
	jle	 .L0
	cmpl	$8, %ecx
	jb	 .L1
	movl	%ecx, %r8d
	andl	$-8, %r8d
	je	 .L2
	movl	%r8d, %r9d
	movl	$10000, %ebp
	xorl	%ebx, %ebx
.L3:
	movdqu	(%rsi,%rbx,4), %xmm0
	movdqu	16(%rsi,%rbx,4), %xmm1
	movdqu	(%rdx,%rbx,4), %xmm2
	psubd	%xmm2, %xmm0
	movdqu	16(%rdx,%rbx,4), %xmm2
	psubd	%xmm2, %xmm1
	movdqa	%xmm1, %xmm2
	pcmpgtd	%xmm0, %xmm2
	pand	%xmm2, %xmm0
	pandn	%xmm1, %xmm2
	por	%xmm0, %xmm2
	pshufd	$238, %xmm2, %xmm0
	movdqa	%xmm0, %xmm1
	pcmpgtd	%xmm2, %xmm1
	pand	%xmm1, %xmm2
	pandn	%xmm0, %xmm1
	por	%xmm2, %xmm1
	pshufd	$85, %xmm1, %xmm0
	movdqa	%xmm0, %xmm2
	pcmpgtd	%xmm1, %xmm2
	pand	%xmm2, %xmm1
	pandn	%xmm0, %xmm2
	por	%xmm1, %xmm2
	movd	%xmm2, %eax
	cmpl	%ebp, %eax
	cmovll	%eax, %ebp
	addq	$8, %rbx
	cmpq	%r9, %rbx
	jb	 .L3
	cmpl	%ecx, %r8d
	jl	 .L4
	jmp	 .L5
.L1:
	movl	(%rsi), %eax
	subl	(%rdx), %eax
	cmpl	$10000, %eax
	movl	$10000, %ebp
	cmovll	%eax, %ebp
	cmpl	$1, %ecx
	je	 .L5
	movl	4(%rsi), %eax
	subl	4(%rdx), %eax
	cmpl	%ebp, %eax
	cmovll	%eax, %ebp
	cmpl	$2, %ecx
	je	 .L5
	movl	8(%rsi), %eax
	subl	8(%rdx), %eax
	cmpl	%ebp, %eax
	cmovll	%eax, %ebp
	cmpl	$3, %ecx
	je	 .L5
	movl	12(%rsi), %eax
	subl	12(%rdx), %eax
	cmpl	%ebp, %eax
	cmovll	%eax, %ebp
	cmpl	$4, %ecx
	je	 .L5
	movl	16(%rsi), %eax
	subl	16(%rdx), %eax
	cmpl	%ebp, %eax
	cmovll	%eax, %ebp
	cmpl	$5, %ecx
	je	 .L5
	movl	20(%rsi), %eax
	subl	20(%rdx), %eax
	cmpl	%ebp, %eax
	cmovll	%eax, %ebp
	cmpl	$6, %ecx
	je	 .L5
	movl	24(%rsi), %eax
	subl	24(%rdx), %eax
	cmpl	%ebp, %eax
	cmovll	%eax, %ebp
	jmp	 .L5
.L2:
	movl	$10000, %ebp
	cmpl	%ecx, %r8d
	jge	 .L5
.L4:
	movslq	%r8d, %r8
	movslq	%ecx, %r9
	movq	%r9, %r10
	subq	%r8, %r10
	cmpq	$8, %r10
	jb	 .L6
	movq	%r10, %r11
	andq	$-8, %r11
	movd	%ebp, %xmm0
	pshufd	$0, %xmm0, %xmm0
	leaq	-8(%r11), %rax
	movq	%rax, %r14
	shrq	$3, %r14
	addq	$1, %r14
	testq	%rax, %rax
	je	 .L7
	movq	%r14, %rbx
	andq	$-2, %rbx
	leaq	(%rdx,%r8,4), %r15
	addq	$48, %r15
	leaq	(%rsi,%r8,4), %r12
	addq	$48, %r12
	xorl	%eax, %eax
	movdqa	%xmm0, %xmm1
	nopl	(%rax,%rax)
.L8:
	movdqu	-48(%r12,%rax,4), %xmm4
	movdqu	-32(%r12,%rax,4), %xmm5
	movdqu	-16(%r12,%rax,4), %xmm3
	movdqu	(%r12,%rax,4), %xmm2
	movdqu	-48(%r15,%rax,4), %xmm6
	psubd	%xmm6, %xmm4
	movdqu	-32(%r15,%rax,4), %xmm6
	psubd	%xmm6, %xmm5
	movdqu	-16(%r15,%rax,4), %xmm6
	psubd	%xmm6, %xmm3
	movdqu	(%r15,%rax,4), %xmm6
	psubd	%xmm6, %xmm2
	movdqa	%xmm0, %xmm6
	pcmpgtd	%xmm4, %xmm6
	pand	%xmm6, %xmm4
	pandn	%xmm0, %xmm6
	por	%xmm4, %xmm6
	movdqa	%xmm1, %xmm4
	pcmpgtd	%xmm5, %xmm4
	pand	%xmm4, %xmm5
	pandn	%xmm1, %xmm4
	por	%xmm5, %xmm4
	movdqa	%xmm6, %xmm0
	pcmpgtd	%xmm3, %xmm0
	pand	%xmm0, %xmm3
	pandn	%xmm6, %xmm0
	por	%xmm3, %xmm0
	movdqa	%xmm4, %xmm1
	pcmpgtd	%xmm2, %xmm1
	pand	%xmm1, %xmm2
	pandn	%xmm4, %xmm1
	por	%xmm2, %xmm1
	addq	$16, %rax
	addq	$-2, %rbx
	jne	 .L8
	testb	$1, %r14b
	je	 .L9
.L18:
	addq	%r8, %rax
	movdqu	(%rsi,%rax,4), %xmm2
	movdqu	16(%rsi,%rax,4), %xmm3
	movdqu	(%rdx,%rax,4), %xmm4
	psubd	%xmm4, %xmm2
	movdqu	16(%rdx,%rax,4), %xmm4
	psubd	%xmm4, %xmm3
	movdqa	%xmm0, %xmm4
	pcmpgtd	%xmm2, %xmm4
	pand	%xmm4, %xmm2
	pandn	%xmm0, %xmm4
	por	%xmm2, %xmm4
	movdqa	%xmm1, %xmm2
	pcmpgtd	%xmm3, %xmm2
	pand	%xmm2, %xmm3
	pandn	%xmm1, %xmm2
	por	%xmm3, %xmm2
	movdqa	%xmm4, %xmm0
	movdqa	%xmm2, %xmm1
.L9:
	movdqa	%xmm1, %xmm2
	pcmpgtd	%xmm0, %xmm2
	pand	%xmm2, %xmm0
	pandn	%xmm1, %xmm2
	por	%xmm0, %xmm2
	pshufd	$238, %xmm2, %xmm0
	movdqa	%xmm0, %xmm1
	pcmpgtd	%xmm2, %xmm1
	pand	%xmm1, %xmm2
	pandn	%xmm0, %xmm1
	por	%xmm2, %xmm1
	pshufd	$85, %xmm1, %xmm0
	movdqa	%xmm0, %xmm2
	pcmpgtd	%xmm1, %xmm2
	pand	%xmm2, %xmm1
	pandn	%xmm0, %xmm2
	por	%xmm1, %xmm2
	movd	%xmm2, %ebp
	cmpq	%r11, %r10
	je	 .L5
	addq	%r11, %r8
	nopl	(%rax)
.L6:
	movl	(%rsi,%r8,4), %eax
	subl	(%rdx,%r8,4), %eax
	cmpl	%ebp, %eax
	cmovll	%eax, %ebp
	addq	$1, %r8
	cmpq	%r8, %r9
	jne	 .L6
.L5:
	cmpl	$7, %ecx
	jbe	 .L10
	movl	%ecx, %r8d
	andl	$-8, %r8d
	jle	 .L11
	movl	%r8d, %ebx
	xorl	%edx, %edx
	nopl	(%rax)
.L12:
	movl	(%rsi,%rdx,4), %eax
	subl	%ebp, %eax
	movl	%eax, (%rdi,%rdx,4)
	movl	4(%rsi,%rdx,4), %eax
	subl	%ebp, %eax
	movl	%eax, 4(%rdi,%rdx,4)
	movl	8(%rsi,%rdx,4), %eax
	subl	%ebp, %eax
	movl	%eax, 8(%rdi,%rdx,4)
	movl	12(%rsi,%rdx,4), %eax
	subl	%ebp, %eax
	movl	%eax, 12(%rdi,%rdx,4)
	movl	16(%rsi,%rdx,4), %eax
	subl	%ebp, %eax
	movl	%eax, 16(%rdi,%rdx,4)
	movl	20(%rsi,%rdx,4), %eax
	subl	%ebp, %eax
	movl	%eax, 20(%rdi,%rdx,4)
	movl	24(%rsi,%rdx,4), %eax
	subl	%ebp, %eax
	movl	%eax, 24(%rdi,%rdx,4)
	movl	28(%rsi,%rdx,4), %eax
	subl	%ebp, %eax
	movl	%eax, 28(%rdi,%rdx,4)
	addq	$8, %rdx
	cmpq	%rbx, %rdx
	jb	 .L12
.L11:
	cmpl	%ecx, %r8d
	jge	 .L0
	movslq	%r8d, %rdx
	movslq	%ecx, %r8
	movq	%r8, %r10
	subq	%rdx, %r10
	cmpq	$8, %r10
	jb	 .L13
	leaq	(%rdi,%rdx,4), %rax
	leaq	(%rsi,%r8,4), %rbx
	cmpq	%rbx, %rax
	jae	 .L14
	leaq	(%rdi,%r8,4), %rax
	leaq	(%rsi,%rdx,4), %rbx
	cmpq	%rax, %rbx
	jb	 .L13
.L14:
	movq	%r10, %r9
	andq	$-8, %r9
	movd	%ebp, %xmm0
	pshufd	$0, %xmm0, %xmm0
	leaq	-8(%r9), %rax
	movq	%rax, %r11
	shrq	$3, %r11
	addq	$1, %r11
	testq	%rax, %rax
	je	 .L15
	movq	%r11, %r14
	andq	$-2, %r14
	leaq	(%rdi,%rdx,4), %r15
	addq	$48, %r15
	leaq	(%rsi,%rdx,4), %r12
	addq	$48, %r12
	xorl	%ebx, %ebx
nopw	%cs:(%rax,%rax)
	nop
.L16:
	movdqu	-48(%r12,%rbx,4), %xmm1
	movdqu	-32(%r12,%rbx,4), %xmm2
	psubd	%xmm0, %xmm1
	psubd	%xmm0, %xmm2
	movdqu	%xmm1, -48(%r15,%rbx,4)
	movdqu	%xmm2, -32(%r15,%rbx,4)
	movdqu	-16(%r12,%rbx,4), %xmm1
	movdqu	(%r12,%rbx,4), %xmm2
	psubd	%xmm0, %xmm1
	psubd	%xmm0, %xmm2
	movdqu	%xmm1, -16(%r15,%rbx,4)
	movdqu	%xmm2, (%r15,%rbx,4)
	addq	$16, %rbx
	addq	$-2, %r14
	jne	 .L16
	jmp	 .L17
.L10:
	movl	(%rsi), %eax
	subl	%ebp, %eax
	movl	$1, %edx
	movl	%eax, (%rdi)
	cmpl	$2, %ecx
	cmovgel	%ecx, %edx
	jl	 .L0
	movl	4(%rsi), %eax
	subl	%ebp, %eax
	movl	%eax, 4(%rdi)
	cmpl	$2, %edx
	je	 .L0
	movl	8(%rsi), %eax
	subl	%ebp, %eax
	movl	%eax, 8(%rdi)
	cmpl	$3, %edx
	je	 .L0
	movl	12(%rsi), %eax
	subl	%ebp, %eax
	movl	%eax, 12(%rdi)
	cmpl	$4, %edx
	je	 .L0
	movl	16(%rsi), %eax
	subl	%ebp, %eax
	movl	%eax, 16(%rdi)
	cmpl	$5, %edx
	je	 .L0
	movl	20(%rsi), %eax
	subl	%ebp, %eax
	movl	%eax, 20(%rdi)
	cmpl	$6, %edx
	je	 .L0
	movl	24(%rsi), %eax
	subl	%ebp, %eax
	movl	%eax, 24(%rdi)
	jmp	 .L0
.L7:
	xorl	%eax, %eax
	movdqa	%xmm0, %xmm1
	testb	$1, %r14b
	jne	 .L18
	jmp	 .L9
.L15:
	xorl	%ebx, %ebx
.L17:
	testb	$1, %r11b
	je	 .L19
	addq	%rdx, %rbx
	movdqu	(%rsi,%rbx,4), %xmm1
	movdqu	16(%rsi,%rbx,4), %xmm2
	psubd	%xmm0, %xmm1
	psubd	%xmm0, %xmm2
	movdqu	%xmm1, (%rdi,%rbx,4)
	movdqu	%xmm2, 16(%rdi,%rbx,4)
.L19:
	cmpq	%r9, %r10
	je	 .L0
	addq	%r9, %rdx
.L13:
	subl	%edx, %ecx
	movq	%rdx, %rbx
	notq	%rbx
	addq	%r8, %rbx
	andq	$3, %rcx
	je	 .L20
nopw	%cs:(%rax,%rax)
	nop
.L21:
	movl	(%rsi,%rdx,4), %eax
	subl	%ebp, %eax
	movl	%eax, (%rdi,%rdx,4)
	addq	$1, %rdx
	addq	$-1, %rcx
	jne	 .L21
.L20:
	cmpq	$3, %rbx
	jb	 .L0
	nopl	(%rax,%rax)
.L22:
	movl	(%rsi,%rdx,4), %eax
	subl	%ebp, %eax
	movl	%eax, (%rdi,%rdx,4)
	movl	4(%rsi,%rdx,4), %eax
	subl	%ebp, %eax
	movl	%eax, 4(%rdi,%rdx,4)
	movl	8(%rsi,%rdx,4), %eax
	subl	%ebp, %eax
	movl	%eax, 8(%rdi,%rdx,4)
	movl	12(%rsi,%rdx,4), %eax
	subl	%ebp, %eax
	movl	%eax, 12(%rdi,%rdx,4)
	addq	$4, %rdx
	cmpq	%rdx, %r8
	jne	 .L22
.L0:
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
	popq	%rbp
	retq