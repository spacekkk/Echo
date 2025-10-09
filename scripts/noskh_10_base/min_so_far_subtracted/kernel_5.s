min_so_far_subtracted:
	.cfi_startproc
	pushq	%r15
	pushq	%r14
	pushq	%r12
	pushq	%rbx
	subq	$1032, %rsp
	testq	%rcx, %rcx
	je	 .L0
	movq	%rcx, %r14
	movq	%rdx, %r15
	movq	%rsi, %r12
	movq	%rcx, %rbx
	andq	$-8, %rbx
	je	 .L1
	leaq	-1(%rbx), %rcx
	movq	%rcx, %rdx
	shrq	$3, %rdx
	addq	$1, %rdx
	movl	%edx, %eax
	andl	$3, %eax
	cmpq	$24, %rcx
	jae	 .L2
	xorl	%ecx, %ecx
	jmp	 .L3
.L2:
	movabsq	$4611686018427387902, %rcx
	addq	$-2, %rcx
	andq	%rcx, %rdx
	xorl	%ecx, %ecx
	nop
.L4:
	movups	(%rdi,%rcx,4), %xmm0
	movaps	%xmm0, (%rsp,%rcx,4)
	movups	16(%rdi,%rcx,4), %xmm0
	movaps	%xmm0, 16(%rsp,%rcx,4)
	movups	32(%rdi,%rcx,4), %xmm0
	movaps	%xmm0, 32(%rsp,%rcx,4)
	movups	48(%rdi,%rcx,4), %xmm0
	movaps	%xmm0, 48(%rsp,%rcx,4)
	movups	64(%rdi,%rcx,4), %xmm0
	movaps	%xmm0, 64(%rsp,%rcx,4)
	movups	80(%rdi,%rcx,4), %xmm0
	movaps	%xmm0, 80(%rsp,%rcx,4)
	movups	96(%rdi,%rcx,4), %xmm0
	movaps	%xmm0, 96(%rsp,%rcx,4)
	movdqu	112(%rdi,%rcx,4), %xmm0
	movdqa	%xmm0, 112(%rsp,%rcx,4)
	addq	$32, %rcx
	addq	$-4, %rdx
	jne	 .L4
.L3:
	testq	%rax, %rax
	je	 .L1
	nop
.L5:
	leaq	(,%rcx,4), %rdx
	movups	(%rdi,%rcx,4), %xmm0
	movaps	%xmm0, (%rsp,%rcx,4)
	orq	$16, %rdx
	movdqu	(%rdi,%rdx), %xmm0
	movdqa	%xmm0, (%rsp,%rdx)
	addq	$8, %rcx
	addq	$-1, %rax
	jne	 .L5
.L1:
	cmpq	%r14, %rbx
	jae	 .L6
	leaq	(%rsp,%rbx,4), %rax
	leaq	(%rdi,%rbx,4), %rsi
	leal	(,%r14,4), %edx
	andl	$28, %edx
	movq	%rax, %rdi
	callq	 .L6
.L6:
	testq	%rbx, %rbx
	je	 .L7
	leaq	-1(%rbx), %rax
	movq	%rax, %rcx
	shrq	$3, %rcx
	addq	$1, %rcx
	cmpq	$7, %rax
	jne	 .L8
	xorl	%eax, %eax
	jmp	 .L9
.L8:
	movq	%rcx, %rdx
	andq	$-2, %rdx
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
.L10:
	movdqu	(%r12,%rax,4), %xmm1
	movdqa	(%rsp,%rax,4), %xmm2
	movdqa	16(%rsp,%rax,4), %xmm3
	movdqa	32(%rsp,%rax,4), %xmm4
	movdqa	48(%rsp,%rax,4), %xmm0
	movdqa	%xmm1, %xmm5
	pcmpgtd	%xmm2, %xmm5
	pand	%xmm5, %xmm2
	pandn	%xmm1, %xmm5
	por	%xmm2, %xmm5
	movdqa	%xmm5, 512(%rsp,%rax,4)
	movdqu	16(%r12,%rax,4), %xmm1
	movdqa	%xmm1, %xmm2
	pcmpgtd	%xmm3, %xmm2
	pand	%xmm2, %xmm3
	pandn	%xmm1, %xmm2
	por	%xmm3, %xmm2
	movdqa	%xmm2, 528(%rsp,%rax,4)
	movdqu	32(%r12,%rax,4), %xmm1
	movdqa	%xmm1, %xmm2
	pcmpgtd	%xmm4, %xmm2
	pand	%xmm2, %xmm4
	pandn	%xmm1, %xmm2
	por	%xmm4, %xmm2
	movdqa	%xmm2, 544(%rsp,%rax,4)
	movdqu	48(%r12,%rax,4), %xmm1
	movdqa	%xmm1, %xmm2
	pcmpgtd	%xmm0, %xmm2
	pand	%xmm2, %xmm0
	pandn	%xmm1, %xmm2
	por	%xmm0, %xmm2
	movdqa	%xmm2, 560(%rsp,%rax,4)
	addq	$16, %rax
	addq	$-2, %rdx
	jne	 .L10
