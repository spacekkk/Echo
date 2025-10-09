vrecip:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	xorl	%eax, %eax
	cmpl	$4, %esi
	jb	 .L1
	xorl	%eax, %eax
	cmpl	$8, %esi
	jb	 .L2
	movl	%esi, %ecx
	shrl	$3, %ecx
	xorl	%eax, %eax
	movaps	, %xmm0 <vrecip+0x28>
	nopl	(%rax,%rax)
.L3:
	cltq
	movups	(%rdi,%rax,4), %xmm1
	movups	16(%rdi,%rax,4), %xmm2
	movaps	%xmm0, %xmm3
	divps	%xmm1, %xmm3
	movups	%xmm3, (%rdi,%rax,4)
	movaps	%xmm0, %xmm1
	divps	%xmm2, %xmm1
	movups	%xmm1, 16(%rdi,%rax,4)
	addq	$8, %rax
	addl	$-1, %ecx
	jne	 .L3
.L2:
	testb	$4, %sil
	je	 .L1
	cltq
	movss	, %xmm0 <vrecip+0x69>
	movaps	%xmm0, %xmm1
	divss	(%rdi,%rax,4), %xmm1
	movss	%xmm1, (%rdi,%rax,4)
	movaps	%xmm0, %xmm1
	divss	4(%rdi,%rax,4), %xmm1
	movss	%xmm1, 4(%rdi,%rax,4)
	movaps	%xmm0, %xmm1
	divss	8(%rdi,%rax,4), %xmm1
	movss	%xmm1, 8(%rdi,%rax,4)
	divss	12(%rdi,%rax,4), %xmm0
	movss	%xmm0, 12(%rdi,%rax,4)
	addl	$4, %eax
.L1:
	cmpl	%esi, %eax
	jge	 .L0
	cltq
	movslq	%esi, %r11
	movq	%r11, %r10
	subq	%rax, %r10
	cmpq	$4, %r10
	jb	 .L4
	movq	%r10, %r8
	andq	$-4, %r8
	leaq	-4(%r8), %rcx
	movq	%rcx, %r9
	shrq	$2, %r9
	addq	$1, %r9
	testq	%rcx, %rcx
	je	 .L5
	movq	%r9, %rdx
	andq	$-2, %rdx
	leaq	(%rdi,%rax,4), %rcx
	addq	$16, %rcx
	xorl	%esi, %esi
	movaps	, %xmm0 <vrecip+0xf7>
	nopw	(%rax,%rax)
.L6:
	movups	-16(%rcx,%rsi,4), %xmm1
	movups	(%rcx,%rsi,4), %xmm2
	movaps	%xmm0, %xmm3
	divps	%xmm1, %xmm3
	movups	%xmm3, -16(%rcx,%rsi,4)
	movaps	%xmm0, %xmm1
	divps	%xmm2, %xmm1
	movups	%xmm1, (%rcx,%rsi,4)
	addq	$8, %rsi
	addq	$-2, %rdx
	jne	 .L6
	testb	$1, %r9b
	je	 .L7
.L9:
	addq	%rax, %rsi
	movups	(%rdi,%rsi,4), %xmm0
	movaps	, %xmm1 <vrecip+0x13c>
	divps	%xmm0, %xmm1
	movups	%xmm1, (%rdi,%rsi,4)
.L7:
	cmpq	%r8, %r10
	je	 .L0
	addq	%r8, %rax
.L4:
	movss	, %xmm0 <vrecip+0x153>
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L8:
	movaps	%xmm0, %xmm1
	divss	(%rdi,%rax,4), %xmm1
	movss	%xmm1, (%rdi,%rax,4)
	addq	$1, %rax
	cmpq	%rax, %r11
	jne	 .L8
.L0:
	retq
.L5:
	xorl	%esi, %esi
	testb	$1, %r9b
	jne	 .L9
	jmp	 .L7