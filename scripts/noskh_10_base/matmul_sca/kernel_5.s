matmul_sca:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	testl	%r8d, %r8d
	jle	 .L0
	testl	%r9d, %r9d
	jle	 .L0
	movq	%rsi, %r11
	movq	%rdi, %r14
	leal	7(%r9), %edx
	movl	%r9d, %eax
	andl	$-4, %eax
	andl	$-8, %edx
	je	 .L1
	movl	%r9d, %r10d
	movl	%edx, %r13d
	movl	%r8d, %ebp
	cmpl	%r9d, %eax
	jae	 .L2
	movl	%eax, %eax
	movq	%r10, %rdx
	subq	%rax, %rdx
	leaq	-8(%rdx), %rsi
	movq	%rsi, -24(%rsp)
	shrq	$3, %rsi
	addq	$1, %rsi
	movq	%rdx, -112(%rsp)
	andq	$-8, %rdx
	movq	%rdx, -40(%rsp)
	addq	%rax, %rdx
	movq	%rdx, -48(%rsp)
	movd	%ecx, %xmm0
	pshufd	$0, %xmm0, %xmm0
	movq	%rsi, %rdx
	movq	%rsi, -32(%rsp)
	andq	$-2, %rsi
	movq	%rsi, -56(%rsp)
	leaq	28(%r11), %rbx
	leaq	(,%r10,4), %rdx
	movq	%rdx, -16(%rsp)
	leaq	28(%r14), %r12
	leaq	(%r14,%rax,4), %r15
	addq	$48, %r15
	movq	%rax, -120(%rsp)
	leaq	(%r11,%rax,4), %r9
	addq	$48, %r9
	xorl	%edx, %edx
	pshufd	$245, %xmm0, %xmm1
	movq	%r11, %rsi
	movq	%r14, %rdi
	movq	%rbp, -8(%rsp)
	jmp	 .L3
	nop
.L27:
	movq	-64(%rsp), %rdx
	addq	$1, %rdx
	movq	-16(%rsp), %rax
	addq	%rax, %rbx
	addq	%rax, %r12
	addq	%rax, %r15
	addq	%rax, %r9
	addq	%rax, %rdi
	addq	%rax, %rsi
	movq	-8(%rsp), %rbp
	cmpq	%rbp, %rdx
	je	 .L0
.L3:
	movq	%rdx, -64(%rsp)
	movq	%rdx, %rax
	imulq	%r10, %rax
	movq	-120(%rsp), %rdx
	leaq	(%rax,%rdx), %r8
	leaq	(%r14,%r8,4), %rdx
	movq	%rdx, -72(%rsp)
	leaq	(%rax,%r10), %rbp
	leaq	(%r14,%rbp,4), %rdx
	movq	%rdx, -88(%rsp)
	leaq	(%r11,%r8,4), %rdx
	movq	%rdx, -96(%rsp)
	leaq	(%r11,%rbp,4), %rdx
	movq	%rdx, -80(%rsp)
	leaq	(%r11,%rax,4), %rdx
	movq	%rdx, -104(%rsp)
	leaq	(%r14,%rax,4), %rbp
	xorl	%edx, %edx
	jmp	 .L4
	nopl	(%rax)
.L13:
	addq	$1, %r8
	movq	%r8, %rdx
	cmpq	%r13, %r8
	jae	 .L5
.L4:
	cmpq	%r10, %rdx
	jb	 .L6
	leaq	1(%rdx), %r8
	cmpq	%r10, %r8
	jb	 .L7
.L15:
	addq	$1, %r8
	cmpq	%r10, %r8
	jb	 .L8
.L16:
	addq	$1, %r8
	cmpq	%r10, %r8
	jb	 .L9
.L17:
	addq	$1, %r8
	cmpq	%r10, %r8
	jb	 .L10
.L18:
	addq	$1, %r8
	cmpq	%r10, %r8
	jb	 .L11
.L19:
	addq	$1, %r8
	cmpq	%r10, %r8
	jb	 .L12
.L20:
	addq	$1, %r8
	cmpq	%r10, %r8
	jae	 .L13
	jmp	 .L14
nopw	%cs:(%rax,%rax)
	nop
.L6:
	movl	-28(%rbx,%rdx,4), %eax
	imull	%ecx, %eax
	movl	%eax, -28(%r12,%rdx,4)
	leaq	1(%rdx), %r8
	cmpq	%r10, %r8
	jae	 .L15
.L7:
	movl	-24(%rbx,%rdx,4), %eax
	imull	%ecx, %eax
	movl	%eax, -24(%r12,%rdx,4)
	addq	$1, %r8
	cmpq	%r10, %r8
	jae	 .L16
.L8:
	movl	-20(%rbx,%rdx,4), %eax
	imull	%ecx, %eax
	movl	%eax, -20(%r12,%rdx,4)
	addq	$1, %r8
	cmpq	%r10, %r8
	jae	 .L17
