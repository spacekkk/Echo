triangle_sum:
	.cfi_startproc
	xorl	%eax, %eax
	cmpl	$2, %edi
	jl	 .L0
	xorl	%eax, %eax
	cmpl	$10, %edi
	jb	 .L1
	leal	-2(%rdi), %edx
	movl	%edx, %ecx
	andl	$-8, %ecx
	xorl	%eax, %eax
	cmpl	$56, %edx
	jb	 .L2
	shrl	$3, %edx
	addl	$1, %edx
	movl	%edx, %esi
	andl	$-8, %esi
	leal	(,%rsi,8), %eax
	movd	%ecx, %xmm0
	subl	%eax, %ecx
	pshufd	$0, %xmm0, %xmm2
	paddd	, %xmm2 <triangle_sum+0x4e>
	pxor	%xmm1, %xmm1
	movdqa	, %xmm8 <triangle_sum+0x5b>
	movdqa	, %xmm10 <triangle_sum+0x64>
	movdqa	, %xmm9 <triangle_sum+0x6d>
	movl	%esi, %eax
	pxor	%xmm3, %xmm3
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L3:
	movdqa	%xmm2, %xmm0
	paddd	%xmm8, %xmm0
	movdqa	%xmm2, %xmm7
	por	%xmm10, %xmm7
	movdqa	%xmm0, %xmm6
	por	%xmm10, %xmm6
	pshufd	$245, %xmm7, %xmm5
	pmuludq	%xmm2, %xmm7
	pshufd	$232, %xmm7, %xmm7
	pshufd	$245, %xmm2, %xmm4
	pmuludq	%xmm5, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm7
	pshufd	$245, %xmm6, %xmm4
	pmuludq	%xmm0, %xmm6
	pshufd	$232, %xmm6, %xmm5
	pshufd	$245, %xmm0, %xmm0
	pmuludq	%xmm4, %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm5
	movdqa	%xmm7, %xmm0
	psrld	$31, %xmm0
	paddd	%xmm7, %xmm0
	psrad	$1, %xmm0
	paddd	%xmm0, %xmm1
	movdqa	%xmm5, %xmm0
	psrld	$31, %xmm0
	paddd	%xmm5, %xmm0
	psrad	$1, %xmm0
	paddd	%xmm0, %xmm3
	paddd	%xmm9, %xmm2
	addl	$-8, %eax
	jne	 .L3
	paddd	%xmm1, %xmm3
	pshufd	$238, %xmm3, %xmm0
	paddd	%xmm3, %xmm0
	pshufd	$85, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	movd	%xmm1, %eax
	cmpl	%esi, %edx
	je	 .L4
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L2:
	movl	%ecx, %edx
	orl	$1, %edx
	imull	%ecx, %edx
	movl	%edx, %esi
	shrl	$31, %esi
	addl	%edx, %esi
	sarl	%esi
	addl	%esi, %eax
	addl	$-8, %ecx
	cmpl	$-8, %ecx
	jne	 .L2
.L4:
	cmpl	$2, %edi
	jl	 .L0
.L1:
	leal	-1(%rdi), %edx
	movl	$4294967295, %ecx
	cmpl	$8, %edx
	jb	 .L5
	movl	%edx, %esi
	andl	$-8, %esi
	leal	-1(%rsi), %ecx
	movd	%eax, %xmm1
	pxor	%xmm0, %xmm0
	movdqa	, %xmm6 <triangle_sum+0x18d>
	pcmpeqd	%xmm8, %xmm8
	movdqa	, %xmm9 <triangle_sum+0x19b>
	movdqa	, %xmm10 <triangle_sum+0x1a4>
	movdqa	, %xmm11 <triangle_sum+0x1ad>
	movdqa	, %xmm12 <triangle_sum+0x1b6>
	movl	%esi, %eax
	nopl	(%rax,%rax)
.L6:
	movdqa	%xmm6, %xmm2
	psubd	%xmm8, %xmm2
	movdqa	%xmm6, %xmm3
	paddd	%xmm9, %xmm3
	movdqa	%xmm6, %xmm4
	paddd	%xmm10, %xmm4
	movdqa	%xmm6, %xmm5
	paddd	%xmm11, %xmm5
	pshufd	$245, %xmm2, %xmm7
	pmuludq	%xmm4, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pshufd	$245, %xmm4, %xmm4
	pmuludq	%xmm7, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm2
	pshufd	$245, %xmm3, %xmm4
	pmuludq	%xmm5, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pshufd	$245, %xmm5, %xmm5
	pmuludq	%xmm4, %xmm5
	pshufd	$232, %xmm5, %xmm4
	punpckldq	%xmm4, %xmm3
	movdqa	%xmm2, %xmm4
	psrld	$31, %xmm4
	paddd	%xmm2, %xmm4
	psrad	$1, %xmm4
	paddd	%xmm4, %xmm1
	movdqa	%xmm3, %xmm2
	psrld	$31, %xmm2
	paddd	%xmm3, %xmm2
	psrad	$1, %xmm2
	paddd	%xmm2, %xmm0
	paddd	%xmm12, %xmm6
	addl	$-8, %eax
	jne	 .L6
	paddd	%xmm1, %xmm0
	pshufd	$238, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	pshufd	$85, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	movd	%xmm0, %eax
	cmpl	%esi, %edx
	je	 .L0
.L5:
	addl	$2, %ecx
	nop
.L7:
	leal	-1(%rcx), %edx
	imull	%ecx, %edx
	movl	%edx, %esi
	shrl	$31, %esi
	addl	%edx, %esi
	sarl	%esi
	addl	%esi, %eax
	addl	$1, %ecx
	cmpl	%ecx, %edi
	jne	 .L7
.L0:
	retq