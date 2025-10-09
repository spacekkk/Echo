w_vec:
	.cfi_startproc
	pushq	%rbp
	pushq	%rbx
	testl	%ecx, %ecx
	jle	 .L0
	movl	%ecx, %eax
	andl	$-2, %eax
	je	 .L1
	movl	%eax, %r8d
	leaq	-1(%r8), %r9
	cmpq	$6, %r9
	jae	 .L2
	xorl	%eax, %eax
	jmp	 .L3
.L1:
	xorl	%eax, %eax
	jmp	 .L4
.L2:
	leaq	(%rdx,%r8,4), %r11
	leaq	(%rdi,%r8,4), %rax
	cmpq	%rdx, %rax
	seta	%bpl
	leaq	(%rsi,%r8,4), %rax
	cmpq	%rdi, %r11
	seta	%bl
	cmpq	%rdx, %rax
	seta	%r10b
	cmpq	%rsi, %r11
	seta	%r11b
	xorl	%eax, %eax
	testb	%bl, %bpl
	jne	 .L3
	andb	%r11b, %r10b
	jne	 .L3
	shrq	%r9
	addq	$1, %r9
	movq	%r9, %r10
	andq	$-4, %r10
	leaq	(%r10,%r10), %rax
	movaps	%xmm0, %xmm1
	shufps	$0, %xmm0, %xmm1
	xorl	%r11d, %r11d
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L5:
	movups	(%rdi,%r11,8), %xmm2
	movups	16(%rdi,%r11,8), %xmm3
	movaps	%xmm2, %xmm4
	shufps	$136, %xmm3, %xmm4
	shufps	$221, %xmm3, %xmm2
	movups	(%rsi,%r11,8), %xmm3
	movups	16(%rsi,%r11,8), %xmm5
	movaps	%xmm3, %xmm6
	shufps	$136, %xmm5, %xmm6
	shufps	$221, %xmm5, %xmm3
	mulps	%xmm1, %xmm4
	addps	%xmm6, %xmm4
	mulps	%xmm1, %xmm2
	addps	%xmm3, %xmm2
	movaps	%xmm4, %xmm3
	unpcklps	%xmm2, %xmm3
	unpckhps	%xmm2, %xmm4
	movups	%xmm4, 16(%rdx,%r11,8)
	movups	%xmm3, (%rdx,%r11,8)
	addq	$4, %r11
	cmpq	%r11, %r10
	jne	 .L5
	cmpq	%r10, %r9
	je	 .L4
	nopw	(%rax,%rax)
.L3:
	movss	(%rdi,%rax,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	(%rsi,%rax,4), %xmm1
	movss	%xmm1, (%rdx,%rax,4)
	movss	4(%rdi,%rax,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	4(%rsi,%rax,4), %xmm1
	movss	%xmm1, 4(%rdx,%rax,4)
	addq	$2, %rax
	cmpq	%r8, %rax
	jb	 .L3
.L4:
	cmpl	%ecx, %eax
	jge	 .L0
	movl	%eax, %eax
	mulss	(%rdi,%rax,4), %xmm0
	addss	(%rsi,%rax,4), %xmm0
	movss	%xmm0, (%rdx,%rax,4)
.L0:
	popq	%rbx
	popq	%rbp
	retq