.L9:
	movl	-16(%rbx,%rdx,4), %eax
	imull	%ecx, %eax
	movl	%eax, -16(%r12,%rdx,4)
	addq	$1, %r8
	cmpq	%r10, %r8
	jae	 .L18
.L10:
	movl	-12(%rbx,%rdx,4), %eax
	imull	%ecx, %eax
	movl	%eax, -12(%r12,%rdx,4)
	addq	$1, %r8
	cmpq	%r10, %r8
	jae	 .L19
.L11:
	movl	-8(%rbx,%rdx,4), %eax
	imull	%ecx, %eax
	movl	%eax, -8(%r12,%rdx,4)
	addq	$1, %r8
	cmpq	%r10, %r8
	jae	 .L20
.L12:
	movl	-4(%rbx,%rdx,4), %eax
	imull	%ecx, %eax
	movl	%eax, -4(%r12,%rdx,4)
	addq	$1, %r8
	cmpq	%r10, %r8
	jae	 .L13
.L14:
	movl	(%rbx,%rdx,4), %eax
	imull	%ecx, %eax
	movl	%eax, (%r12,%rdx,4)
	jmp	 .L13
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L5:
	movq	-120(%rsp), %rdx
	cmpq	$8, -112(%rsp)
	jb	 .L21
	movq	-80(%rsp), %rax
	cmpq	%rax, -72(%rsp)
	jae	 .L22
	movq	-120(%rsp), %rdx
	movq	-96(%rsp), %rax
	cmpq	-88(%rsp), %rax
	jb	 .L21
.L22:
	movq	%rbp, %rax
	cmpq	$8, -24(%rsp)
	jae	 .L23
	xorl	%edx, %edx
	jmp	 .L24
.L23:
	movq	-56(%rsp), %rbp
	xorl	%edx, %edx
	nopl	(%rax,%rax)
.L25:
	movdqu	-48(%r9,%rdx,4), %xmm2
	movdqu	-32(%r9,%rdx,4), %xmm3
	pshufd	$245, %xmm2, %xmm4
	pmuludq	%xmm0, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pmuludq	%xmm1, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm2
	pshufd	$245, %xmm3, %xmm4
	pmuludq	%xmm0, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pmuludq	%xmm1, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm3
	movdqu	%xmm2, -48(%r15,%rdx,4)
	movdqu	%xmm3, -32(%r15,%rdx,4)
	movdqu	-16(%r9,%rdx,4), %xmm2
	movdqu	(%r9,%rdx,4), %xmm3
	pshufd	$245, %xmm2, %xmm4
	pmuludq	%xmm0, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pmuludq	%xmm1, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm2
	pshufd	$245, %xmm3, %xmm4
	pmuludq	%xmm0, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pmuludq	%xmm1, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm3
	movdqu	%xmm2, -16(%r15,%rdx,4)
	movdqu	%xmm3, (%r15,%rdx,4)
	addq	$16, %rdx
	addq	$-2, %rbp
	jne	 .L25
.L24:
	testb	$1, -32(%rsp)
	je	 .L26
	addq	-120(%rsp), %rdx
	movq	-104(%rsp), %rbp
	movdqu	(%rbp,%rdx,4), %xmm2
	movdqu	16(%rbp,%rdx,4), %xmm3
	pshufd	$245, %xmm2, %xmm4
	pmuludq	%xmm0, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pmuludq	%xmm1, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm2
	pshufd	$245, %xmm3, %xmm4
	pmuludq	%xmm0, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pmuludq	%xmm1, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm3
	movdqu	%xmm2, (%rax,%rdx,4)
	movdqu	%xmm3, 16(%rax,%rdx,4)
.L26:
	movq	-48(%rsp), %rdx
	movq	-40(%rsp), %rax
	cmpq	%rax, -112(%rsp)
	je	 .L27
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L21:
	movl	%r10d, %eax
	subl	%edx, %eax
	movq	%rdx, %r8
	notq	%r8
	addq	%r10, %r8
	andq	$3, %rax
	je	 .L28
nopw	%cs:(%rax,%rax)
	nop
.L29:
	movl	(%rsi,%rdx,4), %ebp
	imull	%ecx, %ebp
	movl	%ebp, (%rdi,%rdx,4)
	addq	$1, %rdx
	addq	$-1, %rax
	jne	 .L29
.L28:
	cmpq	$3, %r8
	jb	 .L27
	nopl	(%rax)
