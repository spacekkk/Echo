	.text
	.file	"kernel_4.c"
	.globl	sum_abs
	.p2align	4, 0x90
	.type	sum_abs,@function
sum_abs:
.Lfunc_begin0:
	.file	0 "/home/jun/work/super/trusted_lift/scripts" ".tmp/sum_abs/kernel_4.c" md5 0xbbc57170b1a796fbc3a46378121fac15
	.loc	0 1 0
	.cfi_startproc
	pushq	%r14
	.cfi_def_cfa_offset 16
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset %rbx, -24
	.cfi_offset %r14, -16
	.loc	0 2 11 prologue_end
	testl	%esi, %esi
.Ltmp0:
	.loc	0 2 9 is_stmt 0
	jle	.LBB0_1
.Ltmp1:
	.loc	0 8 19 is_stmt 1
	cmpl	$8, %esi
.Ltmp2:
	.loc	0 8 5 is_stmt 0
	jae	.LBB0_4
.Ltmp3:
	.loc	0 0 5
	xorl	%eax, %eax
	xorl	%r14d, %r14d
	jmp	.LBB0_10
.Ltmp4:
.LBB0_1:
	xorl	%eax, %eax
	jmp	.LBB0_21
.Ltmp5:
.LBB0_4:
	movl	%esi, %r10d
	andl	$-8, %r10d
	.loc	0 8 5
	cmpq	$9, %r10
	movl	$8, %r8d
	cmovaeq	%r10, %r8
	addq	$-1, %r8
	cmpq	$56, %r8
	jae	.LBB0_7
.Ltmp6:
	.loc	0 0 5
	xorl	%r14d, %r14d
	xorl	%eax, %eax
	jmp	.LBB0_6
.Ltmp7:
.LBB0_7:
	.loc	0 8 5
	shrq	$3, %r8
	addq	$1, %r8
	movq	%r8, %r9
	andq	$-8, %r9
	leaq	(,%r9,8), %r14
	leaq	252(%rdi), %rax
	pxor	%xmm0, %xmm0
	movq	%r9, %rdx
	pxor	%xmm1, %xmm1
.Ltmp8:
	.p2align	4, 0x90
