min_so_far_subtracted:
	.cfi_startproc
	pushq	%rbp
	movq	%rsp, %rbp
	pushq	%rbx
	pushq	%rax
	movl	%ecx, %r8d
	movq	%rsp, %r11
	leaq	15(,%r8,4), %r10
	andq	$-16, %r10
	subq	%r10, %r11
	movq	%r11, %rsp
	testl	%ecx, %ecx
	jle	 .L0
	cmpl	$8, %ecx
	jae	 .L1
	xorl	%eax, %eax
	jmp	 .L2
.L1:
	movl	%r8d, %eax
	andl	$-8, %eax
	leaq	-8(%rax), %rbx
	movq	%rbx, %rdi
	shrq	$3, %rdi
	addq	$1, %rdi
	movl	%edi, %r9d
	andl	$7, %r9d
	cmpq	$56, %rbx
	jae	 .L3
	xorl	%ebx, %ebx
	jmp	 .L4
.L3:
	movabsq	$4611686018427387902, %rbx
	addq	$-6, %rbx
	andq	%rbx, %rdi
	xorl	%ebx, %ebx
	movdqa	, %xmm0 <min_so_far_subtracted+0x76>
nopw	%cs:(%rax,%rax)
.L5:
	movdqa	%xmm0, (%r11,%rbx,4)
	movdqa	%xmm0, 16(%r11,%rbx,4)
	movdqa	%xmm0, 32(%r11,%rbx,4)
	movdqa	%xmm0, 48(%r11,%rbx,4)
	movdqa	%xmm0, 64(%r11,%rbx,4)
	movdqa	%xmm0, 80(%r11,%rbx,4)
	movdqa	%xmm0, 96(%r11,%rbx,4)
	movdqa	%xmm0, 112(%r11,%rbx,4)
	movdqa	%xmm0, 128(%r11,%rbx,4)
	movdqa	%xmm0, 144(%r11,%rbx,4)
	movdqa	%xmm0, 160(%r11,%rbx,4)
	movdqa	%xmm0, 176(%r11,%rbx,4)
	movdqa	%xmm0, 192(%r11,%rbx,4)
	movdqa	%xmm0, 208(%r11,%rbx,4)
	movdqa	%xmm0, 224(%r11,%rbx,4)
	movdqa	%xmm0, 240(%r11,%rbx,4)
	addq	$64, %rbx
	addq	$-8, %rdi
	jne	 .L5
.L4:
	testq	%r9, %r9
	je	 .L6
	leaq	(%r11,%rbx,4), %rdi
	addq	$16, %rdi
	shlq	$5, %r9
	xorl	%ebx, %ebx
	movdqa	, %xmm0 .L7
.L7:
	movdqa	%xmm0, -16(%rdi,%rbx)
	movdqa	%xmm0, (%rdi,%rbx)
	addq	$32, %rbx
	cmpq	%rbx, %r9
	jne	 .L7
.L6:
	cmpq	%r8, %rax
	je	 .L8
	nopl	(%rax)
.L2:
	movl	$1, (%r11,%rax,4)
	addq	$1, %rax
	cmpq	%rax, %r8
	jne	 .L2
.L8:
	movq	%rsp, %r9
	subq	%r10, %r9
	movq	%r9, %rsp
	testl	%ecx, %ecx
	jle	 .L0
	cmpl	$8, %ecx
	jae	 .L9
	xorl	%eax, %eax
	jmp	 .L10
.L9:
	movl	%r8d, %eax
	andl	$-8, %eax
	leaq	-8(%rax), %rdi
	movq	%rdi, %r10
	shrq	$3, %r10
	addq	$1, %r10
	testq	%rdi, %rdi
	je	 .L11
	movq	%r10, %rbx
	andq	$-2, %rbx
	xorl	%edi, %edi
nopw	%cs:(%rax,%rax)
	nop