.L30:
	movl	(%rsi,%rdx,4), %eax
	imull	%ecx, %eax
	movl	%eax, (%rdi,%rdx,4)
	movl	4(%rsi,%rdx,4), %eax
	imull	%ecx, %eax
	movl	%eax, 4(%rdi,%rdx,4)
	movl	8(%rsi,%rdx,4), %eax
	imull	%ecx, %eax
	movl	%eax, 8(%rdi,%rdx,4)
	movl	12(%rsi,%rdx,4), %eax
	imull	%ecx, %eax
	movl	%eax, 12(%rdi,%rdx,4)
	addq	$4, %rdx
	cmpq	%rdx, %r10
	jne	 .L30
	jmp	 .L27
.L1:
	cmpl	%r9d, %eax
	jae	 .L0
	movl	%eax, %r15d
	movl	%r9d, %r12d
	movl	%r8d, %eax
	movq	%rax, -64(%rsp)
	movq	%r12, %rax
	subq	%r15, %rax
	leaq	-8(%rax), %rdx
	movq	%rdx, -80(%rsp)
	shrq	$3, %rdx
	addq	$1, %rdx
	movq	%rax, -120(%rsp)
	andq	$-8, %rax
	movq	%rax, -96(%rsp)
	addq	%r15, %rax
	movq	%rax, -112(%rsp)
	movd	%ecx, %xmm0
	pshufd	$0, %xmm0, %xmm0
	movq	%rdx, %rax
	movq	%rdx, -88(%rsp)
	andq	$-2, %rdx
	movq	%rdx, -104(%rsp)
	leaq	(%r14,%r15,4), %rbx
	addq	$48, %rbx
	leaq	(,%r12,4), %rax
	movq	%rax, -72(%rsp)
	leaq	(%r11,%r15,4), %rsi
	addq	$48, %rsi
	xorl	%r8d, %r8d
	pshufd	$245, %xmm0, %xmm1
	movq	%r11, %r13
	movq	%r14, %r10
	jmp	 .L31
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L38:
	addq	$1, %r8
	movq	-72(%rsp), %rax
	addq	%rax, %rbx
	addq	%rax, %rsi
	addq	%rax, %r10
	addq	%rax, %r13
	cmpq	-64(%rsp), %r8
	je	 .L0
.L31:
	movq	%r15, %rax
	cmpq	$8, -120(%rsp)
	jb	 .L32
	movq	%r8, %r9
	imulq	%r12, %r9
	leaq	(%r9,%r15), %rax
	leaq	(%r9,%r12), %rdx
	leaq	(%r11,%rdx,4), %rdi
	leaq	(%r14,%rax,4), %rbp
	cmpq	%rdi, %rbp
	jae	 .L33
	leaq	(%r11,%rax,4), %rdi
	leaq	(%r14,%rdx,4), %rdx
	movq	%r15, %rax
	cmpq	%rdx, %rdi
	jb	 .L32
.L33:
	movq	%r15, %rdi
	cmpq	$8, -80(%rsp)
	jae	 .L34
	xorl	%r15d, %r15d
	jmp	 .L35
.L34:
	movq	-104(%rsp), %rax
	xorl	%r15d, %r15d
	nopw	(%rax,%rax)
.L36:
	movdqu	-48(%rsi,%r15,4), %xmm2
	movdqu	-32(%rsi,%r15,4), %xmm3
	pshufd	$245, %xmm2, %xmm4
	pmuludq	%xmm0, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pmuludq	%xmm1, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm2
	pshufd	$245, %xmm3, %xmm4
	pmuludq	%xmm0, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pmuludq	%xmm1, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm3
	movdqu	%xmm2, -48(%rbx,%r15,4)
	movdqu	%xmm3, -32(%rbx,%r15,4)
	movdqu	-16(%rsi,%r15,4), %xmm2
	movdqu	(%rsi,%r15,4), %xmm3
	pshufd	$245, %xmm2, %xmm4
	pmuludq	%xmm0, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pmuludq	%xmm1, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm2
	pshufd	$245, %xmm3, %xmm4
	pmuludq	%xmm0, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pmuludq	%xmm1, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm3
	movdqu	%xmm2, -16(%rbx,%r15,4)
	movdqu	%xmm3, (%rbx,%r15,4)
	addq	$16, %r15
	addq	$-2, %rax
	jne	 .L36
.L35:
	testb	$1, -88(%rsp)
	je	 .L37
	leaq	(%r11,%r9,4), %rax
	leaq	(%r14,%r9,4), %rdx
	addq	%rdi, %r15
	movdqu	(%rax,%r15,4), %xmm2
	movdqu	16(%rax,%r15,4), %xmm3
	pshufd	$245, %xmm2, %xmm4
	pmuludq	%xmm0, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pmuludq	%xmm1, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm2
	pshufd	$245, %xmm3, %xmm4
	pmuludq	%xmm0, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pmuludq	%xmm1, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm3
	movdqu	%xmm2, (%rdx,%r15,4)
	movdqu	%xmm3, 16(%rdx,%r15,4)