.LBB0_8:
	.loc	0 9 20 is_stmt 1
	movd	-156(%rax), %xmm2
	movd	-188(%rax), %xmm3
	punpckldq	%xmm2, %xmm3
	movd	-220(%rax), %xmm4
	movd	-252(%rax), %xmm2
	punpckldq	%xmm4, %xmm2
	punpcklqdq	%xmm3, %xmm2
	movd	-28(%rax), %xmm3
	movd	-60(%rax), %xmm4
	punpckldq	%xmm3, %xmm4
	movd	-92(%rax), %xmm5
	movd	-124(%rax), %xmm3
	punpckldq	%xmm5, %xmm3
	punpcklqdq	%xmm4, %xmm3
	movdqa	%xmm2, %xmm4
	psrad	$31, %xmm4
	paddd	%xmm4, %xmm2
	pxor	%xmm4, %xmm2
	.loc	0 9 13 is_stmt 0
	paddd	%xmm0, %xmm2
	movdqa	%xmm3, %xmm0
	psrad	$31, %xmm0
	paddd	%xmm0, %xmm3
	pxor	%xmm0, %xmm3
	paddd	%xmm1, %xmm3
	.loc	0 10 20 is_stmt 1
	movd	-152(%rax), %xmm0
	movd	-184(%rax), %xmm1
	punpckldq	%xmm0, %xmm1
	movd	-216(%rax), %xmm0
	movd	-248(%rax), %xmm4
	punpckldq	%xmm0, %xmm4
	punpcklqdq	%xmm1, %xmm4
	movd	-24(%rax), %xmm0
	movd	-56(%rax), %xmm1
	punpckldq	%xmm0, %xmm1
	movd	-88(%rax), %xmm0
	movd	-120(%rax), %xmm5
	punpckldq	%xmm0, %xmm5
	punpcklqdq	%xmm1, %xmm5
	movdqa	%xmm4, %xmm0
	psrad	$31, %xmm0
	paddd	%xmm0, %xmm4
	pxor	%xmm0, %xmm4
	movdqa	%xmm5, %xmm0
	psrad	$31, %xmm0
	paddd	%xmm0, %xmm5
	pxor	%xmm0, %xmm5
	.loc	0 11 20
	movd	-148(%rax), %xmm0
	movd	-180(%rax), %xmm1
	punpckldq	%xmm0, %xmm1
	movd	-212(%rax), %xmm6
	movd	-244(%rax), %xmm0
	punpckldq	%xmm6, %xmm0
	punpcklqdq	%xmm1, %xmm0
	movd	-20(%rax), %xmm1
	movd	-52(%rax), %xmm6
	punpckldq	%xmm1, %xmm6
	movd	-84(%rax), %xmm7
	movd	-116(%rax), %xmm1
	punpckldq	%xmm7, %xmm1
	punpcklqdq	%xmm6, %xmm1
	movdqa	%xmm0, %xmm6
	psrad	$31, %xmm6
	paddd	%xmm6, %xmm0
	pxor	%xmm6, %xmm0
	.loc	0 10 13
	paddd	%xmm4, %xmm0
	.loc	0 11 13
	paddd	%xmm2, %xmm0
	movdqa	%xmm1, %xmm2
	psrad	$31, %xmm2
	paddd	%xmm2, %xmm1
	pxor	%xmm2, %xmm1
	.loc	0 10 13
	paddd	%xmm5, %xmm1
	.loc	0 11 13
	paddd	%xmm3, %xmm1
	.loc	0 12 20
	movd	-144(%rax), %xmm2
	movd	-176(%rax), %xmm3
	punpckldq	%xmm2, %xmm3
	movd	-208(%rax), %xmm4
	movd	-240(%rax), %xmm2
	punpckldq	%xmm4, %xmm2
	punpcklqdq	%xmm3, %xmm2
	movd	-16(%rax), %xmm3
	movd	-48(%rax), %xmm4
	punpckldq	%xmm3, %xmm4
	movd	-80(%rax), %xmm5
	movd	-112(%rax), %xmm3
	punpckldq	%xmm5, %xmm3
	punpcklqdq	%xmm4, %xmm3
	movdqa	%xmm2, %xmm4
	psrad	$31, %xmm4
	paddd	%xmm4, %xmm2
	pxor	%xmm4, %xmm2
	movdqa	%xmm3, %xmm4
	psrad	$31, %xmm4
	paddd	%xmm4, %xmm3
	pxor	%xmm4, %xmm3
	.loc	0 13 20
	movd	-140(%rax), %xmm4
	movd	-172(%rax), %xmm5
	punpckldq	%xmm4, %xmm5
	movd	-204(%rax), %xmm6
	movd	-236(%rax), %xmm4
	punpckldq	%xmm6, %xmm4
	punpcklqdq	%xmm5, %xmm4
	movd	-12(%rax), %xmm5
	movd	-44(%rax), %xmm6
	punpckldq	%xmm5, %xmm6
	movd	-76(%rax), %xmm7
	movd	-108(%rax), %xmm5
	punpckldq	%xmm7, %xmm5
	punpcklqdq	%xmm6, %xmm5
	movdqa	%xmm4, %xmm6
	psrad	$31, %xmm6
	paddd	%xmm6, %xmm4
	pxor	%xmm6, %xmm4
	.loc	0 12 13
	paddd	%xmm2, %xmm4
	movdqa	%xmm5, %xmm2
	psrad	$31, %xmm2
	paddd	%xmm2, %xmm5
	pxor	%xmm2, %xmm5
	paddd	%xmm3, %xmm5
	.loc	0 14 20
	movd	-136(%rax), %xmm2
	movd	-168(%rax), %xmm3
	punpckldq	%xmm2, %xmm3
	movd	-200(%rax), %xmm6
	movd	-232(%rax), %xmm2
	punpckldq	%xmm6, %xmm2
	punpcklqdq	%xmm3, %xmm2
	movd	-8(%rax), %xmm3
	movd	-40(%rax), %xmm6
	punpckldq	%xmm3, %xmm6
	movd	-72(%rax), %xmm7
	movd	-104(%rax), %xmm3
	punpckldq	%xmm7, %xmm3
	punpcklqdq	%xmm6, %xmm3
	movdqa	%xmm2, %xmm6
	psrad	$31, %xmm6
	paddd	%xmm6, %xmm2
	pxor	%xmm6, %xmm2
	.loc	0 13 13
	paddd	%xmm4, %xmm2
	.loc	0 14 13
	paddd	%xmm0, %xmm2
	movdqa	%xmm3, %xmm0
	psrad	$31, %xmm0
	paddd	%xmm0, %xmm3
	pxor	%xmm0, %xmm3
	.loc	0 13 13
	paddd	%xmm5, %xmm3
	.loc	0 14 13
	paddd	%xmm1, %xmm3
	.loc	0 15 20
	movd	-132(%rax), %xmm0
	movd	-164(%rax), %xmm1
	punpckldq	%xmm0, %xmm1
	movd	-196(%rax), %xmm0
	movd	-228(%rax), %xmm4
	punpckldq	%xmm0, %xmm4
	punpcklqdq	%xmm1, %xmm4
	movd	-4(%rax), %xmm0
	movd	-36(%rax), %xmm1
	punpckldq	%xmm0, %xmm1
	movd	-68(%rax), %xmm0
	movd	-100(%rax), %xmm5
	punpckldq	%xmm0, %xmm5
	punpcklqdq	%xmm1, %xmm5
	movdqa	%xmm4, %xmm0
	psrad	$31, %xmm0
	paddd	%xmm0, %xmm4
	pxor	%xmm0, %xmm4
	movdqa	%xmm5, %xmm0
	psrad	$31, %xmm0
	paddd	%xmm0, %xmm5
	pxor	%xmm0, %xmm5
	.loc	0 16 20
	movd	-128(%rax), %xmm0
	movd	-160(%rax), %xmm1
	punpckldq	%xmm0, %xmm1
	movd	-192(%rax), %xmm6
	movd	-224(%rax), %xmm0
	punpckldq	%xmm6, %xmm0
	punpcklqdq	%xmm1, %xmm0
	movd	(%rax), %xmm1
	movd	-32(%rax), %xmm6
	punpckldq	%xmm1, %xmm6
	movd	-64(%rax), %xmm7
	movd	-96(%rax), %xmm1
	punpckldq	%xmm7, %xmm1
	punpcklqdq	%xmm6, %xmm1
	movdqa	%xmm0, %xmm6
	psrad	$31, %xmm6
	paddd	%xmm6, %xmm0
	pxor	%xmm6, %xmm0
	.loc	0 15 13
	paddd	%xmm4, %xmm0
	.loc	0 16 13
	paddd	%xmm2, %xmm0
	movdqa	%xmm1, %xmm2
	psrad	$31, %xmm2
	paddd	%xmm2, %xmm1
	pxor	%xmm2, %xmm1
	.loc	0 15 13
	paddd	%xmm5, %xmm1
	.loc	0 16 13
	paddd	%xmm3, %xmm1
	addq	$256, %rax
	addq	$-8, %rdx
	jne	.LBB0_8