.L12:
	movdqa	(%r11,%rdi,4), %xmm0
	movdqa	16(%r11,%rdi,4), %xmm1
	movdqu	(%rsi,%rdi,4), %xmm2
	movdqu	16(%rsi,%rdi,4), %xmm3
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
	movdqa	%xmm4, (%r9,%rdi,4)
	movdqa	%xmm0, 16(%r9,%rdi,4)
	movdqa	32(%r11,%rdi,4), %xmm0
	movdqa	48(%r11,%rdi,4), %xmm1
	movdqu	32(%rsi,%rdi,4), %xmm2
	movdqu	48(%rsi,%rdi,4), %xmm3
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
	movdqa	%xmm4, 32(%r9,%rdi,4)
	movdqa	%xmm0, 48(%r9,%rdi,4)
	addq	$16, %rdi
	addq	$-2, %rbx
	jne	 .L12
	testb	$1, %r10b
	je	 .L13
.L20:
	movdqa	(%r11,%rdi,4), %xmm0
	movdqa	16(%r11,%rdi,4), %xmm1
	movdqu	(%rsi,%rdi,4), %xmm2
	movdqu	16(%rsi,%rdi,4), %xmm3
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
	movdqa	%xmm4, (%r9,%rdi,4)
	movdqa	%xmm0, 16(%r9,%rdi,4)
.L13:
	cmpq	%r8, %rax
	je	 .L14
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L10:
	movl	(%r11,%rax,4), %edi
	movl	(%rsi,%rax,4), %ebx
	cmpl	%ebx, %edi
	cmovgl	%edi, %ebx
	movl	%ebx, (%r9,%rax,4)
	addq	$1, %rax
	cmpq	%rax, %r8
	jne	 .L10
.L14:
	testl	%ecx, %ecx
	jle	 .L0
	cmpl	$8, %ecx
	jae	 .L15
	xorl	%eax, %eax
	jmp	 .L16
.L15:
	movl	%r8d, %eax
	andl	$-8, %eax
	leaq	-8(%rax), %rcx
	movq	%rcx, %rsi
	shrq	$3, %rsi
	addq	$1, %rsi
	testq	%rcx, %rcx
	je	 .L17
	movq	%rsi, %rdi
	andq	$-2, %rdi
	xorl	%ecx, %ecx
nopw	%cs:(%rax,%rax)
	nop
.L18:
	movdqa	(%r11,%rcx,4), %xmm0
	movdqa	16(%r11,%rcx,4), %xmm1
	psubd	(%r9,%rcx,4), %xmm0
	psubd	16(%r9,%rcx,4), %xmm1
	movdqu	%xmm0, (%rdx,%rcx,4)
	movdqu	%xmm1, 16(%rdx,%rcx,4)
	movdqa	32(%r11,%rcx,4), %xmm0
	movdqa	48(%r11,%rcx,4), %xmm1
	psubd	32(%r9,%rcx,4), %xmm0
	psubd	48(%r9,%rcx,4), %xmm1
	movdqu	%xmm0, 32(%rdx,%rcx,4)
	movdqu	%xmm1, 48(%rdx,%rcx,4)
	addq	$16, %rcx
	addq	$-2, %rdi
	jne	 .L18
	testb	$1, %sil
	je	 .L19
.L21:
	movdqa	(%r11,%rcx,4), %xmm0
	movdqa	16(%r11,%rcx,4), %xmm1
	psubd	(%r9,%rcx,4), %xmm0
	psubd	16(%r9,%rcx,4), %xmm1
	movdqu	%xmm0, (%rdx,%rcx,4)
	movdqu	%xmm1, 16(%rdx,%rcx,4)
.L19:
	cmpq	%r8, %rax
	je	 .L0
	nopw	(%rax,%rax)
.L16:
	movl	(%r11,%rax,4), %ecx
	subl	(%r9,%rax,4), %ecx
	movl	%ecx, (%rdx,%rax,4)
	addq	$1, %rax
	cmpq	%rax, %r8
	jne	 .L16
.L0:
	leaq	-8(%rbp), %rsp
	popq	%rbx
	popq	%rbp
	retq
.L11:
	xorl	%edi, %edi
	testb	$1, %r10b
	jne	 .L20
	jmp	 .L13
.L17:
	xorl	%ecx, %ecx
	testb	$1, %sil
	jne	 .L21
	jmp	 .L19