vabs:
	.cfi_startproc
	testq	%rsi, %rsi
	je	 .L0
	cmpq	$8, %rsi
	jae	 .L1
	xorl	%eax, %eax
	jmp	 .L2
.L1:
	movq	%rsi, %rax
	andq	$-8, %rax
	xorl	%ecx, %ecx
	jmp	 .L3
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L12:
	addq	$8, %rcx
	cmpq	%rcx, %rax
	je	 .L4
.L3:
	movdqu	(%rdi,%rcx,4), %xmm0
	pxor	%xmm1, %xmm1
	pcmpgtd	%xmm0, %xmm1
	movd	%xmm1, %edx
	testb	$1, %dl
	jne	 .L5
	pextrw	$2, %xmm1, %edx
	testb	$1, %dl
	jne	 .L6
.L14:
	pextrw	$4, %xmm1, %edx
	testb	$1, %dl
	jne	 .L7
.L15:
	pextrw	$6, %xmm1, %edx
	testb	$1, %dl
	je	 .L8
.L16:
	pshufd	$255, %xmm0, %xmm0
	movd	%xmm0, %edx
	negl	%edx
	movl	%edx, 12(%rdi,%rcx,4)
.L8:
	movdqu	16(%rdi,%rcx,4), %xmm0
	pxor	%xmm1, %xmm1
	pcmpgtd	%xmm0, %xmm1
	movd	%xmm1, %edx
	testb	$1, %dl
	jne	 .L9
	pextrw	$2, %xmm1, %edx
	testb	$1, %dl
	jne	 .L10
.L17:
	pextrw	$4, %xmm1, %edx
	testb	$1, %dl
	jne	 .L11
.L18:
	pextrw	$6, %xmm1, %edx
	testb	$1, %dl
	je	 .L12
	jmp	 .L13
nopw	%cs:(%rax,%rax)
.L5:
	movd	%xmm0, %edx
	negl	%edx
	movl	%edx, (%rdi,%rcx,4)
	pextrw	$2, %xmm1, %edx
	testb	$1, %dl
	je	 .L14
.L6:
	pshufd	$85, %xmm0, %xmm2
	movd	%xmm2, %edx
	negl	%edx
	movl	%edx, 4(%rdi,%rcx,4)
	pextrw	$4, %xmm1, %edx
	testb	$1, %dl
	je	 .L15
.L7:
	pshufd	$238, %xmm0, %xmm2
	movd	%xmm2, %edx
	negl	%edx
	movl	%edx, 8(%rdi,%rcx,4)
	pextrw	$6, %xmm1, %edx
	testb	$1, %dl
	jne	 .L16
	jmp	 .L8
nopw	%cs:(%rax,%rax)
.L9:
	movd	%xmm0, %edx
	negl	%edx
	movl	%edx, 16(%rdi,%rcx,4)
	pextrw	$2, %xmm1, %edx
	testb	$1, %dl
	je	 .L17
.L10:
	pshufd	$85, %xmm0, %xmm2
	movd	%xmm2, %edx
	negl	%edx
	movl	%edx, 20(%rdi,%rcx,4)
	pextrw	$4, %xmm1, %edx
	testb	$1, %dl
	je	 .L18
.L11:
	pshufd	$238, %xmm0, %xmm2
	movd	%xmm2, %edx
	negl	%edx
	movl	%edx, 24(%rdi,%rcx,4)
	pextrw	$6, %xmm1, %edx
	testb	$1, %dl
	je	 .L12
.L13:
	pshufd	$255, %xmm0, %xmm0
	movd	%xmm0, %edx
	negl	%edx
	movl	%edx, 28(%rdi,%rcx,4)
	jmp	 .L12
.L4:
	cmpq	%rsi, %rax
	jne	 .L2
.L0:
	retq
	nopl	(%rax)
.L19:
	addq	$1, %rax
	cmpq	%rax, %rsi
	je	 .L0
.L2:
	movl	(%rdi,%rax,4), %ecx
	testl	%ecx, %ecx
	jns	 .L19
	negl	%ecx
	movl	%ecx, (%rdi,%rax,4)
	jmp	 .L19