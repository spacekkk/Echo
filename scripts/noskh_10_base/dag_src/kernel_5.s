function:
	.cfi_startproc
	pushq	%r15
	pushq	%r14
	pushq	%r12
	pushq	%rbx
	testl	%edx, %edx
	jle	 .L0
	movl	%edx, %r9d
	andl	$-8, %r9d
	movl	%edx, %r15d
	cmpl	$8, %edx
	jae	 .L1
	xorl	%eax, %eax
	jmp	 .L2
.L0:
	movl	$1, %eax
	jmp	 .L3
.L1:
	movl	%r15d, %eax
	andl	$-8, %eax
	leaq	-8(%rax), %rbx
	movq	%rbx, %rcx
	shrq	$3, %rcx
	addq	$1, %rcx
	movl	%ecx, %r8d
	andl	$7, %r8d
	cmpq	$56, %rbx
	jae	 .L4
	xorl	%ebx, %ebx
	jmp	 .L5
.L4:
	andq	$-8, %rcx
	xorl	%ebx, %ebx
	movdqa	, %xmm0 <function+0x62>
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L6:
	movdqu	%xmm0, (%rsi,%rbx,4)
	movdqu	%xmm0, 16(%rsi,%rbx,4)
	movdqu	%xmm0, 32(%rsi,%rbx,4)
	movdqu	%xmm0, 48(%rsi,%rbx,4)
	movdqu	%xmm0, 64(%rsi,%rbx,4)
	movdqu	%xmm0, 80(%rsi,%rbx,4)
	movdqu	%xmm0, 96(%rsi,%rbx,4)
	movdqu	%xmm0, 112(%rsi,%rbx,4)
	movdqu	%xmm0, 128(%rsi,%rbx,4)
	movdqu	%xmm0, 144(%rsi,%rbx,4)
	movdqu	%xmm0, 160(%rsi,%rbx,4)
	movdqu	%xmm0, 176(%rsi,%rbx,4)
	movdqu	%xmm0, 192(%rsi,%rbx,4)
	movdqu	%xmm0, 208(%rsi,%rbx,4)
	movdqu	%xmm0, 224(%rsi,%rbx,4)
	movdqu	%xmm0, 240(%rsi,%rbx,4)
	addq	$64, %rbx
	addq	$-8, %rcx
	jne	 .L6
.L5:
	testq	%r8, %r8
	je	 .L7
	leaq	(%rsi,%rbx,4), %rcx
	addq	$16, %rcx
	shlq	$5, %r8
	xorl	%ebx, %ebx
	movdqa	, %xmm0 .L8
.L8:
	movdqu	%xmm0, -16(%rcx,%rbx)
	movdqu	%xmm0, (%rcx,%rbx)
	addq	$32, %rbx
	cmpq	%rbx, %r8
	jne	 .L8
.L7:
	cmpq	%r15, %rax
	je	 .L9
	nopl	(%rax)
.L2:
	movl	$1, (%rsi,%rax,4)
	addq	$1, %rax
	cmpq	%rax, %r15
	jne	 .L2
.L9:
	movl	$1, %r8d
	testl	%r9d, %r9d
	jle	 .L10
	movl	%r9d, %eax
	xorl	%ecx, %ecx
	pxor	%xmm0, %xmm0
nopw	%cs:(%rax,%rax)
	nop
.L12:
	movdqu	(%rdi,%rcx,4), %xmm1
	movdqu	16(%rdi,%rcx,4), %xmm2
	pcmpeqd	%xmm0, %xmm2
	pcmpeqd	%xmm0, %xmm1
	packssdw	%xmm2, %xmm1
	pmovmskb	%xmm1, %ebx
	testl	%ebx, %ebx
	je	 .L11
	addq	$8, %rcx
	cmpq	%rax, %rcx
	jb	 .L12
.L10:
	cmpl	%edx, %r9d
	jne	 .L13
	jmp	 .L14
.L11:
	xorl	%r8d, %r8d
	cmpl	%edx, %r9d
	je	 .L14
.L13:
	xorl	%eax, %eax
	cmpl	%edx, %r9d
	jge	 .L15
	movslq	%r9d, %rax
	movslq	%edx, %r9
	movq	%r9, %r10
	subq	%rax, %r10
	xorl	%ecx, %ecx
	cmpq	$8, %r10
	jb	 .L16
	movq	%r10, %r11
	andq	$-8, %r11
	leaq	-8(%r11), %rcx
	movq	%rcx, %r14
	shrq	$3, %r14
	addq	$1, %r14
	testq	%rcx, %rcx
	je	 .L17
	movabsq	$4611686018427387896, %rcx
	orq	$6, %rcx
	andq	%r14, %rcx
	leaq	(%rdi,%rax,4), %r12
	addq	$48, %r12
	pxor	%xmm2, %xmm2
	xorl	%ebx, %ebx
	pxor	%xmm4, %xmm4
	pxor	%xmm3, %xmm3
	nopw	(%rax,%rax)
.L18:
	movdqu	-48(%r12,%rbx,4), %xmm5
	movdqu	-32(%r12,%rbx,4), %xmm6
	movdqu	-16(%r12,%rbx,4), %xmm0
	movdqu	(%r12,%rbx,4), %xmm1
	pcmpeqd	%xmm2, %xmm5
	psrld	$31, %xmm5
	por	%xmm4, %xmm5
	pcmpeqd	%xmm2, %xmm6
	psrld	$31, %xmm6
	por	%xmm3, %xmm6
	pcmpeqd	%xmm2, %xmm0
	psrld	$31, %xmm0
	por	%xmm5, %xmm0
	pcmpeqd	%xmm2, %xmm1
	psrld	$31, %xmm1
	por	%xmm6, %xmm1
	addq	$16, %rbx
	movdqa	%xmm0, %xmm4
	movdqa	%xmm1, %xmm3
	addq	$-2, %rcx
	jne	 .L18
	testb	$1, %r14b
	je	 .L19
.L23:
	addq	%rax, %rbx
	movdqu	(%rdi,%rbx,4), %xmm2
	movdqu	16(%rdi,%rbx,4), %xmm3
	pxor	%xmm4, %xmm4
	pcmpeqd	%xmm4, %xmm2
	psrld	$31, %xmm2
	por	%xmm2, %xmm0
	pcmpeqd	%xmm4, %xmm3
	psrld	$31, %xmm3
	por	%xmm3, %xmm1
.L19:
	por	%xmm1, %xmm0
	pshufd	$238, %xmm0, %xmm1
	por	%xmm0, %xmm1
	pshufd	$85, %xmm1, %xmm0
	por	%xmm1, %xmm0
	movd	%xmm0, %ecx
	cmpq	%r11, %r10
	je	 .L20
	addq	%r11, %rax
nopw	%cs:(%rax,%rax)
	nop
.L16:
	xorl	%ebx, %ebx
	cmpl	$0, (%rdi,%rax,4)
	sete	%bl
	orl	%ebx, %ecx
	addq	$1, %rax
	cmpq	%rax, %r9
	jne	 .L16
.L20:
	testl	%ecx, %ecx
	cmovel	%ecx, %r8d
.L14:
	movl	%r8d, %eax
.L15:
	testl	%edx, %edx
	jle	 .L3
	xorl	%ecx, %ecx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L22:
	cmpl	$0, (%rsi,%rcx,4)
	je	 .L21
	addq	$1, %rcx
	cmpq	%rcx, %r15
	jne	 .L22
	jmp	 .L3
.L21:
	xorl	%eax, %eax
.L3:
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
	retq
.L17:
	pxor	%xmm0, %xmm0
	xorl	%ebx, %ebx
	pxor	%xmm1, %xmm1
	testb	$1, %r14b
	jne	 .L23
	jmp	 .L19