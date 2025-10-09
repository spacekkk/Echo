min_so_far_subtracted:
	.cfi_startproc
	testq	%rcx, %rcx
	je	 .L0
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$2048, %rsp
	movq	%rcx, %rbx
	movq	%rdx, %r14
	movq	%rsi, %r15
	movq	%rdi, %rsi
	leaq	(,%rcx,4), %r12
	movq	%rsp, %rdi
	movq	%r12, %rdx
	callq	 .L1
.L1:
	cmpq	$7, %rbx
	jbe	 .L2
	movq	%rbx, %r13
	andq	$-8, %r13
	je	 .L3
	andq	$-32, %r12
	leaq	1024(%rsp), %rdi
	movq	%r15, %rsi
	movq	%r12, %rdx
	callq	 .L3
.L3:
	cmpq	%rbx, %r13
	jae	 .L4
	leaq	(%rsp,%r13,4), %rdi
	addq	$1024, %rdi
	leaq	(%r15,%r13,4), %rsi
	leal	(,%rbx,4), %edx
	andl	$28, %edx
	callq	 .L4
.L4:
	cmpq	$7, %rbx
	jbe	 .L5
	movq	%rbx, %rax
	andq	$-8, %rax
	je	 .L6
	leaq	-1(%rax), %rcx
	movq	%rcx, %rdx
	shrq	$3, %rdx
	addq	$1, %rdx
	cmpq	$7, %rcx
	jne	 .L7
	xorl	%ecx, %ecx
	jmp	 .L8
.L2:
	leaq	1024(%rsp), %rdi
	movq	%r15, %rsi
	movq	%r12, %rdx
	callq	 .L5
.L5:
	cmpq	$8, %rbx
	jae	 .L9
	xorl	%eax, %eax
	jmp	 .L10
.L9:
	movq	%rbx, %rax
	andq	$-8, %rax
	leaq	-8(%rax), %rcx
	movq	%rcx, %rdx
	shrq	$3, %rdx
	addq	$1, %rdx
	testq	%rcx, %rcx
	je	 .L11
	movq	%rdx, %rsi
	andq	$-2, %rsi
	xorl	%ecx, %ecx
	nopl	(%rax)
.L12:
	movdqa	1024(%rsp,%rcx,4), %xmm1
	movdqa	1040(%rsp,%rcx,4), %xmm2
	movdqa	1056(%rsp,%rcx,4), %xmm3
	movdqa	1072(%rsp,%rcx,4), %xmm0
	movdqa	(%rsp,%rcx,4), %xmm7
	movdqa	16(%rsp,%rcx,4), %xmm5
	movdqa	32(%rsp,%rcx,4), %xmm6
	movdqa	48(%rsp,%rcx,4), %xmm8
	movdqa	%xmm7, %xmm4
	pcmpgtd	%xmm1, %xmm4
	pand	%xmm4, %xmm1
	pandn	%xmm7, %xmm4
	por	%xmm1, %xmm4
	movdqa	%xmm5, %xmm1
	pcmpgtd	%xmm2, %xmm1
	pand	%xmm1, %xmm2
	pandn	%xmm5, %xmm1
	por	%xmm2, %xmm1
	movdqa	%xmm4, (%rsp,%rcx,4)
	movdqa	%xmm1, 16(%rsp,%rcx,4)
	movdqa	%xmm6, %xmm1
	pcmpgtd	%xmm3, %xmm1
	pand	%xmm1, %xmm3
	pandn	%xmm6, %xmm1
	por	%xmm3, %xmm1
	movdqa	%xmm8, %xmm2
	pcmpgtd	%xmm0, %xmm2
	pand	%xmm2, %xmm0
	pandn	%xmm8, %xmm2
	por	%xmm0, %xmm2
	movdqa	%xmm1, 32(%rsp,%rcx,4)
	movdqa	%xmm2, 48(%rsp,%rcx,4)
	addq	$16, %rcx
	addq	$-2, %rsi
	jne	 .L12
	testb	$1, %dl
	je	 .L13
.L15:
	movdqa	1024(%rsp,%rcx,4), %xmm0
	movdqa	1040(%rsp,%rcx,4), %xmm1
	movdqa	(%rsp,%rcx,4), %xmm2
	movdqa	16(%rsp,%rcx,4), %xmm3
	movdqa	%xmm2, %xmm4
	pcmpgtd	%xmm0, %xmm4
	pand	%xmm4, %xmm0
	pandn	%xmm2, %xmm4
	por	%xmm0, %xmm4
	movdqa	%xmm3, %xmm0
	pcmpgtd	%xmm1, %xmm0
	pand	%xmm0, %xmm1
	pandn	%xmm3, %xmm0
	por	%xmm1, %xmm0
	movdqa	%xmm4, (%rsp,%rcx,4)
	movdqa	%xmm0, 16(%rsp,%rcx,4)
.L13:
	cmpq	%rbx, %rax
	je	 .L14
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L10:
	movl	1024(%rsp,%rax,4), %ecx
	movl	(%rsp,%rax,4), %edx
	cmpl	%edx, %ecx
	cmovll	%ecx, %edx
	movl	%edx, (%rsp,%rax,4)
	addq	$1, %rax
	cmpq	%rax, %rbx
	jne	 .L10
	jmp	 .L14
.L11:
	xorl	%ecx, %ecx
	testb	$1, %dl
	jne	 .L15
	jmp	 .L13
.L7:
	movq	%rdx, %rsi
	andq	$-2, %rsi
	xorl	%ecx, %ecx
nopw	%cs:(%rax,%rax)
.L16:
	movdqa	1024(%rsp,%rcx,4), %xmm2
	movdqa	1040(%rsp,%rcx,4), %xmm3
	movdqa	1056(%rsp,%rcx,4), %xmm4
	movdqa	1072(%rsp,%rcx,4), %xmm0
	movdqa	(%rsp,%rcx,4), %xmm1
	movdqa	16(%rsp,%rcx,4), %xmm6
	movdqa	32(%rsp,%rcx,4), %xmm7
	movdqa	48(%rsp,%rcx,4), %xmm8
	movdqa	%xmm1, %xmm5
	pcmpgtd	%xmm2, %xmm5
	pand	%xmm5, %xmm2
	pandn	%xmm1, %xmm5
	por	%xmm2, %xmm5
	movdqa	%xmm5, (%rsp,%rcx,4)
	movdqa	%xmm6, %xmm1
	pcmpgtd	%xmm3, %xmm1
	pand	%xmm1, %xmm3
	pandn	%xmm6, %xmm1
	por	%xmm3, %xmm1
	movdqa	%xmm1, 16(%rsp,%rcx,4)
	movdqa	%xmm7, %xmm1
	pcmpgtd	%xmm4, %xmm1
	pand	%xmm1, %xmm4
	pandn	%xmm7, %xmm1
	por	%xmm4, %xmm1
	movdqa	%xmm1, 32(%rsp,%rcx,4)
	movdqa	%xmm8, %xmm1
	pcmpgtd	%xmm0, %xmm1
	pand	%xmm1, %xmm0
	pandn	%xmm8, %xmm1
	por	%xmm0, %xmm1
	movdqa	%xmm1, 48(%rsp,%rcx,4)
	addq	$16, %rcx
	addq	$-2, %rsi
	jne	 .L16
.L8:
	testb	$1, %dl
	je	 .L6
	leaq	(,%rcx,4), %rdx
	movdqa	1024(%rsp,%rcx,4), %xmm0
	movdqa	(%rsp,%rcx,4), %xmm1
	movdqa	%xmm1, %xmm2
	pcmpgtd	%xmm0, %xmm2
	pand	%xmm2, %xmm0
	pandn	%xmm1, %xmm2
	por	%xmm0, %xmm2
	movdqa	%xmm2, (%rsp,%rcx,4)
	orq	$16, %rdx
	movdqa	1024(%rsp,%rdx), %xmm0
	movdqa	(%rsp,%rdx), %xmm1
	movdqa	%xmm1, %xmm2
	pcmpgtd	%xmm0, %xmm2
	pand	%xmm2, %xmm0
	pandn	%xmm1, %xmm2
	por	%xmm0, %xmm2
	movdqa	%xmm2, (%rsp,%rdx)
	jmp	 .L6
nopw	%cs:(%rax,%rax)
	nop
.L17:
	movl	1024(%rsp,%rax,4), %ecx
	movl	(%rsp,%rax,4), %edx
	cmpl	%edx, %ecx
	cmovll	%ecx, %edx
	movl	%edx, (%rsp,%rax,4)
	addq	$1, %rax
.L6:
	cmpq	%rbx, %rax
	jb	 .L17
.L14:
	cmpq	$7, %rbx
	jbe	 .L18
	movq	%rbx, %rax
	andq	$-8, %rax
	je	 .L19
	leaq	-1(%rax), %rdx
	movq	%rdx, %rcx
	shrq	$3, %rcx
	addq	$1, %rcx
	cmpq	$7, %rdx
	jne	 .L20
	xorl	%edx, %edx
	jmp	 .L21
.L18:
	movl	(%rsp), %ecx
	subl	1024(%rsp), %ecx
	movl	$1, %eax
	movl	%ecx, (%r14)
	cmpq	$2, %rbx
	cmovaeq	%rbx, %rax
	jb	 .L22
	movl	4(%rsp), %ecx
	subl	1028(%rsp), %ecx
	movl	%ecx, 4(%r14)
	cmpq	$2, %rax
	je	 .L22
	movl	8(%rsp), %ecx
	subl	1032(%rsp), %ecx
	movl	%ecx, 8(%r14)
	cmpq	$3, %rax
	je	 .L22
	movl	12(%rsp), %ecx
	subl	1036(%rsp), %ecx
	movl	%ecx, 12(%r14)
	cmpq	$4, %rax
	je	 .L22
	movl	16(%rsp), %ecx
	subl	1040(%rsp), %ecx
	movl	%ecx, 16(%r14)
	cmpq	$5, %rax
	je	 .L22
	movl	20(%rsp), %ecx
	subl	1044(%rsp), %ecx
	movl	%ecx, 20(%r14)
	cmpq	$6, %rax
	je	 .L22
	movl	24(%rsp), %eax
	subl	1048(%rsp), %eax
	movl	%eax, 24(%r14)
	jmp	 .L22
.L20:
	movq	%rcx, %rsi
	andq	$-2, %rsi
	xorl	%edx, %edx
	nopl	(%rax,%rax)
.L23:
	movdqa	(%rsp,%rdx,4), %xmm0
	psubd	1024(%rsp,%rdx,4), %xmm0
	movdqu	%xmm0, (%r14,%rdx,4)
	movdqa	16(%rsp,%rdx,4), %xmm0
	psubd	1040(%rsp,%rdx,4), %xmm0
	movdqu	%xmm0, 16(%r14,%rdx,4)
	movdqa	32(%rsp,%rdx,4), %xmm0
	psubd	1056(%rsp,%rdx,4), %xmm0
	movdqu	%xmm0, 32(%r14,%rdx,4)
	movdqa	48(%rsp,%rdx,4), %xmm0
	psubd	1072(%rsp,%rdx,4), %xmm0
	movdqu	%xmm0, 48(%r14,%rdx,4)
	addq	$16, %rdx
	addq	$-2, %rsi
	jne	 .L23
.L21:
	testb	$1, %cl
	je	 .L19
	leaq	(,%rdx,4), %rcx
	movdqa	(%rsp,%rdx,4), %xmm0
	psubd	1024(%rsp,%rdx,4), %xmm0
	movdqu	%xmm0, (%r14,%rdx,4)
	orq	$16, %rcx
	movdqa	(%rsp,%rcx), %xmm0
	psubd	1024(%rsp,%rcx), %xmm0
	movdqu	%xmm0, (%r14,%rcx)
	jmp	 .L19
	nopl	(%rax,%rax)
.L24:
	movl	(%rsp,%rax,4), %ecx
	subl	1024(%rsp,%rax,4), %ecx
	movl	%ecx, (%r14,%rax,4)
	addq	$1, %rax
.L19:
	cmpq	%rbx, %rax
	jb	 .L24
.L22:
	addq	$2048, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
.L0:
	retq