	.text
	.file	"kernel_6.c"
	.globl	square_root
	.p2align	4, 0x90
	.type	square_root,@function
square_root:
.Lfunc_begin0:
	.file	0 "/home/jun/work/super/trusted_lift/scripts" ".tmp/square_root/kernel_6.c" md5 0x459c90453a9b0916219c4df35d8084ed
	.loc	0 1 0
	.cfi_startproc
	pushq	%r15
	.cfi_def_cfa_offset 16
	pushq	%r14
	.cfi_def_cfa_offset 24
	pushq	%r12
	.cfi_def_cfa_offset 32
	pushq	%rbx
	.cfi_def_cfa_offset 40
	pushq	%rax
	.cfi_def_cfa_offset 48
	.cfi_offset %rbx, -40
	.cfi_offset %r12, -32
	.cfi_offset %r14, -24
	.cfi_offset %r15, -16
	.loc	0 2 16 prologue_end
	testl	%esi, %esi
.Ltmp0:
	.loc	0 2 9 is_stmt 0
	jle	.LBB0_21
.Ltmp1:
	.loc	0 0 9
	movq	%rdi, %r14
.Ltmp2:
	.loc	0 5 19 is_stmt 1
	movl	%esi, %r15d
.Ltmp3:
	.loc	0 5 5 is_stmt 0
	cmpl	$1, %esi
	jne	.LBB0_3
.Ltmp4:
	.loc	0 0 5
	xorl	%ebx, %ebx
.Ltmp5:
.LBB0_15:
	.loc	0 6 13 is_stmt 1
	testb	$1, %r15b
	je	.LBB0_21
.Ltmp6:
	.loc	0 6 13 is_stmt 0
	movss	(%r14,%rbx,4), %xmm0
	xorps	%xmm1, %xmm1
	.loc	0 6 22
	ucomiss	%xmm1, %xmm0
.Ltmp7:
	.loc	0 6 13
	jbe	.LBB0_21
.Ltmp8:
	.loc	0 7 22 is_stmt 1
	jb	.LBB0_19
.Ltmp9:
	.loc	0 0 22 is_stmt 0
	sqrtss	%xmm0, %xmm0
	jmp	.LBB0_20
.Ltmp10:
.LBB0_3:
	.loc	0 5 5 is_stmt 1
	movl	%r15d, %r12d
	andl	$-2, %r12d
	xorl	%ebx, %ebx
	xorps	%xmm1, %xmm1
	jmp	.LBB0_4
.Ltmp11:
	.p2align	4, 0x90
.LBB0_12:
	.loc	0 7 22
	callq	sqrtf@PLT
.Ltmp12:
	.loc	0 0 22 is_stmt 0
	xorps	%xmm1, %xmm1
.Ltmp13:
.LBB0_13:
	.loc	0 7 22
	movss	%xmm0, 4(%r14,%rbx,4)
.Ltmp14:
.LBB0_14:
	.loc	0 5 30 is_stmt 1
	addq	$2, %rbx
.Ltmp15:
	.loc	0 5 5 is_stmt 0
	cmpq	%rbx, %r12
	je	.LBB0_15
.Ltmp16:
.LBB0_4:
	.loc	0 6 13 is_stmt 1
	movss	(%r14,%rbx,4), %xmm0
	.loc	0 6 22 is_stmt 0
	ucomiss	%xmm1, %xmm0
.Ltmp17:
	.loc	0 6 13
	ja	.LBB0_5
.Ltmp18:
	.loc	0 6 13
	movss	4(%r14,%rbx,4), %xmm0
	.loc	0 6 22
	ucomiss	%xmm1, %xmm0
.Ltmp19:
	.loc	0 6 13
	jbe	.LBB0_14
	jmp	.LBB0_10
.Ltmp20:
	.p2align	4, 0x90
.LBB0_5:
	.loc	0 7 22 is_stmt 1
	jb	.LBB0_7
.Ltmp21:
	.loc	0 0 22 is_stmt 0
	sqrtss	%xmm0, %xmm0
	jmp	.LBB0_8
.Ltmp22:
	.p2align	4, 0x90
.LBB0_7:
	.loc	0 7 22
	callq	sqrtf@PLT
.Ltmp23:
	.loc	0 0 22
	xorps	%xmm1, %xmm1
.Ltmp24:
.LBB0_8:
	.loc	0 7 22
	movss	%xmm0, (%r14,%rbx,4)
.Ltmp25:
	.loc	0 6 13 is_stmt 1
	movss	4(%r14,%rbx,4), %xmm0
	.loc	0 6 22 is_stmt 0
	ucomiss	%xmm1, %xmm0
.Ltmp26:
	.loc	0 6 13
	jbe	.LBB0_14
.Ltmp27:
.LBB0_10:
	.loc	0 7 22 is_stmt 1
	jb	.LBB0_12
.Ltmp28:
	.loc	0 0 22 is_stmt 0
	sqrtss	%xmm0, %xmm0
	jmp	.LBB0_13
.Ltmp29:
.LBB0_19:
	.loc	0 7 22
	callq	sqrtf@PLT
.Ltmp30:
.LBB0_20:
	movss	%xmm0, (%r14,%rbx,4)
.Ltmp31:
.LBB0_21:
	.loc	0 10 1 is_stmt 1
	addq	$8, %rsp
	.cfi_def_cfa_offset 40
	popq	%rbx
	.cfi_def_cfa_offset 32
	popq	%r12
	.cfi_def_cfa_offset 24
	popq	%r14
	.cfi_def_cfa_offset 16
	popq	%r15
	.cfi_def_cfa_offset 8
	retq
.Ltmp32:
.Lfunc_end0:
	.size	square_root, .Lfunc_end0-square_root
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
	.uleb128 .Ltmp4-.Lfunc_begin0
	.byte	1
	.byte	85
	.byte	4
	.uleb128 .Ltmp4-.Lfunc_begin0
	.uleb128 .Ltmp31-.Lfunc_begin0
	.byte	1
	.byte	94
	.byte	4
	.uleb128 .Ltmp31-.Lfunc_begin0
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
	.uleb128 .Ltmp4-.Lfunc_begin0
	.byte	1
	.byte	84
	.byte	4
	.uleb128 .Ltmp4-.Lfunc_begin0
	.uleb128 .Ltmp31-.Lfunc_begin0
	.byte	1
	.byte	95
	.byte	4
	.uleb128 .Ltmp31-.Lfunc_begin0
	.uleb128 .Lfunc_end0-.Lfunc_begin0
	.byte	4
	.byte	163
	.byte	1
	.byte	84
	.byte	159
	.byte	0
.Ldebug_loc2:
	.byte	4
	.uleb128 .Ltmp0-.Lfunc_begin0
	.uleb128 .Ltmp5-.Lfunc_begin0
	.byte	3
	.byte	17
	.byte	0
	.byte	159
	.byte	4
	.uleb128 .Ltmp6-.Lfunc_begin0
	.uleb128 .Ltmp10-.Lfunc_begin0
	.byte	1
	.byte	83
	.byte	4
	.uleb128 .Ltmp10-.Lfunc_begin0
	.uleb128 .Ltmp11-.Lfunc_begin0
	.byte	3
	.byte	17
	.byte	0
	.byte	159
	.byte	4
	.uleb128 .Ltmp11-.Lfunc_begin0
	.uleb128 .Ltmp15-.Lfunc_begin0
	.byte	5
	.byte	115
	.byte	0
	.byte	49
	.byte	33
	.byte	159
	.byte	4
	.uleb128 .Ltmp15-.Lfunc_begin0
	.uleb128 .Ltmp18-.Lfunc_begin0
	.byte	1
	.byte	83
	.byte	4
	.uleb128 .Ltmp18-.Lfunc_begin0
	.uleb128 .Ltmp20-.Lfunc_begin0
	.byte	5
	.byte	115
	.byte	0
	.byte	49
	.byte	33
	.byte	159
	.byte	4
	.uleb128 .Ltmp20-.Lfunc_begin0
	.uleb128 .Ltmp25-.Lfunc_begin0
	.byte	1
	.byte	83
	.byte	4
	.uleb128 .Ltmp25-.Lfunc_begin0
	.uleb128 .Ltmp29-.Lfunc_begin0
	.byte	5
	.byte	115
	.byte	0
	.byte	49
	.byte	33
	.byte	159
	.byte	4
	.uleb128 .Ltmp29-.Lfunc_begin0
	.uleb128 .Ltmp31-.Lfunc_begin0
	.byte	1
	.byte	83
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
	.long	78
	.byte	3
	.byte	1
	.byte	6
	.byte	0
	.byte	1
	.long	87
	.byte	4
	.byte	2
	.byte	8
	.byte	0
	.byte	4
	.long	87
	.byte	0
	.byte	5
	.long	83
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
	.long	40
	.short	5
	.short	0
.Lstr_offsets_base0:
	.section	.debug_str,"MS",@progbits,1
.Linfo_string0:
	.asciz	"Ubuntu clang version 14.0.0-1ubuntu1.1"
.Linfo_string1:
	.asciz	".tmp/square_root/kernel_6.c"
.Linfo_string2:
	.asciz	"/home/jun/work/super/trusted_lift/scripts"
.Linfo_string3:
	.asciz	"square_root"
.Linfo_string4:
	.asciz	"array"
.Linfo_string5:
	.asciz	"float"
.Linfo_string6:
	.asciz	"length"
.Linfo_string7:
	.asciz	"int"
.Linfo_string8:
	.asciz	"i"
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