.L37:
	movq	-112(%rsp), %rax
	movq	-96(%rsp), %rdx
	cmpq	%rdx, -120(%rsp)
	movq	%rdi, %r15
	je	 .L38
	nopw	(%rax,%rax)
.L32:
	movl	%r12d, %edx
	subl	%eax, %edx
	movq	%rax, %rdi
	notq	%rdi
	addq	%r12, %rdi
	andq	$3, %rdx
	je	 .L39
nopw	%cs:(%rax,%rax)
	nop
.L40:
	movl	(%r13,%rax,4), %ebp
	imull	%ecx, %ebp
	movl	%ebp, (%r10,%rax,4)
	addq	$1, %rax
	addq	$-1, %rdx
	jne	 .L40
.L39:
	cmpq	$3, %rdi
	jb	 .L38
.L41:
	movl	(%r13,%rax,4), %edx
	imull	%ecx, %edx
	movl	%edx, (%r10,%rax,4)
	movl	4(%r13,%rax,4), %edx
	imull	%ecx, %edx
	movl	%edx, 4(%r10,%rax,4)
	movl	8(%r13,%rax,4), %edx
	imull	%ecx, %edx
	movl	%edx, 8(%r10,%rax,4)
	movl	12(%r13,%rax,4), %edx
	imull	%ecx, %edx
	movl	%edx, 12(%r10,%rax,4)
	addq	$4, %rax
	cmpq	%rax, %r12
	jne	 .L41
	jmp	 .L38
.L2:
	addq	$28, %r11
	leaq	(,%r10,4), %rsi
	addq	$28, %r14
	xorl	%edi, %edi
	jmp	 .L42
nopw	%cs:(%rax,%rax)
	nop
.L44:
	addq	$1, %rdi
	addq	%rsi, %r11
	addq	%rsi, %r14
	cmpq	%rbp, %rdi
	je	 .L0
.L42:
	xorl	%ebx, %ebx
	jmp	 .L43
	nopw	(%rax,%rax)
.L52:
	addq	$1, %rdx
	movq	%rdx, %rbx
	cmpq	%r13, %rdx
	jae	 .L44
.L43:
	cmpq	%r10, %rbx
	jae	 .L45
	movl	-28(%r11,%rbx,4), %eax
	imull	%ecx, %eax
	movl	%eax, -28(%r14,%rbx,4)
.L45:
	leaq	1(%rbx), %rdx
	cmpq	%r10, %rdx
	jb	 .L46
	addq	$1, %rdx
	cmpq	%r10, %rdx
	jb	 .L47
.L54:
	addq	$1, %rdx
	cmpq	%r10, %rdx
	jb	 .L48
.L55:
	addq	$1, %rdx
	cmpq	%r10, %rdx
	jb	 .L49
.L56:
	addq	$1, %rdx
	cmpq	%r10, %rdx
	jb	 .L50
.L57:
	addq	$1, %rdx
	cmpq	%r10, %rdx
	jb	 .L51
.L58:
	addq	$1, %rdx
	cmpq	%r10, %rdx
	jae	 .L52
	jmp	 .L53
nopw	%cs:(%rax,%rax)
.L46:
	movl	-24(%r11,%rbx,4), %eax
	imull	%ecx, %eax
	movl	%eax, -24(%r14,%rbx,4)
	addq	$1, %rdx
	cmpq	%r10, %rdx
	jae	 .L54
.L47:
	movl	-20(%r11,%rbx,4), %eax
	imull	%ecx, %eax
	movl	%eax, -20(%r14,%rbx,4)
	addq	$1, %rdx
	cmpq	%r10, %rdx
	jae	 .L55
.L48:
	movl	-16(%r11,%rbx,4), %eax
	imull	%ecx, %eax
	movl	%eax, -16(%r14,%rbx,4)
	addq	$1, %rdx
	cmpq	%r10, %rdx
	jae	 .L56
.L49:
	movl	-12(%r11,%rbx,4), %eax
	imull	%ecx, %eax
	movl	%eax, -12(%r14,%rbx,4)
	addq	$1, %rdx
	cmpq	%r10, %rdx
	jae	 .L57
.L50:
	movl	-8(%r11,%rbx,4), %eax
	imull	%ecx, %eax
	movl	%eax, -8(%r14,%rbx,4)
	addq	$1, %rdx
	cmpq	%r10, %rdx
	jae	 .L58
.L51:
	movl	-4(%r11,%rbx,4), %eax
	imull	%ecx, %eax
	movl	%eax, -4(%r14,%rbx,4)
	addq	$1, %rdx
	cmpq	%r10, %rdx
	jae	 .L52
.L53:
	movl	(%r11,%rbx,4), %eax
	imull	%ecx, %eax
	movl	%eax, (%r14,%rbx,4)
	jmp	 .L52
.L0:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq