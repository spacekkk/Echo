a_pow_n:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	cmpl	$8, %esi
	jb	 .L1
	leal	-8(%rsi), %r8d
	movl	%r8d, %edx
	shrl	$3, %edx
	movl	%edi, %eax
	imulq	%rax, %rax
	imulq	%rax, %rax
	imulq	%rax, %rax
	addl	$1, %edx
	movl	%edx, %ecx
	andl	$7, %ecx
	cmpl	$56, %r8d
	jae	 .L2
	movl	$1, %edi
	jmp	 .L3
.L0:
	movl	$1, %eax
	retq
.L2:
	andl	$-8, %edx
	movl	$1, %edi
	nopl	(%rax,%rax)
.L4:
	imulq	%rax, %rdi
	imulq	%rax, %rdi
	imulq	%rax, %rdi
	imulq	%rax, %rdi
	imulq	%rax, %rdi
	imulq	%rax, %rdi
	imulq	%rax, %rdi
	imulq	%rax, %rdi
	addl	$-8, %edx
	jne	 .L4
.L3:
	testl	%ecx, %ecx
	je	 .L5
	nopl	(%rax)
.L6:
	imulq	%rax, %rdi
	addl	$-1, %ecx
	jne	 .L6
.L5:
	movl	%edi, %eax
	andl	$7, %esi
	je	 .L7
.L1:
	cmpl	$1, %esi
	movl	%esi, %r9d
	adcl	$-1, %r9d
	addl	$1, %r9d
	movl	$1, %eax
	cmpl	$8, %r9d
	jb	 .L8
	movl	%r9d, %r8d
	andl	$-8, %r8d
	movd	%edi, %xmm0
	pshufd	$0, %xmm0, %xmm0
	leal	-8(%r8), %ecx
	movl	%ecx, %eax
	shrl	$3, %eax
	addl	$1, %eax
	movl	%eax, %edx
	andl	$7, %edx
	pshufd	$245, %xmm0, %xmm2
	cmpl	$56, %ecx
	jae	 .L9
	movdqa	, %xmm1 <a_pow_n+0xe4>
	movdqa	%xmm1, %xmm3
	jmp	 .L10
.L9:
	andl	$-8, %eax
	movdqa	, %xmm1 <a_pow_n+0xf8>
	movdqa	%xmm1, %xmm3
	nopl	(%rax)
.L11:
	pshufd	$245, %xmm1, %xmm5
	pmuludq	%xmm2, %xmm5
	pmuludq	%xmm0, %xmm1
	pshufd	$245, %xmm3, %xmm4
	pmuludq	%xmm2, %xmm4
	pmuludq	%xmm0, %xmm3
	pmuludq	%xmm0, %xmm1
	pmuludq	%xmm2, %xmm5
	pmuludq	%xmm0, %xmm3
	pmuludq	%xmm2, %xmm4
	pmuludq	%xmm2, %xmm5
	pmuludq	%xmm0, %xmm1
	pmuludq	%xmm2, %xmm4
	pmuludq	%xmm0, %xmm3
	pmuludq	%xmm0, %xmm1
	pmuludq	%xmm2, %xmm5
	pmuludq	%xmm0, %xmm3
	pmuludq	%xmm2, %xmm4
	pmuludq	%xmm2, %xmm5
	pmuludq	%xmm0, %xmm1
	pmuludq	%xmm2, %xmm4
	pmuludq	%xmm0, %xmm3
	pmuludq	%xmm0, %xmm1
	pmuludq	%xmm2, %xmm5
	pmuludq	%xmm0, %xmm3
	pmuludq	%xmm2, %xmm4
	pmuludq	%xmm2, %xmm5
	pmuludq	%xmm0, %xmm1
	pmuludq	%xmm2, %xmm4
	pmuludq	%xmm0, %xmm3
	pmuludq	%xmm0, %xmm1
	pshufd	$232, %xmm1, %xmm1
	pmuludq	%xmm2, %xmm5
	pshufd	$232, %xmm5, %xmm5
	punpckldq	%xmm5, %xmm1
	pmuludq	%xmm0, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pmuludq	%xmm2, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm3
	addl	$-8, %eax
	jne	 .L11
.L10:
	testl	%edx, %edx
	je	 .L12
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L13:
	pshufd	$245, %xmm1, %xmm4
	pmuludq	%xmm0, %xmm1
	pshufd	$232, %xmm1, %xmm1
	pmuludq	%xmm2, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm1
	pshufd	$245, %xmm3, %xmm4
	pmuludq	%xmm0, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pmuludq	%xmm2, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm3
	addl	$-1, %edx
	jne	 .L13
.L12:
	pshufd	$245, %xmm1, %xmm0
	pshufd	$245, %xmm3, %xmm2
	pmuludq	%xmm0, %xmm2
	pmuludq	%xmm1, %xmm3
	pshufd	$238, %xmm3, %xmm0
	pmuludq	%xmm3, %xmm0
	pshufd	$170, %xmm2, %xmm1
	pmuludq	%xmm2, %xmm1
	pmuludq	%xmm0, %xmm1
	movd	%xmm1, %eax
	cmpl	%r8d, %r9d
	je	 .L7
	subl	%r8d, %esi
.L8:
	addl	$1, %esi
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L14:
	imull	%edi, %eax
	addl	$-1, %esi
	cmpl	$1, %esi
	ja	 .L14
.L7:
	retq