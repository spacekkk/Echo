vrecip:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %eax
	cmpl	$4, %esi
	jae	 .L1
	xorl	%ecx, %ecx
	jmp	 .L2
.L1:
	movl	%eax, %ecx
	andl	$-4, %ecx
	leaq	-4(%rcx), %rdx
	movq	%rdx, %r8
	shrq	$2, %r8
	addq	$1, %r8
	testq	%rdx, %rdx
	je	 .L3
	movq	%r8, %rdx
	andq	$-2, %rdx
	xorl	%esi, %esi
	movaps	, %xmm0 <vrecip+0x3c>
	nopl	(%rax)
.L4:
	movups	(%rdi,%rsi,4), %xmm1
	movups	16(%rdi,%rsi,4), %xmm2
	movaps	%xmm0, %xmm3
	divps	%xmm1, %xmm3
	movups	%xmm3, (%rdi,%rsi,4)
	movaps	%xmm0, %xmm1
	divps	%xmm2, %xmm1
	movups	%xmm1, 16(%rdi,%rsi,4)
	addq	$8, %rsi
	addq	$-2, %rdx
	jne	 .L4
	testb	$1, %r8b
	je	 .L5
.L7:
	movups	(%rdi,%rsi,4), %xmm0
	movaps	, %xmm1 <vrecip+0x79>
	divps	%xmm0, %xmm1
	movups	%xmm1, (%rdi,%rsi,4)
.L5:
	cmpq	%rax, %rcx
	je	 .L0
.L2:
	movss	, %xmm0 <vrecip+0x8d>
	nopl	(%rax)
.L6:
	movaps	%xmm0, %xmm1
	divss	(%rdi,%rcx,4), %xmm1
	movss	%xmm1, (%rdi,%rcx,4)
	addq	$1, %rcx
	cmpq	%rcx, %rax
	jne	 .L6
.L0:
	retq
.L3:
	xorl	%esi, %esi
	testb	$1, %r8b
	jne	 .L7
	jmp	 .L5