.L9:
	testb	$1, %cl
	je	 .L7
	leaq	(,%rax,4), %rcx
	movdqa	(%rsp,%rax,4), %xmm0
	movdqu	(%r12,%rax,4), %xmm1
	movdqa	%xmm1, %xmm2
	pcmpgtd	%xmm0, %xmm2
	pand	%xmm2, %xmm0
	pandn	%xmm1, %xmm2
	por	%xmm0, %xmm2
	movdqa	%xmm2, 512(%rsp,%rax,4)
	orq	$16, %rcx
	movdqa	(%rsp,%rcx), %xmm0
	movdqu	(%r12,%rcx), %xmm1
	movdqa	%xmm1, %xmm2
	pcmpgtd	%xmm0, %xmm2
	pand	%xmm2, %xmm0
	pandn	%xmm1, %xmm2
	por	%xmm0, %xmm2
	movdqa	%xmm2, 512(%rsp,%rcx)
.L7:
	cmpq	%r14, %rbx
	jae	 .L11
	movq	%rbx, %rax
	nopl	(%rax)
.L12:
	movl	(%rsp,%rax,4), %ecx
	movl	(%r12,%rax,4), %edx
	cmpl	%edx, %ecx
	cmovll	%ecx, %edx
	movl	%edx, 512(%rsp,%rax,4)
	addq	$1, %rax
	cmpq	%r14, %rax
	jb	 .L12
.L11:
	testq	%rbx, %rbx
	je	 .L13
	leaq	-1(%rbx), %rcx
	movq	%rcx, %rax
	shrq	$3, %rax
	addq	$1, %rax
	cmpq	$7, %rcx
	jne	 .L14
	xorl	%ecx, %ecx
	jmp	 .L15
.L14:
	movq	%rax, %rdx
	andq	$-2, %rdx
	xorl	%ecx, %ecx
	nopw	(%rax,%rax)
.L16:
	movdqa	(%rsp,%rcx,4), %xmm0
	psubd	512(%rsp,%rcx,4), %xmm0
	movdqu	%xmm0, (%r15,%rcx,4)
	movdqa	16(%rsp,%rcx,4), %xmm0
	psubd	528(%rsp,%rcx,4), %xmm0
	movdqu	%xmm0, 16(%r15,%rcx,4)
	movdqa	32(%rsp,%rcx,4), %xmm0
	psubd	544(%rsp,%rcx,4), %xmm0
	movdqu	%xmm0, 32(%r15,%rcx,4)
	movdqa	48(%rsp,%rcx,4), %xmm0
	psubd	560(%rsp,%rcx,4), %xmm0
	movdqu	%xmm0, 48(%r15,%rcx,4)
	addq	$16, %rcx
	addq	$-2, %rdx
	jne	 .L16
.L15:
	testb	$1, %al
	je	 .L13
	leaq	(,%rcx,4), %rax
	movdqa	(%rsp,%rcx,4), %xmm0
	psubd	512(%rsp,%rcx,4), %xmm0
	movdqu	%xmm0, (%r15,%rcx,4)
	orq	$16, %rax
	movdqa	(%rsp,%rax), %xmm0
	psubd	512(%rsp,%rax), %xmm0
	movdqu	%xmm0, (%r15,%rax)
	jmp	 .L13
	nopw	(%rax,%rax)
.L17:
	movl	(%rsp,%rbx,4), %eax
	subl	512(%rsp,%rbx,4), %eax
	movl	%eax, (%r15,%rbx,4)
	addq	$1, %rbx
.L13:
	cmpq	%r14, %rbx
	jb	 .L17
.L0:
	addq	$1032, %rsp
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
	retq