.Ltmp9:
	.loc	0 8 5
	paddd	%xmm0, %xmm1
	pshufd	$238, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	pshufd	$85, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	movd	%xmm1, %eax
	cmpq	%r9, %r8
	je	.LBB0_10
.Ltmp10:
	.p2align	4, 0x90
.LBB0_6:
	.loc	0 9 20
	movl	(%rdi,%r14,4), %ebx
	.loc	0 10 20
	movl	4(%rdi,%r14,4), %ecx
	.loc	0 9 16
	movl	%ebx, %edx
	negl	%edx
	cmovsl	%ebx, %edx
	.loc	0 9 13 is_stmt 0
	addl	%eax, %edx
.Ltmp11:
	.loc	0 10 16 is_stmt 1
	movl	%ecx, %eax
	negl	%eax
	cmovsl	%ecx, %eax
	.loc	0 10 13 is_stmt 0
	addl	%edx, %eax
.Ltmp12:
	.loc	0 11 20 is_stmt 1
	movl	8(%rdi,%r14,4), %ecx
	.loc	0 11 16 is_stmt 0
	movl	%ecx, %edx
	negl	%edx
	cmovsl	%ecx, %edx
	.loc	0 11 13
	addl	%eax, %edx
.Ltmp13:
	.loc	0 12 20 is_stmt 1
	movl	12(%rdi,%r14,4), %eax
	.loc	0 12 16 is_stmt 0
	movl	%eax, %ecx
	negl	%ecx
	cmovsl	%eax, %ecx
	.loc	0 12 13
	addl	%edx, %ecx
.Ltmp14:
	.loc	0 13 20 is_stmt 1
	movl	16(%rdi,%r14,4), %eax
	.loc	0 13 16 is_stmt 0
	movl	%eax, %edx
	negl	%edx
	cmovsl	%eax, %edx
	.loc	0 13 13
	addl	%ecx, %edx
.Ltmp15:
	.loc	0 14 20 is_stmt 1
	movl	20(%rdi,%r14,4), %eax
	.loc	0 14 16 is_stmt 0
	movl	%eax, %ecx
	negl	%ecx
	cmovsl	%eax, %ecx
	.loc	0 14 13
	addl	%edx, %ecx
.Ltmp16:
	.loc	0 15 20 is_stmt 1
	movl	24(%rdi,%r14,4), %eax
	.loc	0 15 16 is_stmt 0
	movl	%eax, %edx
	negl	%edx
	cmovsl	%eax, %edx
	.loc	0 15 13
	addl	%ecx, %edx
.Ltmp17:
	.loc	0 16 20 is_stmt 1
	movl	28(%rdi,%r14,4), %ecx
	.loc	0 16 16 is_stmt 0
	movl	%ecx, %eax
	negl	%eax
	cmovsl	%ecx, %eax
	.loc	0 16 13
	addl	%edx, %eax
.Ltmp18:
	.loc	0 8 30 is_stmt 1
	addq	$8, %r14
.Ltmp19:
	.loc	0 8 19 is_stmt 0
	cmpq	%r10, %r14
.Ltmp20:
	.loc	0 8 5
	jb	.LBB0_6
.Ltmp21:
.LBB0_10:
	.loc	0 0 5
	movslq	%esi, %r11
.Ltmp22:
	.loc	0 19 14 is_stmt 1
	cmpq	%r11, %r14
.Ltmp23:
	.loc	0 19 5 is_stmt 0
	jge	.LBB0_21
.Ltmp24:
	movq	%r11, %r10
	subq	%r14, %r10
	cmpq	$8, %r10
	jb	.LBB0_20
.Ltmp25:
	movq	%r10, %r8
	andq	$-8, %r8
	movd	%eax, %xmm0
	leaq	-8(%r8), %rax
.Ltmp26:
	movq	%rax, %r9
	shrq	$3, %r9
	addq	$1, %r9
	testq	%rax, %rax
	je	.LBB0_13
.Ltmp27:
	.loc	0 0 5
	movabsq	$4611686018427387896, %rsi
.Ltmp28:
	.loc	0 19 5
	orq	$6, %rsi
	andq	%r9, %rsi
	leaq	(%rdi,%r14,4), %rdx
	addq	$48, %rdx
	pxor	%xmm2, %xmm2
	xorl	%eax, %eax
	movdqa	%xmm0, %xmm4
.Ltmp29:
	.p2align	4, 0x90
.LBB0_15:
	.loc	0 20 20 is_stmt 1
	movdqu	-48(%rdx,%rax,4), %xmm5
	movdqu	-32(%rdx,%rax,4), %xmm3
	movdqu	-16(%rdx,%rax,4), %xmm0
	movdqu	(%rdx,%rax,4), %xmm1
	.loc	0 20 16 is_stmt 0
	movdqa	%xmm5, %xmm6
	psrad	$31, %xmm6
	paddd	%xmm6, %xmm5
	pxor	%xmm6, %xmm5
	.loc	0 20 13
	paddd	%xmm4, %xmm5
	.loc	0 20 16
	movdqa	%xmm3, %xmm4
	psrad	$31, %xmm4
	paddd	%xmm4, %xmm3
	pxor	%xmm4, %xmm3
	.loc	0 20 13
	paddd	%xmm2, %xmm3
	.loc	0 20 16
	movdqa	%xmm0, %xmm2
	psrad	$31, %xmm2
	paddd	%xmm2, %xmm0
	pxor	%xmm2, %xmm0
	.loc	0 20 13
	paddd	%xmm5, %xmm0
	.loc	0 20 16
	movdqa	%xmm1, %xmm2
	psrad	$31, %xmm2
	paddd	%xmm2, %xmm1
	pxor	%xmm2, %xmm1
	.loc	0 20 13
	paddd	%xmm3, %xmm1
	addq	$16, %rax
	movdqa	%xmm0, %xmm4
	movdqa	%xmm1, %xmm2
	addq	$-2, %rsi
	jne	.LBB0_15
.Ltmp30:
	.loc	0 0 13
	testb	$1, %r9b
	je	.LBB0_18
.Ltmp31:
.LBB0_17:
	addq	%r14, %rax
	.loc	0 20 20
	movdqu	(%rdi,%rax,4), %xmm2
	movdqu	16(%rdi,%rax,4), %xmm3
	.loc	0 20 16
	movdqa	%xmm2, %xmm4
	psrad	$31, %xmm4
	paddd	%xmm4, %xmm2
	pxor	%xmm4, %xmm2
	.loc	0 20 13
	paddd	%xmm2, %xmm0
	.loc	0 20 16
	movdqa	%xmm3, %xmm2
	psrad	$31, %xmm2
	paddd	%xmm2, %xmm3
	pxor	%xmm2, %xmm3
	.loc	0 20 13
	paddd	%xmm3, %xmm1
.Ltmp32:
.LBB0_18:
	.loc	0 19 5 is_stmt 1
	paddd	%xmm1, %xmm0
	pshufd	$238, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	pshufd	$85, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	movd	%xmm0, %eax
	cmpq	%r8, %r10
	je	.LBB0_21
.Ltmp33:
	.loc	0 0 5 is_stmt 0
	addq	%r8, %r14
.Ltmp34:
	.p2align	4, 0x90
.LBB0_20:
	.loc	0 20 20 is_stmt 1
	movl	(%rdi,%r14,4), %ecx
	.loc	0 20 16 is_stmt 0
	movl	%ecx, %edx
	negl	%edx
	cmovsl	%ecx, %edx
	.loc	0 20 13
	addl	%edx, %eax
.Ltmp35:
	.loc	0 19 20 is_stmt 1
	addq	$1, %r14
.Ltmp36:
	.loc	0 19 14 is_stmt 0
	cmpq	%r14, %r11
.Ltmp37:
	.loc	0 19 5
	jne	.LBB0_20
.Ltmp38:
.LBB0_21:
	.loc	0 24 1 is_stmt 1
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%r14
	.cfi_def_cfa_offset 8
	retq
.Ltmp39:
.LBB0_13:
	.cfi_def_cfa_offset 24
	.loc	0 0 1 is_stmt 0
	pxor	%xmm1, %xmm1
	xorl	%eax, %eax
	testb	$1, %r9b
	jne	.LBB0_17
	jmp	.LBB0_18
.Lfunc_end0:
	.size	sum_abs, .Lfunc_end0-sum_abs
	.cfi_endproc

	.section	.debug_loclists,"",@progbits
	.long	.Ldebug_list_header_end0-.Ldebug_list_header_start0
.Ldebug_list_header_start0:
	.short	5
	.byte	8
	.byte	0
	.long	3
.Lloclists_table_base0:
	.long	.Ldebug_loc0-.Lloclists_table_base0
	.long	.Ldebug_loc1-.Lloclists_table_base0
	.long	.Ldebug_loc2-.Lloclists_table_base0
.Ldebug_loc0:
	.byte	4
	.uleb128 .Lfunc_begin0-.Lfunc_begin0
	.uleb128 .Ltmp28-.Lfunc_begin0
	.byte	1
	.byte	84
	.byte	4
	.uleb128 .Ltmp28-.Lfunc_begin0
	.uleb128 .Ltmp39-.Lfunc_begin0
	.byte	4
	.byte	163
	.byte	1
	.byte	84
	.byte	159
	.byte	4
	.uleb128 .Ltmp39-.Lfunc_begin0
	.uleb128 .Lfunc_end0-.Lfunc_begin0
	.byte	1
	.byte	84
	.byte	0
.Ldebug_loc1:
	.byte	4
	.uleb128 .Ltmp1-.Lfunc_begin0
	.uleb128 .Ltmp4-.Lfunc_begin0
	.byte	3
	.byte	17
	.byte	0
	.byte	159
	.byte	4
	.uleb128 .Ltmp5-.Lfunc_begin0
	.uleb128 .Ltmp10-.Lfunc_begin0
	.byte	3
	.byte	17
	.byte	0
	.byte	159
	.byte	4
	.uleb128 .Ltmp10-.Lfunc_begin0
	.uleb128 .Ltmp21-.Lfunc_begin0
	.byte	1
	.byte	94
	.byte	4
	.uleb128 .Ltmp22-.Lfunc_begin0
	.uleb128 .Ltmp38-.Lfunc_begin0
	.byte	1
	.byte	94
	.byte	4
	.uleb128 .Ltmp39-.Lfunc_begin0
	.uleb128 .Lfunc_end0-.Lfunc_begin0
	.byte	1
	.byte	94
	.byte	0
.Ldebug_loc2:
	.byte	4
	.uleb128 .Ltmp1-.Lfunc_begin0
	.uleb128 .Ltmp4-.Lfunc_begin0
	.byte	3
	.byte	17
	.byte	0
	.byte	159
	.byte	4
	.uleb128 .Ltmp5-.Lfunc_begin0
	.uleb128 .Ltmp10-.Lfunc_begin0
	.byte	3
	.byte	17
	.byte	0
	.byte	159
	.byte	4
	.uleb128 .Ltmp10-.Lfunc_begin0
	.uleb128 .Ltmp11-.Lfunc_begin0
	.byte	1
	.byte	80
	.byte	4
	.uleb128 .Ltmp11-.Lfunc_begin0
	.uleb128 .Ltmp12-.Lfunc_begin0
	.byte	1
	.byte	81
	.byte	4
	.uleb128 .Ltmp12-.Lfunc_begin0
	.uleb128 .Ltmp13-.Lfunc_begin0
	.byte	1
	.byte	80
	.byte	4
	.uleb128 .Ltmp13-.Lfunc_begin0
	.uleb128 .Ltmp14-.Lfunc_begin0
	.byte	1
	.byte	81
	.byte	4
	.uleb128 .Ltmp14-.Lfunc_begin0
	.uleb128 .Ltmp15-.Lfunc_begin0
	.byte	1
	.byte	82
	.byte	4
	.uleb128 .Ltmp15-.Lfunc_begin0
	.uleb128 .Ltmp16-.Lfunc_begin0
	.byte	1
	.byte	81
	.byte	4
	.uleb128 .Ltmp16-.Lfunc_begin0
	.uleb128 .Ltmp17-.Lfunc_begin0
	.byte	1
	.byte	82
	.byte	4
	.uleb128 .Ltmp17-.Lfunc_begin0
	.uleb128 .Ltmp18-.Lfunc_begin0
	.byte	1
	.byte	81
	.byte	4
	.uleb128 .Ltmp18-.Lfunc_begin0
	.uleb128 .Ltmp21-.Lfunc_begin0
	.byte	1
	.byte	80
	.byte	4
	.uleb128 .Ltmp22-.Lfunc_begin0
	.uleb128 .Ltmp26-.Lfunc_begin0
	.byte	1
	.byte	80
	.byte	4
	.uleb128 .Ltmp34-.Lfunc_begin0
	.uleb128 .Ltmp38-.Lfunc_begin0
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
	.ascii	"\214\001"
	.byte	23
	.byte	0
	.byte	0
	.byte	2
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
	.byte	73
	.byte	19
	.byte	63
	.byte	25
	.byte	0
	.byte	0
	.byte	3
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
	.byte	4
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
	.byte	5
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
	.byte	6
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
	.byte	7
	.byte	15
	.byte	0
	.byte	73
	.byte	19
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
	.long	.Lloclists_table_base0
	.byte	2
	.byte	0
	.long	.Lfunc_end0-.Lfunc_begin0
	.byte	1
	.byte	87

	.byte	3
	.byte	0
	.byte	1

	.long	92

	.byte	3
	.byte	1
	.byte	85
	.byte	5
	.byte	0
	.byte	1
	.long	96
	.byte	4
	.byte	0
	.byte	6
	.byte	0
	.byte	1
	.long	92
	.byte	5
	.byte	1
	.byte	7
	.byte	0
	.byte	7
	.long	101
	.byte	5
	.byte	2
	.byte	9
	.byte	0
	.byte	5
	.long	92
	.byte	0
	.byte	6
	.byte	4
	.byte	5
	.byte	4
	.byte	7
	.long	92
	.byte	6
	.byte	8
	.byte	5
	.byte	8
	.byte	0
.Ldebug_info_end0:
	.section	.debug_str_offsets,"",@progbits
	.long	44
	.short	5
	.short	0
.Lstr_offsets_base0:
	.section	.debug_str,"MS",@progbits,1
.Linfo_string0:
	.asciz	"Ubuntu clang version 14.0.0-1ubuntu1.1"
.Linfo_string1:
	.asciz	".tmp/sum_abs/kernel_4.c"
.Linfo_string2:
	.asciz	"/home/jun/work/super/trusted_lift/scripts"
.Linfo_string3:
	.asciz	"sum_abs"
.Linfo_string4:
	.asciz	"int"
.Linfo_string5:
	.asciz	"arr"
.Linfo_string6:
	.asciz	"n"
.Linfo_string7:
	.asciz	"i"
.Linfo_string8:
	.asciz	"long"
.Linfo_string9:
	.asciz	"sum"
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
	.section	.debug_addr,"",@progbits
	.long	.Ldebug_addr_end0-.Ldebug_addr_start0
.Ldebug_addr_start0:
	.short	5
	.byte	8
	.byte	0
.Laddr_table_base0:
	.quad	.Lfunc_begin0
.Ldebug_addr_end0:
	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.section	.debug_line,"",@progbits
.Lline_table_start0:
