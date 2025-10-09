	.text
	.file	"kernel_7.c"
	.globl	square_root
	.p2align	4, 0x90
	.type	square_root,@function
square_root:
.Lfunc_begin0:
	.file	0 "/home/jun/work/super/trusted_lift/scripts" ".tmp/square_root/kernel_7.c" md5 0xa846b7e4b6b11628ed98d258c54361dd
	.loc	0 1 0
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	pushq	%r15
	.cfi_def_cfa_offset 24
	pushq	%r14
	.cfi_def_cfa_offset 32
	pushq	%rbx
	.cfi_def_cfa_offset 40
	pushq	%rax
	.cfi_def_cfa_offset 48
	.cfi_offset %rbx, -40
	.cfi_offset %r14, -32
	.cfi_offset %r15, -24
	.cfi_offset %rbp, -16
	.loc	0 2 16 prologue_end
	testl	%esi, %esi
.Ltmp0:
	.loc	0 2 9 is_stmt 0
	jle	.LBB0_43
.Ltmp1:
	.loc	0 0 9
	movq	%rdi, %r14
	.loc	0 5 28 is_stmt 1
	movl	%esi, %r15d
	andl	$3, %r15d
.Ltmp2:
	.loc	0 8 14
	andl	$-4, %esi
.Ltmp3:
	.loc	0 8 5 is_stmt 0
	je	.LBB0_2
.Ltmp4:
	movl	%esi, %ebp
.Ltmp5:
	.loc	0 0 5
	xorl	%ebx, %ebx
	xorps	%xmm1, %xmm1
	jmp	.LBB0_8
.Ltmp6:
	.p2align	4, 0x90
.LBB0_26:
	.loc	0 12 40 is_stmt 1
	callq	sqrtf@PLT
.Ltmp7:
	.loc	0 0 40 is_stmt 0
	xorps	%xmm1, %xmm1
.Ltmp8:
.LBB0_27:
	.loc	0 12 40
	movss	%xmm0, 12(%r14,%rbx,4)
.Ltmp9:
.LBB0_28:
	.loc	0 8 32 is_stmt 1
	addq	$4, %rbx
.Ltmp10:
	.loc	0 8 14 is_stmt 0
	cmpq	%rbp, %rbx
.Ltmp11:
	.loc	0 8 5
	jae	.LBB0_3
.Ltmp12:
.LBB0_8:
	.loc	0 9 13 is_stmt 1
	movss	(%r14,%rbx,4), %xmm0
	.loc	0 9 20 is_stmt 0
	ucomiss	%xmm1, %xmm0
.Ltmp13:
	.loc	0 9 13
	ja	.LBB0_9
.Ltmp14:
	.loc	0 10 13 is_stmt 1
	movss	4(%r14,%rbx,4), %xmm0
	.loc	0 10 24 is_stmt 0
	ucomiss	%xmm1, %xmm0
.Ltmp15:
	.loc	0 10 13
	ja	.LBB0_14
.Ltmp16:
.LBB0_18:
	.loc	0 11 13 is_stmt 1
	movss	8(%r14,%rbx,4), %xmm0
	.loc	0 11 24 is_stmt 0
	ucomiss	%xmm1, %xmm0
.Ltmp17:
	.loc	0 11 13
	ja	.LBB0_19
.Ltmp18:
.LBB0_23:
	.loc	0 12 13 is_stmt 1
	movss	12(%r14,%rbx,4), %xmm0
	.loc	0 12 24 is_stmt 0
	ucomiss	%xmm1, %xmm0
.Ltmp19:
	.loc	0 12 13
	jbe	.LBB0_28
	jmp	.LBB0_24
.Ltmp20:
	.p2align	4, 0x90
.LBB0_9:
	.loc	0 9 32 is_stmt 1
	jb	.LBB0_11
.Ltmp21:
	.loc	0 0 32 is_stmt 0
	sqrtss	%xmm0, %xmm0
	jmp	.LBB0_12
.Ltmp22:
	.p2align	4, 0x90
.LBB0_11:
	.loc	0 9 32
	callq	sqrtf@PLT
.Ltmp23:
	.loc	0 0 32
	xorps	%xmm1, %xmm1
.Ltmp24:
.LBB0_12:
	.loc	0 9 32
	movss	%xmm0, (%r14,%rbx,4)
.Ltmp25:
	.loc	0 10 13 is_stmt 1
	movss	4(%r14,%rbx,4), %xmm0
	.loc	0 10 24 is_stmt 0
	ucomiss	%xmm1, %xmm0
.Ltmp26:
	.loc	0 10 13
	jbe	.LBB0_18
.Ltmp27:
.LBB0_14:
	.loc	0 10 40
	jb	.LBB0_16
.Ltmp28:
	.loc	0 0 40
	sqrtss	%xmm0, %xmm0
	jmp	.LBB0_17
.Ltmp29:
	.p2align	4, 0x90
.LBB0_16:
	.loc	0 10 40
	callq	sqrtf@PLT
.Ltmp30:
	.loc	0 0 40
	xorps	%xmm1, %xmm1
.Ltmp31:
.LBB0_17:
	.loc	0 10 40
	movss	%xmm0, 4(%r14,%rbx,4)
.Ltmp32:
	.loc	0 11 13 is_stmt 1
	movss	8(%r14,%rbx,4), %xmm0
	.loc	0 11 24 is_stmt 0
	ucomiss	%xmm1, %xmm0
.Ltmp33:
	.loc	0 11 13
	jbe	.LBB0_23
.Ltmp34:
.LBB0_19:
	.loc	0 11 40
	jb	.LBB0_21
.Ltmp35:
	.loc	0 0 40
	sqrtss	%xmm0, %xmm0
	jmp	.LBB0_22
.Ltmp36:
	.p2align	4, 0x90
.LBB0_21:
	.loc	0 11 40
	callq	sqrtf@PLT
.Ltmp37:
	.loc	0 0 40
	xorps	%xmm1, %xmm1
.Ltmp38:
.LBB0_22:
	.loc	0 11 40
	movss	%xmm0, 8(%r14,%rbx,4)
.Ltmp39:
	.loc	0 12 13 is_stmt 1
	movss	12(%r14,%rbx,4), %xmm0
	.loc	0 12 24 is_stmt 0
	ucomiss	%xmm1, %xmm0
.Ltmp40:
	.loc	0 12 13
	jbe	.LBB0_28
.Ltmp41:
.LBB0_24:
	.loc	0 12 40
	jb	.LBB0_26
.Ltmp42:
	.loc	0 0 40
	sqrtss	%xmm0, %xmm0
	jmp	.LBB0_27
.Ltmp43:
.LBB0_2:
	xorl	%ebx, %ebx
.Ltmp44:
.LBB0_3:
	.loc	0 15 22 is_stmt 1
	testl	%r15d, %r15d
.Ltmp45:
	.loc	0 15 5 is_stmt 0
	je	.LBB0_43
.Ltmp46:
	.loc	0 16 13 is_stmt 1
	movss	(%r14,%rbx,4), %xmm0
	xorps	%xmm1, %xmm1
	.loc	0 16 20 is_stmt 0
	ucomiss	%xmm1, %xmm0
.Ltmp47:
	.loc	0 16 13
	jbe	.LBB0_31
.Ltmp48:
	.loc	0 16 32
	jb	.LBB0_29
.Ltmp49:
	.loc	0 0 32
	sqrtss	%xmm0, %xmm0
	jmp	.LBB0_30
.Ltmp50:
.LBB0_29:
	.loc	0 16 32
	callq	sqrtf@PLT
.Ltmp51:
.LBB0_30:
	movss	%xmm0, (%r14,%rbx,4)
.Ltmp52:
.LBB0_31:
	.loc	0 15 22 is_stmt 1
	cmpl	$2, %r15d
.Ltmp53:
	.loc	0 15 5 is_stmt 0
	jb	.LBB0_43
.Ltmp54:
	.loc	0 15 28
	movq	%rbx, %rbp
	orq	$1, %rbp
.Ltmp55:
	.loc	0 16 13 is_stmt 1
	movss	(%r14,%rbp,4), %xmm0
	xorps	%xmm1, %xmm1
	.loc	0 16 20 is_stmt 0
	ucomiss	%xmm1, %xmm0
.Ltmp56:
	.loc	0 16 13
	jbe	.LBB0_37
.Ltmp57:
	.loc	0 16 32
	jb	.LBB0_35
.Ltmp58:
	.loc	0 0 32
	sqrtss	%xmm0, %xmm0
	jmp	.LBB0_36
.Ltmp59:
.LBB0_35:
	.loc	0 16 32
	callq	sqrtf@PLT
.Ltmp60:
.LBB0_36:
	movss	%xmm0, (%r14,%rbp,4)
.Ltmp61:
.LBB0_37:
	.loc	0 15 22 is_stmt 1
	cmpl	$3, %r15d
.Ltmp62:
	.loc	0 15 5 is_stmt 0
	jne	.LBB0_43
.Ltmp63:
	.loc	0 15 28
	orq	$2, %rbx
.Ltmp64:
	.loc	0 16 13 is_stmt 1
	movss	(%r14,%rbx,4), %xmm0
	xorps	%xmm1, %xmm1
	.loc	0 16 20 is_stmt 0
	ucomiss	%xmm1, %xmm0
.Ltmp65:
	.loc	0 16 13
	jbe	.LBB0_43
.Ltmp66:
	.loc	0 16 32
	jb	.LBB0_41
.Ltmp67:
	.loc	0 0 32
	sqrtss	%xmm0, %xmm0
	jmp	.LBB0_42
.Ltmp68:
.LBB0_41:
	.loc	0 16 32
	callq	sqrtf@PLT
.Ltmp69:
.LBB0_42:
	movss	%xmm0, (%r14,%rbx,4)
.Ltmp70:
.LBB0_43:
	.loc	0 18 1 is_stmt 1
	addq	$8, %rsp
	.cfi_def_cfa_offset 40
	popq	%rbx
	.cfi_def_cfa_offset 32
	popq	%r14
	.cfi_def_cfa_offset 24
	popq	%r15
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	retq
.Ltmp71:
.Lfunc_end0:
	.size	square_root, .Lfunc_end0-square_root
	.cfi_endproc

	.section	.debug_loclists,"",@progbits
	.long	.Ldebug_list_header_end0-.Ldebug_list_header_start0
.Ldebug_list_header_start0:
	.short	5
	.byte	8
	.byte	0
	.long	5
.Lloclists_table_base0:
	.long	.Ldebug_loc0-.Lloclists_table_base0
	.long	.Ldebug_loc1-.Lloclists_table_base0
	.long	.Ldebug_loc2-.Lloclists_table_base0
	.long	.Ldebug_loc3-.Lloclists_table_base0
	.long	.Ldebug_loc4-.Lloclists_table_base0
.Ldebug_loc0:
	.byte	4
	.uleb128 .Lfunc_begin0-.Lfunc_begin0
	.uleb128 .Ltmp4-.Lfunc_begin0
	.byte	1
	.byte	85
	.byte	4
	.uleb128 .Ltmp4-.Lfunc_begin0
	.uleb128 .Ltmp70-.Lfunc_begin0
	.byte	1
	.byte	94
	.byte	4
	.uleb128 .Ltmp70-.Lfunc_begin0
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
	.uleb128 .Ltmp3-.Lfunc_begin0
	.byte	1
	.byte	84
	.byte	4
	.uleb128 .Ltmp3-.Lfunc_begin0
	.uleb128 .Lfunc_end0-.Lfunc_begin0
	.byte	4
	.byte	163
	.byte	1
	.byte	84
	.byte	159
	.byte	0
.Ldebug_loc2:
	.byte	4
	.uleb128 .Ltmp2-.Lfunc_begin0
	.uleb128 .Ltmp52-.Lfunc_begin0
	.byte	1
	.byte	95
	.byte	4
	.uleb128 .Ltmp52-.Lfunc_begin0
	.uleb128 .Ltmp61-.Lfunc_begin0
	.byte	12
	.byte	127
	.byte	0
	.byte	16
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	15
	.byte	26
	.byte	49
	.byte	28
	.byte	159
	.byte	4
	.uleb128 .Ltmp61-.Lfunc_begin0
	.uleb128 .Ltmp70-.Lfunc_begin0
	.byte	14
	.byte	127
	.byte	0
	.byte	16
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	15
	.byte	26
	.byte	49
	.byte	28
	.byte	49
	.byte	28
	.byte	159
	.byte	0
.Ldebug_loc3:
	.byte	4
	.uleb128 .Ltmp2-.Lfunc_begin0
	.uleb128 .Ltmp6-.Lfunc_begin0
	.byte	3
	.byte	17
	.byte	0
	.byte	159
	.byte	4
	.uleb128 .Ltmp6-.Lfunc_begin0
	.uleb128 .Ltmp43-.Lfunc_begin0
	.byte	1
	.byte	83
	.byte	4
	.uleb128 .Ltmp43-.Lfunc_begin0
	.uleb128 .Ltmp44-.Lfunc_begin0
	.byte	3
	.byte	17
	.byte	0
	.byte	159
	.byte	4
	.uleb128 .Ltmp46-.Lfunc_begin0
	.uleb128 .Ltmp52-.Lfunc_begin0
	.byte	1
	.byte	83
	.byte	4
	.uleb128 .Ltmp52-.Lfunc_begin0
	.uleb128 .Ltmp61-.Lfunc_begin0
	.byte	5
	.byte	115
	.byte	0
	.byte	49
	.byte	33
	.byte	159
	.byte	4
	.uleb128 .Ltmp61-.Lfunc_begin0
	.uleb128 .Ltmp64-.Lfunc_begin0
	.byte	7
	.byte	115
	.byte	0
	.byte	49
	.byte	33
	.byte	35
	.byte	1
	.byte	159
	.byte	0
.Ldebug_loc4:
	.byte	4
	.uleb128 .Ltmp3-.Lfunc_begin0
	.uleb128 .Ltmp5-.Lfunc_begin0
	.byte	1
	.byte	84
	.byte	4
	.uleb128 .Ltmp5-.Lfunc_begin0
	.uleb128 .Ltmp43-.Lfunc_begin0
	.byte	1
	.byte	86
	.byte	4
	.uleb128 .Ltmp43-.Lfunc_begin0
	.uleb128 .Ltmp44-.Lfunc_begin0
	.byte	1
	.byte	84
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
	.byte	15
	.byte	0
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


	.byte	3
	.byte	0
	.byte	4
	.byte	0
	.byte	1
	.long	96
	.byte	3
	.byte	1
	.byte	6
	.byte	0
	.byte	1
	.long	105
	.byte	4
	.byte	2
	.byte	8
	.byte	0
	.byte	5
	.long	105
	.byte	4
	.byte	3
	.byte	9
	.byte	0
	.byte	6
	.long	105
	.byte	4
	.byte	4
	.byte	10
	.byte	0
	.byte	4
	.long	105
	.byte	0
	.byte	5
	.long	101
	.byte	6
	.byte	5
	.byte	4
	.byte	4
	.byte	6
	.byte	7
	.byte	5
	.byte	4
	.byte	0
.Ldebug_info_end0:
	.section	.debug_str_offsets,"",@progbits
	.long	48
	.short	5
	.short	0
.Lstr_offsets_base0:
	.section	.debug_str,"MS",@progbits,1
.Linfo_string0:
	.asciz	"Ubuntu clang version 14.0.0-1ubuntu1.1"
.Linfo_string1:
	.asciz	".tmp/square_root/kernel_7.c"
.Linfo_string2:
	.asciz	"/home/jun/work/super/trusted_lift/scripts"
.Linfo_string3:
	.asciz	"square_root"
.Linfo_string4:
	.asciz	"arr"
.Linfo_string5:
	.asciz	"float"
.Linfo_string6:
	.asciz	"length"
.Linfo_string7:
	.asciz	"int"
.Linfo_string8:
	.asciz	"remainder"
.Linfo_string9:
	.asciz	"i"
.Linfo_string10:
	.asciz	"full_batches"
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
.Ldebug_addr_end0:
	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.section	.debug_line,"",@progbits
.Lline_table_start0:
