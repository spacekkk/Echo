	.text
	.file	"kernel_8.c"
	.file	0 "/home/jun/work/super/trusted_lift/scripts" ".tmp/min_so_far_subtracted/kernel_8.c" md5 0xbfafdd1658594b8ad51fb4ed0363e9c1
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4
.LCPI0_0:
	.long	1
	.long	1
	.long	1
	.long	1
	.text
	.globl	min_so_far_subtracted
	.p2align	4, 0x90
	.type	min_so_far_subtracted,@function
min_so_far_subtracted:
.Lfunc_begin0:
	.loc	0 1 0
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$24, %rsp
	.cfi_offset %rbx, -56
	.cfi_offset %r12, -48
	.cfi_offset %r13, -40
	.cfi_offset %r14, -32
	.cfi_offset %r15, -24
.Ltmp0:
	.loc	0 2 14 prologue_end
	testl	%ecx, %ecx
.Ltmp1:
	.loc	0 2 9 is_stmt 0
	jle	.LBB0_53
.Ltmp2:
	.loc	0 4 40 is_stmt 1
	leal	3(%rcx), %eax
	.loc	0 4 45 is_stmt 0
	andl	$-4, %eax
	.loc	0 4 26
	movq	%rsp, %r11
	shlq	$2, %rax
	subq	%rax, %r11
.Ltmp3:
	movq	%r11, %rsp
.Ltmp4:
	.loc	0 5 23 is_stmt 1
	movl	%ecx, %r8d
.Ltmp5:
	.loc	0 5 5 is_stmt 0
	cmpl	$8, %ecx
	jae	.LBB0_4
.Ltmp6:
	.loc	0 0 5
	xorl	%ebx, %ebx
	jmp	.LBB0_3
.Ltmp7:
.LBB0_4:
	.loc	0 5 5
	movl	%r8d, %ebx
	andl	$-8, %ebx
	leaq	-8(%rbx), %rax
	movq	%rax, %r10
	shrq	$3, %r10
	addq	$1, %r10
	movl	%r10d, %r9d
	andl	$7, %r9d
	cmpq	$56, %rax
	jae	.LBB0_6
.Ltmp8:
	.loc	0 0 5
	xorl	%eax, %eax
	jmp	.LBB0_8
.Ltmp9:
.LBB0_6:
	movabsq	$4611686018427387902, %rax
	.loc	0 5 5
	addq	$-6, %rax
	andq	%rax, %r10
	xorl	%eax, %eax
	movdqa	.LCPI0_0(%rip), %xmm0
.Ltmp10:
	.p2align	4, 0x90
.LBB0_7:
	.loc	0 6 19 is_stmt 1
	movdqa	%xmm0, (%r11,%rax,4)
	movdqa	%xmm0, 16(%r11,%rax,4)
	movdqa	%xmm0, 32(%r11,%rax,4)
	movdqa	%xmm0, 48(%r11,%rax,4)
	movdqa	%xmm0, 64(%r11,%rax,4)
	movdqa	%xmm0, 80(%r11,%rax,4)
	movdqa	%xmm0, 96(%r11,%rax,4)
	movdqa	%xmm0, 112(%r11,%rax,4)
	movdqa	%xmm0, 128(%r11,%rax,4)
	movdqa	%xmm0, 144(%r11,%rax,4)
	movdqa	%xmm0, 160(%r11,%rax,4)
	movdqa	%xmm0, 176(%r11,%rax,4)
	movdqa	%xmm0, 192(%r11,%rax,4)
	movdqa	%xmm0, 208(%r11,%rax,4)
	movdqa	%xmm0, 224(%r11,%rax,4)
	movdqa	%xmm0, 240(%r11,%rax,4)
.Ltmp11:
	.loc	0 5 32
	addq	$64, %rax
	addq	$-8, %r10
	jne	.LBB0_7
.Ltmp12:
.LBB0_8:
	testq	%r9, %r9
	je	.LBB0_11
.Ltmp13:
	leaq	(%r11,%rax,4), %r10
	addq	$16, %r10
	shlq	$5, %r9
	xorl	%eax, %eax
	movdqa	.LCPI0_0(%rip), %xmm0
.Ltmp14:
	.p2align	4, 0x90
.LBB0_10:
	.loc	0 6 19
	movdqa	%xmm0, -16(%r10,%rax)
	movdqa	%xmm0, (%r10,%rax)
.Ltmp15:
	.loc	0 5 32
	addq	$32, %rax
	cmpq	%rax, %r9
	jne	.LBB0_10
.Ltmp16:
.LBB0_11:
	.loc	0 5 5 is_stmt 0
	cmpq	%r8, %rbx
	je	.LBB0_12
.Ltmp17:
	.p2align	4, 0x90
.LBB0_3:
	.loc	0 6 19 is_stmt 1
	movl	$1, (%r11,%rbx,4)
.Ltmp18:
	.loc	0 5 32
	addq	$1, %rbx
.Ltmp19:
	.loc	0 5 23 is_stmt 0
	cmpq	%rbx, %r8
.Ltmp20:
	.loc	0 5 5
	jne	.LBB0_3
.Ltmp21:
.LBB0_12:
	.loc	0 0 5
	leal	-7(%rcx), %eax
.Ltmp22:
	movl	%eax, %r9d
.Ltmp23:
	.loc	0 10 23 is_stmt 1
	cmpl	$8, %ecx
.Ltmp24:
	.loc	0 10 5 is_stmt 0
	jl	.LBB0_13
.Ltmp25:
	.loc	0 0 5
	xorl	%eax, %eax
	movq	%rdi, %r8
	movq	%rsi, %r10
.Ltmp26:
	.p2align	4, 0x90
.LBB0_15:
	.loc	0 12 29 is_stmt 1
	movdqu	(%rdi,%rax,8), %xmm0
	.loc	0 12 45 is_stmt 0
	movdqu	(%rsi,%rax,8), %xmm1
	.loc	0 12 29
	movdqa	%xmm1, %xmm2
	pcmpgtd	%xmm0, %xmm2
	pand	%xmm2, %xmm0
	pandn	%xmm1, %xmm2
	por	%xmm0, %xmm2
	.loc	0 12 27
	movdqa	%xmm2, (%r11,%rax,4)
.Ltmp27:
	.loc	0 12 29
	movdqu	16(%rdi,%rax,8), %xmm0
	.loc	0 12 45
	movdqu	16(%rsi,%rax,8), %xmm1
	.loc	0 12 29
	movdqa	%xmm1, %xmm2
	pcmpgtd	%xmm0, %xmm2
	pand	%xmm2, %xmm0
	pandn	%xmm1, %xmm2
	por	%xmm0, %xmm2
	.loc	0 12 27
	movdqa	%xmm2, 16(%r11,%rax,4)
.Ltmp28:
	.loc	0 14 16 is_stmt 1
	addq	$32, %r8
.Ltmp29:
	.loc	0 15 16
	addq	$32, %r10
.Ltmp30:
	.loc	0 10 44
	addq	$8, %rax
.Ltmp31:
	.loc	0 10 23 is_stmt 0
	cmpq	%r9, %rax
.Ltmp32:
	.loc	0 10 5
	jb	.LBB0_15
	jmp	.LBB0_16
.Ltmp33:
.LBB0_13:
	.loc	0 0 5
	movq	%rsi, %r10
	movq	%rdi, %r8
.Ltmp34:
.LBB0_16:
	.loc	0 18 24 is_stmt 1
	leal	7(%rcx), %eax
	testl	%ecx, %ecx
	cmovnsl	%ecx, %eax
	andl	$-8, %eax
.Ltmp35:
	.loc	0 18 42 is_stmt 0
	cmpl	%ecx, %eax
.Ltmp36:
	.loc	0 18 5
	jge	.LBB0_17
.Ltmp37:
	movslq	%eax, %rdi
.Ltmp38:
	.loc	0 18 42
	movslq	%ecx, %r13
.Ltmp39:
	.loc	0 18 5
	movq	%r13, %rsi
	subq	%rdi, %rsi
	cmpq	$8, %rsi
	jae	.LBB0_19
.Ltmp40:
.LBB0_29:
	movl	%ecx, %ebx
	subl	%edi, %ebx
	movq	%rdi, %rsi
	notq	%rsi
	testb	$1, %bl
	je	.LBB0_31
.Ltmp41:
	.loc	0 19 21 is_stmt 1
	movl	(%r8,%rdi,4), %r14d
	.loc	0 19 33 is_stmt 0
	movl	(%r10,%rdi,4), %ebx
	.loc	0 19 31
	cmpl	%ebx, %r14d
	.loc	0 19 21
	cmovll	%r14d, %ebx
	.loc	0 19 19
	movl	%ebx, (%r11,%rdi,4)
.Ltmp42:
	.loc	0 18 51 is_stmt 1
	addq	$1, %rdi
.Ltmp43:
.LBB0_31:
	.loc	0 18 5 is_stmt 0
	addq	%r13, %rsi
	je	.LBB0_32
.Ltmp44:
	.p2align	4, 0x90
.LBB0_42:
	.loc	0 19 21 is_stmt 1
	movl	(%r8,%rdi,4), %esi
	.loc	0 19 33 is_stmt 0
	movl	(%r10,%rdi,4), %ebx
	.loc	0 19 31
	cmpl	%ebx, %esi
	.loc	0 19 21
	cmovll	%esi, %ebx
	.loc	0 19 19
	movl	%ebx, (%r11,%rdi,4)
.Ltmp45:
	.loc	0 19 21
	movl	4(%r8,%rdi,4), %esi
	.loc	0 19 33
	movl	4(%r10,%rdi,4), %ebx
	.loc	0 19 31
	cmpl	%ebx, %esi
	.loc	0 19 21
	cmovll	%esi, %ebx
	.loc	0 19 19
	movl	%ebx, 4(%r11,%rdi,4)
.Ltmp46:
	.loc	0 18 51 is_stmt 1
	addq	$2, %rdi
.Ltmp47:
	.loc	0 18 42 is_stmt 0
	cmpq	%rdi, %r13
.Ltmp48:
	.loc	0 18 5
	jne	.LBB0_42
	jmp	.LBB0_32
.Ltmp49:
.LBB0_17:
	.loc	0 0 5
	movslq	%ecx, %r13
.Ltmp50:
.LBB0_32:
	.loc	0 22 12 is_stmt 1
	leaq	(,%r13,4), %rsi
	subq	%rsi, %r8
.Ltmp51:
	.loc	0 10 23
	cmpl	$8, %ecx
.Ltmp52:
	.loc	0 23 5
	jl	.LBB0_36
.Ltmp53:
	.loc	0 0 5 is_stmt 0
	xorl	%esi, %esi
	xorl	%edi, %edi
.Ltmp54:
	.p2align	4, 0x90
.LBB0_34:
	.loc	0 25 29 is_stmt 1
	movl	(%r8,%rdi,8), %ebx
	.loc	0 25 43 is_stmt 0
	subl	(%r11,%rdi,8), %ebx
	.loc	0 25 27
	movl	%ebx, (%rdx,%rdi,4)
.Ltmp55:
	.loc	0 25 29
	movl	4(%r8,%rdi,8), %ebx
	.loc	0 25 43
	subl	4(%r11,%rdi,8), %ebx
	.loc	0 25 27
	movl	%ebx, 4(%rdx,%rdi,4)
.Ltmp56:
	.loc	0 25 29
	movl	8(%r8,%rdi,8), %ebx
	.loc	0 25 43
	subl	8(%r11,%rdi,8), %ebx
	.loc	0 25 27
	movl	%ebx, 8(%rdx,%rdi,4)
.Ltmp57:
	.loc	0 25 29
	movl	12(%r8,%rdi,8), %ebx
	.loc	0 25 43
	subl	12(%r11,%rdi,8), %ebx
	.loc	0 25 27
	movl	%ebx, 12(%rdx,%rdi,4)
.Ltmp58:
	.loc	0 25 29
	movl	16(%r8,%rdi,8), %ebx
	.loc	0 25 43
	subl	16(%r11,%rdi,8), %ebx
	.loc	0 25 27
	movl	%ebx, 16(%rdx,%rdi,4)
.Ltmp59:
	.loc	0 25 29
	movl	20(%r8,%rdi,8), %ebx
	.loc	0 25 43
	subl	20(%r11,%rdi,8), %ebx
	.loc	0 25 27
	movl	%ebx, 20(%rdx,%rdi,4)
.Ltmp60:
	.loc	0 25 29
	movl	24(%r8,%rdi,8), %ebx
	.loc	0 25 43
	subl	24(%r11,%rdi,8), %ebx
	.loc	0 25 27
	movl	%ebx, 24(%rdx,%rdi,4)
.Ltmp61:
	.loc	0 25 29
	movl	28(%r8,%rdi,8), %ebx
	.loc	0 25 43
	subl	28(%r11,%rdi,8), %ebx
	.loc	0 25 27
	movl	%ebx, 28(%rdx,%rdi,4)
.Ltmp62:
	.loc	0 23 44 is_stmt 1
	addq	$8, %rdi
.Ltmp63:
	.loc	0 23 23 is_stmt 0
	addq	$32, %rsi
.Ltmp64:
	cmpq	%r9, %rdi
.Ltmp65:
	.loc	0 23 5
	jb	.LBB0_34
.Ltmp66:
	.loc	0 31 5 is_stmt 1
	addq	%rsi, %r8
	addq	%rsi, %r11
.Ltmp67:
.LBB0_36:
	.loc	0 18 42
	cmpl	%ecx, %eax
.Ltmp68:
	.loc	0 31 5
	jge	.LBB0_53
.Ltmp69:
	.loc	0 0 5 is_stmt 0
	movslq	%eax, %rcx
.Ltmp70:
	.loc	0 31 5
	movq	%r13, %r14
	subq	%rcx, %r14
	cmpq	$8, %r14
	jae	.LBB0_38
.Ltmp71:
.LBB0_49:
	movl	%r13d, %esi
	subl	%ecx, %esi
	movq	%rcx, %rax
	notq	%rax
	addq	%r13, %rax
	andq	$3, %rsi
	je	.LBB0_51
.Ltmp72:
	.p2align	4, 0x90
.LBB0_50:
	.loc	0 32 21 is_stmt 1
	movl	(%r8,%rcx,4), %edi
	.loc	0 32 31 is_stmt 0
	subl	(%r11,%rcx,4), %edi
	.loc	0 32 19
	movl	%edi, (%rdx,%rcx,4)
.Ltmp73:
	.loc	0 31 51 is_stmt 1
	addq	$1, %rcx
.Ltmp74:
	.loc	0 31 5 is_stmt 0
	addq	$-1, %rsi
	jne	.LBB0_50
.Ltmp75:
.LBB0_51:
	cmpq	$3, %rax
	jb	.LBB0_53
.Ltmp76:
	.p2align	4, 0x90
.LBB0_52:
	.loc	0 32 21 is_stmt 1
	movl	(%r8,%rcx,4), %eax
	.loc	0 32 31 is_stmt 0
	subl	(%r11,%rcx,4), %eax
	.loc	0 32 19
	movl	%eax, (%rdx,%rcx,4)
.Ltmp77:
	.loc	0 32 21
	movl	4(%r8,%rcx,4), %eax
	.loc	0 32 31
	subl	4(%r11,%rcx,4), %eax
	.loc	0 32 19
	movl	%eax, 4(%rdx,%rcx,4)
.Ltmp78:
	.loc	0 32 21
	movl	8(%r8,%rcx,4), %eax
	.loc	0 32 31
	subl	8(%r11,%rcx,4), %eax
	.loc	0 32 19
	movl	%eax, 8(%rdx,%rcx,4)
.Ltmp79:
	.loc	0 32 21
	movl	12(%r8,%rcx,4), %eax
	.loc	0 32 31
	subl	12(%r11,%rcx,4), %eax
	.loc	0 32 19
	movl	%eax, 12(%rdx,%rcx,4)
.Ltmp80:
	.loc	0 31 51 is_stmt 1
	addq	$4, %rcx
.Ltmp81:
	.loc	0 31 42 is_stmt 0
	cmpq	%rcx, %r13
.Ltmp82:
	.loc	0 31 5
	jne	.LBB0_52
	jmp	.LBB0_53
.Ltmp83:
.LBB0_19:
	.loc	0 0 5
	movq	%rsi, -56(%rbp)
.Ltmp84:
	.loc	0 18 5 is_stmt 1
	leaq	(%r11,%rdi,4), %rsi
	leaq	(%r11,%r13,4), %r14
	leaq	(%r8,%rdi,4), %r12
	leaq	(%r8,%r13,4), %r15
	leaq	(%r10,%rdi,4), %rbx
	movq	%rbx, -48(%rbp)
	leaq	(%r10,%r13,4), %rbx
	cmpq	%r15, %rsi
	setb	%r15b
	cmpq	%r14, %r12
	setb	%r12b
	cmpq	%rbx, %rsi
	setb	%bl
	cmpq	%r14, -48(%rbp)
	setb	%sil
	testb	%r12b, %r15b
	jne	.LBB0_29
.Ltmp85:
	andb	%sil, %bl
	jne	.LBB0_29
.Ltmp86:
	.loc	0 0 5 is_stmt 0
	movq	-56(%rbp), %rbx
	.loc	0 18 5
	andq	$-8, %rbx
	leaq	-8(%rbx), %r14
	movq	%r14, %rsi
	shrq	$3, %rsi
	addq	$1, %rsi
	testq	%r14, %r14
	movq	%rbx, -48(%rbp)
	movq	%rsi, -64(%rbp)
	je	.LBB0_22
.Ltmp87:
	andq	$-2, %rsi
	leaq	(%r11,%rdi,4), %r14
	addq	$48, %r14
	leaq	(%r10,%rdi,4), %r12
	addq	$48, %r12
	leaq	(%r8,%rdi,4), %r15
	addq	$48, %r15
	xorl	%ebx, %ebx
.Ltmp88:
	.p2align	4, 0x90
.LBB0_24:
	.loc	0 19 21 is_stmt 1
	movdqu	-48(%r15,%rbx,4), %xmm0
	movdqu	-32(%r15,%rbx,4), %xmm1
	.loc	0 19 33 is_stmt 0
	movdqu	-48(%r12,%rbx,4), %xmm2
	movdqu	-32(%r12,%rbx,4), %xmm3
	.loc	0 19 21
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
	.loc	0 19 19
	movdqa	%xmm4, -48(%r14,%rbx,4)
	movdqa	%xmm0, -32(%r14,%rbx,4)
	.loc	0 19 21
	movdqu	-16(%r15,%rbx,4), %xmm0
	movdqu	(%r15,%rbx,4), %xmm1
	.loc	0 19 33
	movdqu	-16(%r12,%rbx,4), %xmm2
	movdqu	(%r12,%rbx,4), %xmm3
	.loc	0 19 21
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
	.loc	0 19 19
	movdqa	%xmm4, -16(%r14,%rbx,4)
	movdqa	%xmm0, (%r14,%rbx,4)
	addq	$16, %rbx
	addq	$-2, %rsi
	jne	.LBB0_24
.Ltmp89:
	.loc	0 0 19
	testb	$1, -64(%rbp)
	je	.LBB0_27
.Ltmp90:
.LBB0_26:
	addq	%rdi, %rbx
	.loc	0 19 21
	movdqu	(%r8,%rbx,4), %xmm0
	movdqu	16(%r8,%rbx,4), %xmm1
	.loc	0 19 33
	movdqu	(%r10,%rbx,4), %xmm2
	movdqu	16(%r10,%rbx,4), %xmm3
	.loc	0 19 21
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
	.loc	0 19 19
	movdqa	%xmm4, (%r11,%rbx,4)
	movdqa	%xmm0, 16(%r11,%rbx,4)
.Ltmp91:
.LBB0_27:
	.loc	0 0 19
	movq	-48(%rbp), %rsi
	.loc	0 18 5 is_stmt 1
	cmpq	%rsi, -56(%rbp)
	je	.LBB0_32
.Ltmp92:
	.loc	0 0 5 is_stmt 0
	addq	%rsi, %rdi
	jmp	.LBB0_29
.Ltmp93:
.LBB0_38:
	.loc	0 31 5 is_stmt 1
	leaq	(%rdx,%rcx,4), %rax
.Ltmp94:
	leaq	(%rdx,%r13,4), %rsi
	leaq	(%r8,%rcx,4), %r10
	leaq	(%r8,%r13,4), %rbx
	leaq	(%r11,%rcx,4), %r9
	leaq	(%r11,%r13,4), %rdi
	cmpq	%rbx, %rax
	setb	%r15b
	cmpq	%rsi, %r10
	setb	%bl
	cmpq	%rdi, %rax
	setb	%al
	cmpq	%rsi, %r9
	setb	%sil
	testb	%bl, %r15b
	jne	.LBB0_49
.Ltmp95:
	andb	%sil, %al
	jne	.LBB0_49
.Ltmp96:
	movq	%r14, %r9
	andq	$-8, %r9
	leaq	-8(%r9), %rax
	movq	%rax, %r10
	shrq	$3, %r10
	addq	$1, %r10
	testq	%rax, %rax
	je	.LBB0_41
.Ltmp97:
	movq	%r10, %rax
	andq	$-2, %rax
	leaq	(%rdx,%rcx,4), %r15
	addq	$48, %r15
	leaq	(%r11,%rcx,4), %rdi
	addq	$48, %rdi
	leaq	(%r8,%rcx,4), %rbx
	addq	$48, %rbx
	xorl	%esi, %esi
.Ltmp98:
	.p2align	4, 0x90
.LBB0_44:
	.loc	0 32 21
	movdqu	-48(%rbx,%rsi,4), %xmm0
	movdqu	-32(%rbx,%rsi,4), %xmm1
	.loc	0 32 33 is_stmt 0
	movdqu	-48(%rdi,%rsi,4), %xmm2
	.loc	0 32 31
	psubd	%xmm2, %xmm0
	.loc	0 32 33
	movdqu	-32(%rdi,%rsi,4), %xmm2
	.loc	0 32 31
	psubd	%xmm2, %xmm1
	.loc	0 32 19
	movdqu	%xmm0, -48(%r15,%rsi,4)
	movdqu	%xmm1, -32(%r15,%rsi,4)
	.loc	0 32 21
	movdqu	-16(%rbx,%rsi,4), %xmm0
	movdqu	(%rbx,%rsi,4), %xmm1
	.loc	0 32 33
	movdqu	-16(%rdi,%rsi,4), %xmm2
	.loc	0 32 31
	psubd	%xmm2, %xmm0
	.loc	0 32 33
	movdqu	(%rdi,%rsi,4), %xmm2
	.loc	0 32 31
	psubd	%xmm2, %xmm1
	.loc	0 32 19
	movdqu	%xmm0, -16(%r15,%rsi,4)
	movdqu	%xmm1, (%r15,%rsi,4)
	addq	$16, %rsi
	addq	$-2, %rax
	jne	.LBB0_44
.Ltmp99:
	.loc	0 0 19
	testb	$1, %r10b
	je	.LBB0_47
.Ltmp100:
.LBB0_46:
	addq	%rcx, %rsi
	.loc	0 32 21
	movdqu	(%r8,%rsi,4), %xmm0
	movdqu	16(%r8,%rsi,4), %xmm1
	.loc	0 32 33
	movdqu	(%r11,%rsi,4), %xmm2
	.loc	0 32 31
	psubd	%xmm2, %xmm0
	.loc	0 32 33
	movdqu	16(%r11,%rsi,4), %xmm2
	.loc	0 32 31
	psubd	%xmm2, %xmm1
	.loc	0 32 19
	movdqu	%xmm0, (%rdx,%rsi,4)
	movdqu	%xmm1, 16(%rdx,%rsi,4)
.Ltmp101:
.LBB0_47:
	.loc	0 31 5 is_stmt 1
	cmpq	%r9, %r14
	jne	.LBB0_48
.Ltmp102:
.LBB0_53:
	.loc	0 34 1
	leaq	-40(%rbp), %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	.cfi_def_cfa %rsp, 8
	retq
.Ltmp103:
.LBB0_48:
	.cfi_def_cfa %rbp, 16
	.loc	0 0 1 is_stmt 0
	addq	%r9, %rcx
	jmp	.LBB0_49
.Ltmp104:
.LBB0_22:
	xorl	%ebx, %ebx
	testb	$1, -64(%rbp)
	jne	.LBB0_26
	jmp	.LBB0_27
.Ltmp105:
.LBB0_41:
	xorl	%esi, %esi
	testb	$1, %r10b
	jne	.LBB0_46
	jmp	.LBB0_47
.Lfunc_end0:
	.size	min_so_far_subtracted, .Lfunc_end0-min_so_far_subtracted
	.cfi_endproc

	.section	.debug_loclists,"",@progbits
	.long	.Ldebug_list_header_end0-.Ldebug_list_header_start0
.Ldebug_list_header_start0:
	.short	5
	.byte	8
	.byte	0
	.long	11
.Lloclists_table_base0:
	.long	.Ldebug_loc0-.Lloclists_table_base0
	.long	.Ldebug_loc1-.Lloclists_table_base0
	.long	.Ldebug_loc2-.Lloclists_table_base0
	.long	.Ldebug_loc3-.Lloclists_table_base0
	.long	.Ldebug_loc4-.Lloclists_table_base0
	.long	.Ldebug_loc5-.Lloclists_table_base0
	.long	.Ldebug_loc6-.Lloclists_table_base0
	.long	.Ldebug_loc7-.Lloclists_table_base0
	.long	.Ldebug_loc8-.Lloclists_table_base0
	.long	.Ldebug_loc9-.Lloclists_table_base0
	.long	.Ldebug_loc10-.Lloclists_table_base0
.Ldebug_loc0:
	.byte	4
	.uleb128 .Lfunc_begin0-.Lfunc_begin0
	.uleb128 .Ltmp24-.Lfunc_begin0
	.byte	1
	.byte	85
	.byte	4
	.uleb128 .Ltmp26-.Lfunc_begin0
	.uleb128 .Ltmp33-.Lfunc_begin0
	.byte	1
	.byte	88
	.byte	4
	.uleb128 .Ltmp51-.Lfunc_begin0
	.uleb128 .Ltmp54-.Lfunc_begin0
	.byte	1
	.byte	88
	.byte	0
.Ldebug_loc1:
	.byte	4
	.uleb128 .Lfunc_begin0-.Lfunc_begin0
	.uleb128 .Ltmp24-.Lfunc_begin0
	.byte	1
	.byte	84
	.byte	4
	.uleb128 .Ltmp26-.Lfunc_begin0
	.uleb128 .Ltmp33-.Lfunc_begin0
	.byte	1
	.byte	90
	.byte	0
.Ldebug_loc2:
	.byte	4
	.uleb128 .Lfunc_begin0-.Lfunc_begin0
	.uleb128 .Ltmp70-.Lfunc_begin0
	.byte	1
	.byte	82
	.byte	4
	.uleb128 .Ltmp70-.Lfunc_begin0
	.uleb128 .Ltmp83-.Lfunc_begin0
	.byte	4
	.byte	163
	.byte	1
	.byte	82
	.byte	159
	.byte	4
	.uleb128 .Ltmp83-.Lfunc_begin0
	.uleb128 .Ltmp93-.Lfunc_begin0
	.byte	1
	.byte	82
	.byte	4
	.uleb128 .Ltmp93-.Lfunc_begin0
	.uleb128 .Ltmp104-.Lfunc_begin0
	.byte	4
	.byte	163
	.byte	1
	.byte	82
	.byte	159
	.byte	4
	.uleb128 .Ltmp104-.Lfunc_begin0
	.uleb128 .Ltmp105-.Lfunc_begin0
	.byte	1
	.byte	82
	.byte	4
	.uleb128 .Ltmp105-.Lfunc_begin0
	.uleb128 .Lfunc_end0-.Lfunc_begin0
	.byte	4
	.byte	163
	.byte	1
	.byte	82
	.byte	159
	.byte	0
.Ldebug_loc3:
	.byte	4
	.uleb128 .Ltmp3-.Lfunc_begin0
	.uleb128 .Ltmp6-.Lfunc_begin0
	.byte	1
	.byte	91
	.byte	4
	.uleb128 .Ltmp6-.Lfunc_begin0
	.uleb128 .Ltmp54-.Lfunc_begin0
	.byte	1
	.byte	87
	.byte	4
	.uleb128 .Ltmp54-.Lfunc_begin0
	.uleb128 .Ltmp62-.Lfunc_begin0
	.byte	12
	.byte	116
	.byte	0
	.byte	17
	.byte	32
	.byte	27
	.byte	17
	.byte	32
	.byte	30
	.byte	123
	.byte	0
	.byte	34
	.byte	159
	.byte	4
	.uleb128 .Ltmp62-.Lfunc_begin0
	.uleb128 .Ltmp64-.Lfunc_begin0
	.byte	15
	.byte	116
	.byte	0
	.byte	17
	.byte	32
	.byte	27
	.byte	17
	.byte	32
	.byte	30
	.byte	17
	.byte	32
	.byte	123
	.byte	0
	.byte	34
	.byte	34
	.byte	159
	.byte	4
	.uleb128 .Ltmp83-.Lfunc_begin0
	.uleb128 .Ltmp93-.Lfunc_begin0
	.byte	1
	.byte	87
	.byte	4
	.uleb128 .Ltmp104-.Lfunc_begin0
	.uleb128 .Ltmp105-.Lfunc_begin0
	.byte	1
	.byte	87
	.byte	0
.Ldebug_loc4:
	.byte	4
	.uleb128 .Ltmp4-.Lfunc_begin0
	.uleb128 .Ltmp17-.Lfunc_begin0
	.byte	3
	.byte	17
	.byte	0
	.byte	159
	.byte	4
	.uleb128 .Ltmp17-.Lfunc_begin0
	.uleb128 .Ltmp21-.Lfunc_begin0
	.byte	1
	.byte	83
	.byte	0
.Ldebug_loc5:
	.byte	4
	.uleb128 .Ltmp22-.Lfunc_begin0
	.uleb128 .Ltmp26-.Lfunc_begin0
	.byte	3
	.byte	17
	.byte	0
	.byte	159
	.byte	4
	.uleb128 .Ltmp26-.Lfunc_begin0
	.uleb128 .Ltmp33-.Lfunc_begin0
	.byte	1
	.byte	80
	.byte	0
.Ldebug_loc6:
	.byte	4
	.uleb128 .Ltmp26-.Lfunc_begin0
	.uleb128 .Ltmp27-.Lfunc_begin0
	.byte	3
	.byte	17
	.byte	3
	.byte	159
	.byte	4
	.uleb128 .Ltmp27-.Lfunc_begin0
	.uleb128 .Ltmp28-.Lfunc_begin0
	.byte	3
	.byte	17
	.byte	7
	.byte	159
	.byte	4
	.uleb128 .Ltmp28-.Lfunc_begin0
	.uleb128 .Ltmp33-.Lfunc_begin0
	.byte	3
	.byte	17
	.byte	8
	.byte	159
	.byte	0
.Ldebug_loc7:
	.byte	4
	.uleb128 .Ltmp35-.Lfunc_begin0
	.uleb128 .Ltmp41-.Lfunc_begin0
	.byte	1
	.byte	80
	.byte	4
	.uleb128 .Ltmp41-.Lfunc_begin0
	.uleb128 .Ltmp43-.Lfunc_begin0
	.byte	1
	.byte	85
	.byte	4
	.uleb128 .Ltmp44-.Lfunc_begin0
	.uleb128 .Ltmp45-.Lfunc_begin0
	.byte	1
	.byte	85
	.byte	4
	.uleb128 .Ltmp45-.Lfunc_begin0
	.uleb128 .Ltmp47-.Lfunc_begin0
	.byte	3
	.byte	117
	.byte	1
	.byte	159
	.byte	4
	.uleb128 .Ltmp47-.Lfunc_begin0
	.uleb128 .Ltmp49-.Lfunc_begin0
	.byte	1
	.byte	85
	.byte	4
	.uleb128 .Ltmp83-.Lfunc_begin0
	.uleb128 .Ltmp92-.Lfunc_begin0
	.byte	1
	.byte	80
	.byte	0
.Ldebug_loc8:
	.byte	4
	.uleb128 .Ltmp52-.Lfunc_begin0
	.uleb128 .Ltmp54-.Lfunc_begin0
	.byte	3
	.byte	17
	.byte	0
	.byte	159
	.byte	4
	.uleb128 .Ltmp54-.Lfunc_begin0
	.uleb128 .Ltmp66-.Lfunc_begin0
	.byte	1
	.byte	85
	.byte	0
.Ldebug_loc9:
	.byte	4
	.uleb128 .Ltmp54-.Lfunc_begin0
	.uleb128 .Ltmp55-.Lfunc_begin0
	.byte	3
	.byte	17
	.byte	0
	.byte	159
	.byte	4
	.uleb128 .Ltmp55-.Lfunc_begin0
	.uleb128 .Ltmp56-.Lfunc_begin0
	.byte	3
	.byte	17
	.byte	1
	.byte	159
	.byte	4
	.uleb128 .Ltmp56-.Lfunc_begin0
	.uleb128 .Ltmp57-.Lfunc_begin0
	.byte	3
	.byte	17
	.byte	2
	.byte	159
	.byte	4
	.uleb128 .Ltmp57-.Lfunc_begin0
	.uleb128 .Ltmp58-.Lfunc_begin0
	.byte	3
	.byte	17
	.byte	3
	.byte	159
	.byte	4
	.uleb128 .Ltmp58-.Lfunc_begin0
	.uleb128 .Ltmp59-.Lfunc_begin0
	.byte	3
	.byte	17
	.byte	4
	.byte	159
	.byte	4
	.uleb128 .Ltmp59-.Lfunc_begin0
	.uleb128 .Ltmp60-.Lfunc_begin0
	.byte	3
	.byte	17
	.byte	5
	.byte	159
	.byte	4
	.uleb128 .Ltmp60-.Lfunc_begin0
	.uleb128 .Ltmp61-.Lfunc_begin0
	.byte	3
	.byte	17
	.byte	6
	.byte	159
	.byte	4
	.uleb128 .Ltmp61-.Lfunc_begin0
	.uleb128 .Ltmp62-.Lfunc_begin0
	.byte	3
	.byte	17
	.byte	7
	.byte	159
	.byte	4
	.uleb128 .Ltmp62-.Lfunc_begin0
	.uleb128 .Ltmp66-.Lfunc_begin0
	.byte	3
	.byte	17
	.byte	8
	.byte	159
	.byte	0
.Ldebug_loc10:
	.byte	4
	.uleb128 .Ltmp68-.Lfunc_begin0
	.uleb128 .Ltmp71-.Lfunc_begin0
	.byte	1
	.byte	80
	.byte	4
	.uleb128 .Ltmp72-.Lfunc_begin0
	.uleb128 .Ltmp75-.Lfunc_begin0
	.byte	1
	.byte	82
	.byte	4
	.uleb128 .Ltmp76-.Lfunc_begin0
	.uleb128 .Ltmp77-.Lfunc_begin0
	.byte	1
	.byte	82
	.byte	4
	.uleb128 .Ltmp77-.Lfunc_begin0
	.uleb128 .Ltmp78-.Lfunc_begin0
	.byte	3
	.byte	114
	.byte	1
	.byte	159
	.byte	4
	.uleb128 .Ltmp78-.Lfunc_begin0
	.uleb128 .Ltmp79-.Lfunc_begin0
	.byte	3
	.byte	114
	.byte	2
	.byte	159
	.byte	4
	.uleb128 .Ltmp79-.Lfunc_begin0
	.uleb128 .Ltmp81-.Lfunc_begin0
	.byte	3
	.byte	114
	.byte	3
	.byte	159
	.byte	4
	.uleb128 .Ltmp81-.Lfunc_begin0
	.uleb128 .Ltmp83-.Lfunc_begin0
	.byte	1
	.byte	82
	.byte	4
	.uleb128 .Ltmp93-.Lfunc_begin0
	.uleb128 .Ltmp94-.Lfunc_begin0
	.byte	1
	.byte	80
	.byte	0
.Ldebug_list_header_end0:
	.section	.debug_abbrev,"",@progbits
	.byte	1
	.byte	17
	.byte	1
	.byte	37
	.byte	37
	.byte	19
	.byte	5
	.byte	3
	.byte	37
	.byte	114
	.byte	23
	.byte	16
	.byte	23
	.byte	27
	.byte	37
	.byte	17
	.byte	27
	.byte	18
	.byte	6
	.byte	115
	.byte	23
	.byte	116
	.byte	23
	.ascii	"\214\001"
	.byte	23
	.byte	0
	.byte	0
	.byte	2
	.byte	15
	.byte	0
	.byte	73
	.byte	19
	.byte	0
	.byte	0
	.byte	3
	.byte	36
	.byte	0
	.byte	3
	.byte	37
	.byte	62
	.byte	11
	.byte	11
	.byte	11
	.byte	0
	.byte	0
	.byte	4
	.byte	46
	.byte	1
	.byte	17
	.byte	27
	.byte	18
	.byte	6
	.byte	64
	.byte	24
	.byte	122
	.byte	25
	.byte	3
	.byte	37
	.byte	58
	.byte	11
	.byte	59
	.byte	11
	.byte	39
	.byte	25
	.byte	63
	.byte	25
	.byte	0
	.byte	0
	.byte	5
	.byte	5
	.byte	0
	.byte	2
	.byte	34
	.byte	3
	.byte	37
	.byte	58
	.byte	11
	.byte	59
	.byte	11
	.byte	73
	.byte	19
	.byte	0
	.byte	0
	.byte	6
	.byte	5
	.byte	0
	.byte	2
	.byte	24
	.byte	3
	.byte	37
	.byte	58
	.byte	11
	.byte	59
	.byte	11
	.byte	73
	.byte	19
	.byte	0
	.byte	0
	.byte	7
	.byte	52
	.byte	0
	.byte	2
	.byte	34
	.byte	3
	.byte	37
	.byte	58
	.byte	11
	.byte	59
	.byte	11
	.byte	73
	.byte	19
	.byte	0
	.byte	0
	.byte	8
	.byte	52
	.byte	0
	.byte	3
	.byte	37
	.byte	58
	.byte	11
	.byte	59
	.byte	11
	.byte	73
	.byte	19
	.byte	0
	.byte	0
	.byte	9
	.byte	11
	.byte	1
	.byte	17
	.byte	27
	.byte	18
	.byte	6
	.byte	0
	.byte	0
	.byte	10
	.byte	11
	.byte	1
	.byte	85
	.byte	35
	.byte	0
	.byte	0
	.byte	0
	.section	.debug_info,"",@progbits
.Lcu_begin0:
	.long	.Ldebug_info_end0-.Ldebug_info_start0
.Ldebug_info_start0:
	.short	5
	.byte	1
	.byte	8
	.long	.debug_abbrev
	.byte	1
	.byte	0
	.short	12
	.byte	1
	.long	.Lstr_offsets_base0
	.long	.Lline_table_start0
	.byte	2
	.byte	0
	.long	.Lfunc_end0-.Lfunc_begin0
	.long	.Laddr_table_base0
	.long	.Lrnglists_table_base0
	.long	.Lloclists_table_base0
	.byte	2
	.long	48
	.byte	3
	.byte	3
	.byte	5
	.byte	4
	.byte	4
	.byte	0
	.long	.Lfunc_end0-.Lfunc_begin0
	.byte	1
	.byte	86

	.byte	4
	.byte	0
	.byte	1


	.byte	5
	.byte	0
	.byte	5
	.byte	0
	.byte	1
	.long	43
	.byte	5
	.byte	1
	.byte	6
	.byte	0
	.byte	1
	.long	43
	.byte	6
	.byte	1
	.byte	81
	.byte	7
	.byte	0
	.byte	1
	.long	43
	.byte	5
	.byte	2
	.byte	8
	.byte	0
	.byte	1
	.long	48
	.byte	7
	.byte	3
	.byte	9
	.byte	0
	.byte	4
	.long	43
	.byte	8
	.byte	12
	.byte	0
	.byte	9
	.long	48
	.byte	9
	.byte	1
	.long	.Ltmp21-.Ltmp4
	.byte	7
	.byte	4
	.byte	10
	.byte	0
	.byte	5
	.long	48
	.byte	0
	.byte	10
	.byte	0
	.byte	7
	.byte	5
	.byte	10
	.byte	0
	.byte	10
	.long	48
	.byte	9
	.byte	2
	.long	.Ltmp28-.Ltmp26
	.byte	7
	.byte	6
	.byte	11
	.byte	0
	.byte	11
	.long	48
	.byte	0
	.byte	0
	.byte	10
	.byte	1
	.byte	7
	.byte	7
	.byte	10
	.byte	0
	.byte	18
	.long	48
	.byte	0
	.byte	9
	.byte	3
	.long	.Ltmp66-.Ltmp52
	.byte	7
	.byte	8
	.byte	10
	.byte	0
	.byte	23
	.long	48
	.byte	9
	.byte	4
	.long	.Ltmp62-.Ltmp54
	.byte	7
	.byte	9
	.byte	11
	.byte	0
	.byte	24
	.long	48
	.byte	0
	.byte	0
	.byte	10
	.byte	2
	.byte	7
	.byte	10
	.byte	10
	.byte	0
	.byte	31
	.long	48
	.byte	0
	.byte	0
	.byte	0
.Ldebug_info_end0:
	.section	.debug_rnglists,"",@progbits
	.long	.Ldebug_list_header_end1-.Ldebug_list_header_start1
.Ldebug_list_header_start1:
	.short	5
	.byte	8
	.byte	0
	.long	3
.Lrnglists_table_base0:
	.long	.Ldebug_ranges0-.Lrnglists_table_base0
	.long	.Ldebug_ranges1-.Lrnglists_table_base0
	.long	.Ldebug_ranges2-.Lrnglists_table_base0
.Ldebug_ranges0:
	.byte	4
	.uleb128 .Ltmp23-.Lfunc_begin0
	.uleb128 .Ltmp33-.Lfunc_begin0
	.byte	4
	.uleb128 .Ltmp51-.Lfunc_begin0
	.uleb128 .Ltmp52-.Lfunc_begin0
	.byte	0
.Ldebug_ranges1:
	.byte	4
	.uleb128 .Ltmp34-.Lfunc_begin0
	.uleb128 .Ltmp49-.Lfunc_begin0
	.byte	4
	.uleb128 .Ltmp67-.Lfunc_begin0
	.uleb128 .Ltmp68-.Lfunc_begin0
	.byte	4
	.uleb128 .Ltmp84-.Lfunc_begin0
	.uleb128 .Ltmp92-.Lfunc_begin0
	.byte	0
.Ldebug_ranges2:
	.byte	4
	.uleb128 .Ltmp66-.Lfunc_begin0
	.uleb128 .Ltmp67-.Lfunc_begin0
	.byte	4
	.uleb128 .Ltmp68-.Lfunc_begin0
	.uleb128 .Ltmp83-.Lfunc_begin0
	.byte	4
	.uleb128 .Ltmp93-.Lfunc_begin0
	.uleb128 .Ltmp102-.Lfunc_begin0
	.byte	0
.Ldebug_list_header_end1:
	.section	.debug_str_offsets,"",@progbits
	.long	56
	.short	5
	.short	0
.Lstr_offsets_base0:
	.section	.debug_str,"MS",@progbits,1
.Linfo_string0:
	.asciz	"Ubuntu clang version 14.0.0-1ubuntu1.1"
.Linfo_string1:
	.asciz	".tmp/min_so_far_subtracted/kernel_8.c"
.Linfo_string2:
	.asciz	"/home/jun/work/super/trusted_lift/scripts"
.Linfo_string3:
	.asciz	"int"
.Linfo_string4:
	.asciz	"min_so_far_subtracted"
.Linfo_string5:
	.asciz	"input1"
.Linfo_string6:
	.asciz	"input2"
.Linfo_string7:
	.asciz	"output"
.Linfo_string8:
	.asciz	"size"
.Linfo_string9:
	.asciz	"buffer"
.Linfo_string10:
	.asciz	"i"
.Linfo_string11:
	.asciz	"j"
.Linfo_string12:
	.asciz	"step"
	.section	.debug_str_offsets,"",@progbits
	.long	.Linfo_string0
	.long	.Linfo_string1
	.long	.Linfo_string2
	.long	.Linfo_string3
	.long	.Linfo_string4
	.long	.Linfo_string5
	.long	.Linfo_string6
	.long	.Linfo_string7
	.long	.Linfo_string8
	.long	.Linfo_string9
	.long	.Linfo_string10
	.long	.Linfo_string11
	.long	.Linfo_string12
	.section	.debug_addr,"",@progbits
	.long	.Ldebug_addr_end0-.Ldebug_addr_start0
.Ldebug_addr_start0:
	.short	5
	.byte	8
	.byte	0
.Laddr_table_base0:
	.quad	.Lfunc_begin0
	.quad	.Ltmp4
	.quad	.Ltmp26
	.quad	.Ltmp52
	.quad	.Ltmp54
.Ldebug_addr_end0:
	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.section	.debug_line,"",@progbits
.Lline_table_start0:
