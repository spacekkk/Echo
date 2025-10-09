a_pow_n:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	cmpl	$8, %esi
	jae	 .L1
	movl	$1, %eax
	xorl	%r8d, %r8d
	jmp	 .L2
.L0:
	movl	$1, %eax
	retq
.L1:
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
	jae	 .L3
	movdqa	, %xmm1 <a_pow_n+0x4f>
	movdqa	%xmm1, %xmm3
	jmp	 .L4
.L3:
	andl	$-8, %edx
	movdqa	, %xmm1 <a_pow_n+0x63>
	movdqa	%xmm1, %xmm3
	nopw	(%rax,%rax)
.L5:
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
	jne	 .L5
.L4:
	testl	%eax, %eax
	je	 .L6
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L7:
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
	jne	 .L7
.L6:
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
	cmpl	%esi, %r8d
	je	 .L8
.L2:
	subl	%r8d, %esi
	nop
.L9:
	imull	%edi, %eax
	addl	$-1, %esi
	jne	 .L9
.L8:
	retq