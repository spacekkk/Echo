	.text
	.file	"kernel_9.c"
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4
.LCPI0_0:
	.long	0
	.long	4294967288
	.long	4294967280
	.long	4294967272
.LCPI0_1:
	.long	4294967264
	.long	4294967264
	.long	4294967264
	.long	4294967264
.LCPI0_2:
	.long	4294967265
	.long	4294967265
	.long	4294967265
	.long	4294967265
.LCPI0_3:
	.long	4294967232
	.long	4294967232
	.long	4294967232
	.long	4294967232
.LCPI0_4:
	.long	0
	.long	4294967294
	.long	4294967292
	.long	4294967290
.LCPI0_5:
	.long	1
	.long	3
	.long	5
	.long	7
.LCPI0_6:
	.long	8
	.long	8
	.long	8
	.long	8
.LCPI0_7:
	.long	9
	.long	9
	.long	9
	.long	9
.LCPI0_8:
	.long	4294967288
	.long	4294967288
	.long	4294967288
	.long	4294967288
.LCPI0_9:
	.long	4294967280
	.long	4294967280
	.long	4294967280
	.long	4294967280
.LCPI0_10:
	.long	16
	.long	16
	.long	16
	.long	16
.LCPI0_11:
	.long	4294967295
	.long	0
	.long	1
	.long	2
.LCPI0_12:
	.long	4
	.long	4
	.long	4
	.long	4
	.text
	.globl	triangle_sum
	.p2align	4, 0x90
	.type	triangle_sum,@function
triangle_sum:
.Lfunc_begin0:
	.file	0 "/home/jun/work/super/trusted_lift/scripts" ".tmp/triangle_sum/kernel_9.c" md5 0x9e61494d9c6d5257e13d5176bb2e7291
	.loc	0 1 0
	.cfi_startproc
	xorl	%eax, %eax
.Ltmp0:
	.loc	0 3 11 prologue_end
	cmpl	$2, %edi
.Ltmp1:
	.loc	0 3 9 is_stmt 0
	jl	.LBB0_26
.Ltmp2:
	.loc	0 5 15 is_stmt 1
	leal	-2(%rdi), %r9d
.Ltmp3:
	.loc	0 6 11
	cmpl	$10, %edi
.Ltmp4:
	.loc	0 6 9 is_stmt 0
	jae	.LBB0_2
.Ltmp5:
	.loc	0 8 18 is_stmt 1
	testl	%r9d, %r9d
.Ltmp6:
	.loc	0 8 9 is_stmt 0
	je	.LBB0_26
.Ltmp7:
	cmpl	$8, %r9d
	jae	.LBB0_19
.Ltmp8:
	.loc	0 0 9
	xorl	%r11d, %r11d
	movl	$1, %edx
	movl	$-1, %eax
	movl	%r9d, %r10d
	jmp	.LBB0_22
.Ltmp9:
.LBB0_2:
	.loc	0 15 9 is_stmt 1
	cmpl	$15, %r9d
	movl	$15, %eax
	cmovbl	%r9d, %eax
	subl	%eax, %edi
.Ltmp10:
	addl	$5, %edi
	xorl	%eax, %eax
	cmpl	$56, %edi
	jb	.LBB0_6
.Ltmp11:
	shrl	$3, %edi
	addl	$1, %edi
	movl	%edi, %edx
	andl	$-8, %edx
	leal	(,%rdx,8), %eax
	movd	%r9d, %xmm0
	subl	%eax, %r9d
.Ltmp12:
	pshufd	$0, %xmm0, %xmm2
	paddd	.LCPI0_0(%rip), %xmm2
	pxor	%xmm1, %xmm1
	movdqa	.LCPI0_1(%rip), %xmm8
	pcmpeqd	%xmm9, %xmm9
	movdqa	.LCPI0_2(%rip), %xmm10
	movdqa	.LCPI0_3(%rip), %xmm11
	movl	%edx, %eax
	pxor	%xmm4, %xmm4
.Ltmp13:
	.p2align	4, 0x90
.LBB0_4:
	.loc	0 0 9 is_stmt 0
	movdqa	%xmm2, %xmm3
	paddd	%xmm8, %xmm3
.Ltmp14:
	.loc	0 16 28 is_stmt 1
	movdqa	%xmm2, %xmm0
	psubd	%xmm9, %xmm0
	movdqa	%xmm2, %xmm7
	paddd	%xmm10, %xmm7
	.loc	0 16 23 is_stmt 0
	pshufd	$245, %xmm0, %xmm5
	pmuludq	%xmm2, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pshufd	$245, %xmm2, %xmm6
	pmuludq	%xmm5, %xmm6
	pshufd	$232, %xmm6, %xmm5
	punpckldq	%xmm5, %xmm0
	pshufd	$245, %xmm7, %xmm5
	pmuludq	%xmm3, %xmm7
	pshufd	$232, %xmm7, %xmm6
	pshufd	$245, %xmm3, %xmm3
	pmuludq	%xmm5, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm6
	.loc	0 16 34
	movdqa	%xmm0, %xmm3
	psrld	$31, %xmm3
	paddd	%xmm0, %xmm3
	psrad	$1, %xmm3
	.loc	0 16 17
	paddd	%xmm3, %xmm1
	.loc	0 16 34
	movdqa	%xmm6, %xmm0
	psrld	$31, %xmm0
	paddd	%xmm6, %xmm0
	psrad	$1, %xmm0
	.loc	0 16 17
	paddd	%xmm0, %xmm4
	paddd	%xmm11, %xmm2
	addl	$-8, %eax
	jne	.LBB0_4
.Ltmp15:
	.loc	0 15 9 is_stmt 1
	paddd	%xmm1, %xmm4
	pshufd	$238, %xmm4, %xmm0
	paddd	%xmm4, %xmm0
	pshufd	$85, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	movd	%xmm1, %eax
	cmpl	%edx, %edi
	je	.LBB0_8
.Ltmp16:
.LBB0_6:
	.loc	0 0 9 is_stmt 0
	movl	%r9d, %ecx
.Ltmp17:
	.p2align	4, 0x90
.LBB0_7:
	.loc	0 16 23 is_stmt 1
	leal	1(%rcx), %edx
	imull	%ecx, %edx
	.loc	0 16 34 is_stmt 0
	movl	%edx, %esi
	shrl	$31, %esi
	addl	%edx, %esi
	sarl	%esi
	.loc	0 16 17
	addl	%esi, %eax
.Ltmp18:
	.loc	0 17 15 is_stmt 1
	leal	-8(%rcx), %r9d
.Ltmp19:
	.loc	0 15 18
	cmpl	$15, %ecx
	movl	%r9d, %ecx
	.loc	0 15 9 is_stmt 0
	ja	.LBB0_7
.Ltmp20:
.LBB0_8:
	.loc	0 21 27 is_stmt 1
	testl	%r9d, %r9d
.Ltmp21:
	.loc	0 21 9 is_stmt 0
	je	.LBB0_26
.Ltmp22:
	.loc	0 0 9
	xorl	%ecx, %ecx
	.loc	0 21 9
	movl	%r9d, %esi
	subl	$2, %esi
	cmovbl	%ecx, %esi
	addl	$1, %esi
	movl	$1, %edx
	cmpl	$14, %esi
	jb	.LBB0_13
.Ltmp23:
	shrl	%esi
	addl	$1, %esi
	movl	%esi, %edi
	andl	$-8, %edi
	leal	1(%rdi,%rdi), %edx
	movd	%r9d, %xmm0
	subl	%edi, %r9d
.Ltmp24:
	subl	%edi, %r9d
	pshufd	$0, %xmm0, %xmm1
	paddd	.LCPI0_4(%rip), %xmm1
	movd	%eax, %xmm4
	pxor	%xmm0, %xmm0
	movdqa	.LCPI0_5(%rip), %xmm6
	movdqa	.LCPI0_6(%rip), %xmm8
	movdqa	.LCPI0_7(%rip), %xmm9
	pcmpeqd	%xmm10, %xmm10
	movdqa	.LCPI0_8(%rip), %xmm11
	movdqa	.LCPI0_9(%rip), %xmm12
	movdqa	.LCPI0_10(%rip), %xmm3
	movl	%edi, %eax
.Ltmp25:
	.p2align	4, 0x90
.LBB0_11:
	.loc	0 0 9
	paddd	%xmm1, %xmm0
	movdqa	%xmm6, %xmm2
	paddd	%xmm8, %xmm2
.Ltmp26:
	.loc	0 22 17 is_stmt 1
	movdqa	%xmm4, %xmm5
	paddd	%xmm1, %xmm5
	.loc	0 23 28
	movdqa	%xmm6, %xmm4
	paddd	%xmm9, %xmm4
	.loc	0 23 23 is_stmt 0
	pshufd	$245, %xmm4, %xmm7
	pmuludq	%xmm2, %xmm4
	pshufd	$232, %xmm4, %xmm4
	pshufd	$245, %xmm2, %xmm2
	pmuludq	%xmm7, %xmm2
	pshufd	$232, %xmm2, %xmm2
	punpckldq	%xmm2, %xmm4
	.loc	0 23 34
	psrld	$1, %xmm4
	.loc	0 22 17 is_stmt 1
	paddd	%xmm4, %xmm0
	.loc	0 23 17
	paddd	%xmm11, %xmm0
	.loc	0 23 28 is_stmt 0
	movdqa	%xmm6, %xmm2
	psubd	%xmm10, %xmm2
	.loc	0 23 23
	pshufd	$245, %xmm2, %xmm7
	pmuludq	%xmm6, %xmm2
	pshufd	$232, %xmm2, %xmm4
	pshufd	$245, %xmm6, %xmm2
	pmuludq	%xmm7, %xmm2
	pshufd	$232, %xmm2, %xmm2
	punpckldq	%xmm2, %xmm4
	.loc	0 23 34
	psrld	$1, %xmm4
	.loc	0 23 17
	paddd	%xmm5, %xmm4
	paddd	%xmm12, %xmm1
	paddd	%xmm3, %xmm6
	addl	$-8, %eax
	jne	.LBB0_11
.Ltmp27:
	.loc	0 21 9 is_stmt 1
	paddd	%xmm4, %xmm0
	pshufd	$238, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	pshufd	$85, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	movd	%xmm0, %eax
	cmpl	%edi, %esi
	je	.LBB0_26
.Ltmp28:
.LBB0_13:
	addl	$2, %r9d
	leal	-3(%rdx), %r10d
	imull	%edx, %r10d
	addl	$2, %r10d
	leal	-2(,%rdx,4), %esi
	leal	1(%rdx), %edi
	imull	%edx, %edi
	leal	6(,%rdx,4), %edx
.Ltmp29:
	.p2align	4, 0x90
.LBB0_14:
	.loc	0 0 9 is_stmt 0
	movl	%eax, %r8d
.Ltmp30:
	.loc	0 22 17 is_stmt 1
	movl	%edi, %eax
.Ltmp31:
	shrl	%eax
.Ltmp32:
	.loc	0 21 34
	leal	(%r8,%r9), %ecx
	addl	%ecx, %eax
	addl	$-2, %eax
.Ltmp33:
	.loc	0 21 27 is_stmt 0
	addl	$-2, %r9d
.Ltmp34:
	addl	%esi, %r10d
	addl	$8, %esi
	addl	%edx, %edi
	addl	$8, %edx
	cmpl	$2, %r9d
.Ltmp35:
	.loc	0 21 9
	ja	.LBB0_14
.Ltmp36:
	.loc	0 27 1 is_stmt 1
	shrl	%r10d
	addl	%r8d, %r10d
	addl	%r9d, %r10d
	movl	%r10d, %eax
	retq
.Ltmp37:
.LBB0_19:
	.loc	0 8 9
	movl	%r9d, %r8d
	andl	$-8, %r8d
	leal	-1(%r8), %eax
	leal	(%r8,%r8), %edx
	addl	$1, %edx
	movl	%r9d, %r10d
	andl	$7, %r10d
	pxor	%xmm0, %xmm0
	movdqa	.LCPI0_5(%rip), %xmm1
	movdqa	.LCPI0_11(%rip), %xmm6
	movdqa	.LCPI0_12(%rip), %xmm8
	movdqa	.LCPI0_6(%rip), %xmm4
	movdqa	.LCPI0_10(%rip), %xmm9
	movl	%r8d, %ecx
	pxor	%xmm5, %xmm5
.Ltmp38:
	.p2align	4, 0x90
.LBB0_20:
	.loc	0 0 9 is_stmt 0
	movdqa	%xmm6, %xmm3
	paddd	%xmm8, %xmm3
	paddd	%xmm1, %xmm5
.Ltmp39:
	.loc	0 9 26 is_stmt 1
	movdqa	%xmm6, %xmm2
	psrld	$31, %xmm2
	paddd	%xmm6, %xmm2
	psrad	$1, %xmm2
	movdqa	%xmm3, %xmm7
	psrld	$31, %xmm7
	paddd	%xmm3, %xmm7
	psrad	$1, %xmm7
	.loc	0 9 22 is_stmt 0
	paddd	%xmm1, %xmm0
	.loc	0 9 17
	paddd	%xmm2, %xmm0
	.loc	0 9 22
	paddd	%xmm4, %xmm5
	.loc	0 9 17
	paddd	%xmm7, %xmm5
	paddd	%xmm4, %xmm6
	paddd	%xmm9, %xmm1
	addl	$-8, %ecx
	jne	.LBB0_20
.Ltmp40:
	.loc	0 8 9 is_stmt 1
	paddd	%xmm0, %xmm5
	pshufd	$238, %xmm5, %xmm0
	paddd	%xmm5, %xmm0
	pshufd	$85, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	movd	%xmm1, %r11d
	cmpl	%r8d, %r9d
	je	.LBB0_25
.Ltmp41:
.LBB0_22:
	.loc	0 0 9 is_stmt 0
	movl	$2, %esi
	.loc	0 8 9
	subl	%edx, %esi
.Ltmp42:
	.p2align	4, 0x90
.LBB0_23:
	.loc	0 9 26 is_stmt 1
	movl	%eax, %ecx
	shrl	$31, %ecx
	addl	%eax, %ecx
	sarl	%ecx
.Ltmp43:
	.loc	0 10 15
	addl	%r11d, %ecx
.Ltmp44:
	leal	(%rdx,%rcx), %r11d
	addl	$2, %edx
.Ltmp45:
	.loc	0 11 13
	addl	$1, %eax
.Ltmp46:
	.loc	0 8 18
	addl	$-2, %esi
	addl	$-1, %r10d
.Ltmp47:
	.loc	0 8 9 is_stmt 0
	jne	.LBB0_23
.Ltmp48:
	subl	%esi, %ecx
	movl	%ecx, %r11d
.Ltmp49:
.LBB0_25:
	movl	%edi, %eax
	addl	$-3, %eax
.Ltmp50:
	.loc	0 13 24 is_stmt 1
	shrl	$31, %eax
	addl	%edi, %eax
	addl	$-3, %eax
	sarl	%eax
	addl	%r11d, %eax
.Ltmp51:
.LBB0_26:
	.loc	0 27 1
	retq
.Ltmp52:
.Lfunc_end0:
	.size	triangle_sum, .Lfunc_end0-triangle_sum
	.cfi_endproc

	.section	.debug_loclists,"",@progbits
	.long	.Ldebug_list_header_end0-.Ldebug_list_header_start0
.Ldebug_list_header_start0:
	.short	5
	.byte	8
	.byte	0
	.long	7
.Lloclists_table_base0:
	.long	.Ldebug_loc0-.Lloclists_table_base0
	.long	.Ldebug_loc1-.Lloclists_table_base0
	.long	.Ldebug_loc2-.Lloclists_table_base0
	.long	.Ldebug_loc3-.Lloclists_table_base0
	.long	.Ldebug_loc4-.Lloclists_table_base0
	.long	.Ldebug_loc5-.Lloclists_table_base0
	.long	.Ldebug_loc6-.Lloclists_table_base0
.Ldebug_loc0:
	.byte	4
	.uleb128 .Lfunc_begin0-.Lfunc_begin0
	.uleb128 .Ltmp10-.Lfunc_begin0
	.byte	1
	.byte	85
	.byte	4
	.uleb128 .Ltmp10-.Lfunc_begin0
	.uleb128 .Ltmp37-.Lfunc_begin0
	.byte	4
	.byte	163
	.byte	1
	.byte	85
	.byte	159
	.byte	4
	.uleb128 .Ltmp37-.Lfunc_begin0
	.uleb128 .Ltmp51-.Lfunc_begin0
	.byte	1
	.byte	85
	.byte	4
	.uleb128 .Ltmp51-.Lfunc_begin0
	.uleb128 .Lfunc_end0-.Lfunc_begin0
	.byte	4
	.byte	163
	.byte	1
	.byte	85
	.byte	159
	.byte	0
.Ldebug_loc1:
	.byte	4
	.uleb128 .Lfunc_begin0-.Lfunc_begin0
	.uleb128 .Ltmp17-.Lfunc_begin0
	.byte	3
	.byte	17
	.byte	0
	.byte	159
	.byte	4
	.uleb128 .Ltmp17-.Lfunc_begin0
	.uleb128 .Ltmp25-.Lfunc_begin0
	.byte	1
	.byte	80
	.byte	4
	.uleb128 .Ltmp30-.Lfunc_begin0
	.uleb128 .Ltmp31-.Lfunc_begin0
	.byte	1
	.byte	80
	.byte	4
	.uleb128 .Ltmp31-.Lfunc_begin0
	.uleb128 .Ltmp32-.Lfunc_begin0
	.byte	1
	.byte	88
	.byte	4
	.uleb128 .Ltmp37-.Lfunc_begin0
	.uleb128 .Ltmp42-.Lfunc_begin0
	.byte	3
	.byte	17
	.byte	0
	.byte	159
	.byte	4
	.uleb128 .Ltmp42-.Lfunc_begin0
	.uleb128 .Ltmp43-.Lfunc_begin0
	.byte	1
	.byte	91
	.byte	4
	.uleb128 .Ltmp43-.Lfunc_begin0
	.uleb128 .Ltmp44-.Lfunc_begin0
	.byte	30
	.byte	113
	.byte	0
	.byte	16
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	15
	.byte	26
	.byte	123
	.byte	0
	.byte	16
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	15
	.byte	26
	.byte	34
	.byte	114
	.byte	0
	.byte	16
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	15
	.byte	26
	.byte	34
	.byte	159
	.byte	0
.Ldebug_loc2:
	.byte	4
	.uleb128 .Ltmp3-.Lfunc_begin0
	.uleb128 .Ltmp12-.Lfunc_begin0
	.byte	1
	.byte	89
	.byte	4
	.uleb128 .Ltmp17-.Lfunc_begin0
	.uleb128 .Ltmp19-.Lfunc_begin0
	.byte	1
	.byte	82
	.byte	4
	.uleb128 .Ltmp19-.Lfunc_begin0
	.uleb128 .Ltmp20-.Lfunc_begin0
	.byte	1
	.byte	89
	.byte	4
	.uleb128 .Ltmp37-.Lfunc_begin0
	.uleb128 .Ltmp42-.Lfunc_begin0
	.byte	1
	.byte	89
	.byte	4
	.uleb128 .Ltmp42-.Lfunc_begin0
	.uleb128 .Ltmp49-.Lfunc_begin0
	.byte	1
	.byte	90
	.byte	0
.Ldebug_loc3:
	.byte	4
	.uleb128 .Ltmp5-.Lfunc_begin0
	.uleb128 .Ltmp8-.Lfunc_begin0
	.byte	3
	.byte	17
	.byte	127
	.byte	159
	.byte	4
	.uleb128 .Ltmp37-.Lfunc_begin0
	.uleb128 .Ltmp42-.Lfunc_begin0
	.byte	3
	.byte	17
	.byte	127
	.byte	159
	.byte	4
	.uleb128 .Ltmp42-.Lfunc_begin0
	.uleb128 .Ltmp49-.Lfunc_begin0
	.byte	1
	.byte	80
	.byte	0
.Ldebug_loc4:
	.byte	4
	.uleb128 .Ltmp5-.Lfunc_begin0
	.uleb128 .Ltmp8-.Lfunc_begin0
	.byte	3
	.byte	17
	.byte	1
	.byte	159
	.byte	4
	.uleb128 .Ltmp37-.Lfunc_begin0
	.uleb128 .Ltmp42-.Lfunc_begin0
	.byte	3
	.byte	17
	.byte	1
	.byte	159
	.byte	4
	.uleb128 .Ltmp42-.Lfunc_begin0
	.uleb128 .Ltmp49-.Lfunc_begin0
	.byte	1
	.byte	81
	.byte	0
.Ldebug_loc5:
	.byte	4
	.uleb128 .Ltmp20-.Lfunc_begin0
	.uleb128 .Ltmp24-.Lfunc_begin0
	.byte	1
	.byte	89
	.byte	4
	.uleb128 .Ltmp30-.Lfunc_begin0
	.uleb128 .Ltmp33-.Lfunc_begin0
	.byte	12
	.byte	121
	.byte	0
	.byte	16
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	15
	.byte	26
	.byte	50
	.byte	28
	.byte	159
	.byte	4
	.uleb128 .Ltmp33-.Lfunc_begin0
	.uleb128 .Ltmp34-.Lfunc_begin0
	.byte	12
	.byte	121
	.byte	0
	.byte	16
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	15
	.byte	26
	.byte	52
	.byte	28
	.byte	159
	.byte	0
.Ldebug_loc6:
	.byte	4
	.uleb128 .Ltmp20-.Lfunc_begin0
	.uleb128 .Ltmp29-.Lfunc_begin0
	.byte	3
	.byte	17
	.byte	1
	.byte	159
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
	.byte	4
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
	.byte	5
	.byte	11
	.byte	1
	.byte	85
	.byte	35
	.byte	0
	.byte	0
	.byte	6
	.byte	11
	.byte	1
	.byte	17
	.byte	27
	.byte	18
	.byte	6
	.byte	0
	.byte	0
	.byte	7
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
	.byte	8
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
	.byte	0
	.long	.Lfunc_end0-.Lfunc_begin0
	.byte	1
	.byte	87

	.byte	3
	.byte	0
	.byte	1

	.long	147

	.byte	3
	.byte	0
	.byte	5
	.byte	0
	.byte	1
	.long	147
	.byte	4
	.byte	1
	.byte	6
	.byte	0
	.byte	2
	.long	147
	.byte	4
	.byte	2
	.byte	7
	.byte	0
	.byte	5
	.long	147
	.byte	5
	.byte	0
	.byte	4
	.byte	3
	.byte	8
	.byte	0
	.byte	7
	.long	147
	.byte	4
	.byte	4
	.byte	9
	.byte	0
	.byte	7
	.long	147
	.byte	0
	.byte	6
	.byte	1
	.long	.Ltmp36-.Ltmp9
	.byte	4
	.byte	6
	.byte	8
	.byte	0
	.byte	20
	.long	147
	.byte	7
	.byte	10
	.byte	0
	.byte	19
	.long	147
	.byte	6
	.byte	2
	.long	.Ltmp36-.Ltmp20
	.byte	4
	.byte	5
	.byte	9
	.byte	0
	.byte	21
	.long	147
	.byte	0
	.byte	0
	.byte	0
	.byte	8
	.byte	4
	.byte	5
	.byte	4
	.byte	0
.Ldebug_info_end0:
	.section	.debug_rnglists,"",@progbits
	.long	.Ldebug_list_header_end1-.Ldebug_list_header_start1
.Ldebug_list_header_start1:
	.short	5
	.byte	8
	.byte	0
	.long	1
.Lrnglists_table_base0:
	.long	.Ldebug_ranges0-.Lrnglists_table_base0
.Ldebug_ranges0:
	.byte	4
	.uleb128 .Ltmp5-.Lfunc_begin0
	.uleb128 .Ltmp8-.Lfunc_begin0
	.byte	4
	.uleb128 .Ltmp37-.Lfunc_begin0
	.uleb128 .Ltmp51-.Lfunc_begin0
	.byte	0
.Ldebug_list_header_end1:
	.section	.debug_str_offsets,"",@progbits
	.long	48
	.short	5
	.short	0
.Lstr_offsets_base0:
	.section	.debug_str,"MS",@progbits,1
.Linfo_string0:
	.asciz	"Ubuntu clang version 14.0.0-1ubuntu1.1"
.Linfo_string1:
	.asciz	".tmp/triangle_sum/kernel_9.c"
.Linfo_string2:
	.asciz	"/home/jun/work/super/trusted_lift/scripts"
.Linfo_string3:
	.asciz	"triangle_sum"
.Linfo_string4:
	.asciz	"int"
.Linfo_string5:
	.asciz	"n"
.Linfo_string6:
	.asciz	"sum"
.Linfo_string7:
	.asciz	"m"
.Linfo_string8:
	.asciz	"j"
.Linfo_string9:
	.asciz	"i"
.Linfo_string10:
	.asciz	"k"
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
	.section	.debug_addr,"",@progbits
	.long	.Ldebug_addr_end0-.Ldebug_addr_start0
.Ldebug_addr_start0:
	.short	5
	.byte	8
	.byte	0
.Laddr_table_base0:
	.quad	.Lfunc_begin0
	.quad	.Ltmp9
	.quad	.Ltmp20
.Ldebug_addr_end0:
	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.section	.debug_line,"",@progbits
.Lline_table_start0:
