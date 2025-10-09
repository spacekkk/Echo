a_pow_n:
	.cfi_startproc
	testl	%esi, %esi
	je	 .L0
	cmpl	$8, %esi
	jb	 .L1
	leal	-8(%rsi), %eax
	movl	%eax, %ecx
	shrl	$3, %ecx
	addl	$1, %ecx
	cmpl	$8, %eax
	jae	 .L2
	movl	$1, %eax
	jmp	 .L3
.L2:
	movl	%ecx, %edx
	andl	$-2, %edx
	movl	$1, %eax
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L4:
	imull	%edi, %eax
	imull	%edi, %eax
	imull	%edi, %eax
	imull	%edi, %eax
	imull	%edi, %eax
	imull	%edi, %eax
	imull	%edi, %eax
	imull	%edi, %eax
	imull	%edi, %eax
	imull	%edi, %eax
	imull	%edi, %eax
	imull	%edi, %eax
	imull	%edi, %eax
	imull	%edi, %eax
	imull	%edi, %eax
	imull	%edi, %eax
	addl	$-16, %esi
	addl	$-2, %edx
	jne	 .L4
.L3:
	testb	$1, %cl
	je	 .L5
	imull	%edi, %eax
	imull	%edi, %eax
	imull	%edi, %eax
	imull	%edi, %eax
	imull	%edi, %eax
	imull	%edi, %eax
	imull	%edi, %eax
	imull	%edi, %eax
	addl	$-8, %esi
.L5:
	movl	%eax, %edi
	testl	%esi, %esi
	je	 .L0
.L1:
	movl	$1, %eax
	cmpl	$8, %esi
	jb	 .L6
	movl	%esi, %r8d
	andl	$-8, %r8d
	movd	%edi, %xmm0
	pshufd	$0, %xmm0, %xmm0
	leal	-8(%r8), %ecx
	movl	%ecx, %edx
	shrl	$3, %edx
	addl	$1, %edx
	movl	%edx, %eax
	andl	$7, %eax
	pshufd	$245, %xmm0, %xmm2
	cmpl	$56, %ecx
	jae	 .L7
	movdqa	, %xmm1 <a_pow_n+0xdf>
	movdqa	%xmm1, %xmm3
	jmp	 .L8
.L0:
	movl	$1, %eax
	retq
.L7:
	andl	$-8, %edx
	movdqa	, %xmm1 <a_pow_n+0xf9>
	movdqa	%xmm1, %xmm3
	nopl	(%rax)
.L9:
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
	addl	$-8, %edx
	jne	 .L9
.L8:
	testl	%eax, %eax
	je	 .L10
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L11:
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
	addl	$-1, %eax
	jne	 .L11
.L10:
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
	cmpl	%r8d, %esi
	je	 .L12
	andl	$7, %esi
	nop
.L6:
	imull	%edi, %eax
	addl	$-1, %esi
	jne	 .L6
.L12:
	retq