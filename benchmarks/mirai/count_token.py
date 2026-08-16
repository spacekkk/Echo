from transformers import AutoTokenizer

MODEL = "deepseek-ai/deepseek-coder-6.7b-instruct"
#MODEL = "Qwen/Qwen2.5-Coder-7B-Instruct"
#MODEL = "Qwen/Qwen3-Coder-30B-A3B-Instruct"

tokenizer = AutoTokenizer.from_pretrained(
    MODEL,
    trust_remote_code=True,
)


def count_tokens(text: str) -> int:
    return len(
        tokenizer.encode(
            text,
            add_special_tokens=False,
        )
    )


if __name__ == "__main__":
    text = """
func0
	pushq %rbx
	movl $30,%edi
	callq malloc
	movl $30,%edx
	movl $CONST_1,%esi
	movq %rax,%rdi
	movq %rax,%rbx
	callq F_1
	movl $30,%eax
	movl $2,%edi
	movq %rbx,(DATA_1)(%rip)
	movw %ax,(DATA_2)(%rip)
	movb $1,(DATA_3)(%rip)
	callq malloc
	movl $CONST_2,%esi
	movl $2,%edx
	movq %rax,%rdi
	movq %rax,%rbx
	callq F_1
	movl $2,%edx
	movl $29,%edi
	movq %rbx,(DATA_4)(%rip)
	movw %dx,(DATA_5)(%rip)
	movb $1,(DATA_6)(%rip)
	callq malloc
	movl $29,%edx
	movl $CONST_3,%esi
	movq %rax,%rdi
	movq %rax,%rbx
	callq F_1
	movl $29,%ecx
	movl $2,%edi
	movq %rbx,(DATA_7)(%rip)
	movw %cx,(DATA_8)(%rip)
	movb $1,(DATA_9)(%rip)
	callq malloc
	movl $2,%edx
	movl $CONST_4,%esi
	movq %rax,%rdi
	movq %rax,%rbx
	callq F_1
	movl $2,%esi
	movl $15,%edi
	movq %rbx,(DATA_10)(%rip)
	movw %si,(DATA_11)(%rip)
	movb $1,(DATA_12)(%rip)
	callq malloc
	movl $15,%edx
	movl $CONST_5,%esi
	movq %rax,%rdi
	movq %rax,%rbx
	callq F_1
	movl $15,%edi
	movq %rbx,(DATA_13)(%rip)
	movw %di,(DATA_14)(%rip)
	movl $29,%edi
	movb $1,(DATA_15)(%rip)
	callq malloc
	movl $29,%edx
	movl $CONST_6,%esi
	movq %rax,%rdi
	movq %rax,%rbx
	callq F_1
	movl $29,%r8d
	movl $7,%edi
	movq %rbx,(DATA_16)(%rip)
	movw %r8w,(DATA_17)(%rip)
	movb $1,(DATA_18)(%rip)
	callq malloc
	movl $7,%edx
	movl $CONST_7,%esi
	movq %rax,%rdi
	movq %rax,%rbx
	callq F_1
	movl $7,%r9d
	movl $5,%edi
	movq %rbx,(DATA_19)(%rip)
	movw %r9w,(DATA_20)(%rip)
	movb $1,(DATA_21)(%rip)
	callq malloc
	movl $5,%edx
	movl $CONST_8,%esi
	movq %rax,%rdi
	movq %rax,%rbx
	callq F_1
	movl $5,%r10d
	movl $11,%edi
	movq %rbx,(DATA_22)(%rip)
	movw %r10w,(DATA_23)(%rip)
	movb $1,(DATA_24)(%rip)
	callq malloc
	movl $11,%edx
	movl $CONST_9,%esi
	movq %rax,%rdi
	movq %rax,%rbx
	callq F_1
	movl $11,%r11d
	movl $4,%edi
	movq %rbx,(DATA_25)(%rip)
	movw %r11w,(DATA_26)(%rip)
	movb $1,(DATA_27)(%rip)
	callq malloc
	movl $4,%edx
	movl $CONST_10,%esi
	movq %rax,%rbx
	movq %rax,%rdi
	callq F_1
	movq %rbx,(DATA_28)(%rip)
	movl $7,%edi
	movl $4,%ebx
	movw %bx,(DATA_29)(%rip)
	movb $1,(DATA_30)(%rip)
	callq malloc
	movl $7,%edx
	movl $CONST_11,%esi
	movq %rax,%rdi
	movq %rax,%rbx
	callq F_1
	movl $7,%eax
	movl $8,%edi
	movq %rbx,(DATA_31)(%rip)
	movw %ax,(DATA_32)(%rip)
	movb $1,(DATA_33)(%rip)
	callq malloc
	movl $8,%edx
	movl $CONST_12,%esi
	movq %rax,%rdi
	movq %rax,%rbx
	callq F_1
	movl $8,%eax
	movl $13,%edi
	movq %rbx,(DATA_34)(%rip)
	movw %ax,(DATA_35)(%rip)
	movb $1,(DATA_36)(%rip)
	callq malloc
	movl $13,%edx
	movl $CONST_13,%esi
	movq %rax,%rdi
	movq %rax,%rbx
	callq F_1
	movl $13,%eax
	movl $10,%edi
	movq %rbx,(DATA_37)(%rip)
	movw %ax,(DATA_38)(%rip)
	movb $1,(DATA_39)(%rip)
	callq malloc
	movl $10,%edx
	movl $CONST_14,%esi
	movq %rax,%rdi
	movq %rax,%rbx
	callq F_1
	movl $10,%eax
	movl $10,%edi
	movq %rbx,(DATA_40)(%rip)
	movw %ax,(DATA_41)(%rip)
	movb $1,(DATA_42)(%rip)
	callq malloc
	movl $10,%edx
	movl $CONST_15,%esi
	movq %rax,%rdi
	movq %rax,%rbx
	callq F_1
	movl $10,%eax
	movl $33,%edi
	movq %rbx,(DATA_43)(%rip)
	movw %ax,(DATA_44)(%rip)
	movb $1,(DATA_45)(%rip)
	callq malloc
	movl $CONST_16,%esi
	movl $33,%edx
	movq %rax,%rdi
	movq %rax,%rbx
	callq F_1
	movl $33,%edx
	movl $8,%edi
	movq %rbx,(DATA_46)(%rip)
	movw %dx,(DATA_47)(%rip)
	movb $1,(DATA_48)(%rip)
	callq malloc
	movl $8,%edx
	movl $CONST_17,%esi
	movq %rax,%rdi
	movq %rax,%rbx
	callq F_1
	movl $8,%ecx
	movl $11,%edi
	movq %rbx,(DATA_49)(%rip)
	movw %cx,(DATA_50)(%rip)
	movb $1,(DATA_51)(%rip)
	callq malloc
	movl $11,%edx
	movl $CONST_18,%esi
	movq %rax,%rdi
	movq %rax,%rbx
	callq F_1
	movl $11,%esi
	movl $6,%edi
	movq %rbx,(DATA_52)(%rip)
	movw %si,(DATA_53)(%rip)
	movb $1,(DATA_54)(%rip)
	callq malloc
	movl $6,%edx
	movl $CONST_19,%esi
	movq %rax,%rdi
	movq %rax,%rbx
	callq F_1
	movl $6,%edi
	movq %rbx,(DATA_55)(%rip)
	movw %di,(DATA_56)(%rip)
	movl $7,%edi
	movb $1,(DATA_57)(%rip)
	callq malloc
	movl $7,%edx
	movl $CONST_20,%esi
	movq %rax,%rdi
	movq %rax,%rbx
	callq F_1
	movl $7,%r8d
	movl $7,%edi
	movq %rbx,(DATA_58)(%rip)
	movw %r8w,(DATA_59)(%rip)
	movb $1,(DATA_60)(%rip)
	callq malloc
	movl $7,%edx
	movl $CONST_21,%esi
	movq %rax,%rdi
	movq %rax,%rbx
	callq F_1
	movl $7,%r9d
	movl $3,%edi
	movq %rbx,(DATA_61)(%rip)
	movw %r9w,(DATA_62)(%rip)
	movb $1,(DATA_63)(%rip)
	callq malloc
	movl $3,%edx
	movl $CONST_22,%esi
	movq %rax,%rdi
	movq %rax,%rbx
	callq F_1
	movl $3,%r10d
	movl $19,%edi
	movq %rbx,(DATA_64)(%rip)
	movw %r10w,(DATA_65)(%rip)
	movb $1,(DATA_66)(%rip)
	callq malloc
	movl $19,%edx
	movl $CONST_23,%esi
	movq %rax,%rdi
	movq %rax,%rbx
	callq F_1
	movl $19,%r11d
	movl $24,%edi
	movq %rbx,(DATA_67)(%rip)
	movw %r11w,(DATA_68)(%rip)
	movb $1,(DATA_69)(%rip)
	callq malloc
	movl $24,%edx
	movl $CONST_24,%esi
	movq %rax,%rbx
	movq %rax,%rdi
	callq F_1
	movq %rbx,(DATA_70)(%rip)
	movl $9,%edi
	movl $24,%ebx
	movw %bx,(DATA_71)(%rip)
	movb $1,(DATA_72)(%rip)
	callq malloc
	movl $9,%edx
	movl $CONST_25,%esi
	movq %rax,%rdi
	movq %rax,%rbx
	callq F_1
	movl $9,%eax
	movl $16,%edi
	movq %rbx,(DATA_73)(%rip)
	movw %ax,(DATA_74)(%rip)
	movb $1,(DATA_75)(%rip)
	callq malloc
	movl $16,%edx
	movl $CONST_26,%esi
	movq %rax,%rdi
	movq %rax,%rbx
	callq F_1
	movl $16,%eax
	movl $22,%edi
	movq %rbx,(DATA_76)(%rip)
	movw %ax,(DATA_77)(%rip)
	movb $1,(DATA_78)(%rip)
	callq malloc
	movl $22,%edx
	movl $CONST_27,%esi
	movq %rax,%rdi
	movq %rax,%rbx
	callq F_1
	movl $22,%eax
	movl $21,%edi
	movq %rbx,(DATA_79)(%rip)
	movw %ax,(DATA_80)(%rip)
	movb $1,(DATA_81)(%rip)
	callq malloc
	movl $21,%edx
	movl $CONST_28,%esi
	movq %rax,%rdi
	movq %rax,%rbx
	callq F_1
	movl $21,%eax
	movl $17,%edi
	movq %rbx,(DATA_82)(%rip)
	movw %ax,(DATA_83)(%rip)
	movb $1,(DATA_84)(%rip)
	callq malloc
	movl $17,%edx
	movl $CONST_29,%esi
	movq %rax,%rdi
	movq %rax,%rbx
	callq F_1
	movl $17,%eax
	movl $12,%edi
	movq %rbx,(DATA_85)(%rip)
	movw %ax,(DATA_86)(%rip)
	movb $1,(DATA_87)(%rip)
	callq malloc
	movl $CONST_30,%esi
	movl $12,%edx
	movq %rax,%rdi
	movq %rax,%rbx
	callq F_1
	movl $12,%edx
	movl $23,%edi
	movq %rbx,(DATA_88)(%rip)
	movw %dx,(DATA_89)(%rip)
	movb $1,(DATA_90)(%rip)
	callq malloc
	movl $23,%edx
	movl $CONST_31,%esi
	movq %rax,%rdi
	movq %rax,%rbx
	callq F_1
	movl $23,%ecx
	movl $83,%edi
	movq %rbx,(DATA_91)(%rip)
	movw %cx,(DATA_92)(%rip)
	movb $1,(DATA_93)(%rip)
	callq malloc
	movl $83,%edx
	movl $CONST_32,%esi
	movq %rax,%rdi
	movq %rax,%rbx
	callq F_1
	movl $83,%esi
	movl $32,%edi
	movq %rbx,(DATA_94)(%rip)
	movw %si,(DATA_95)(%rip)
	movb $1,(DATA_96)(%rip)
	callq malloc
	movl $32,%edx
	movl $CONST_33,%esi
	movq %rax,%rdi
	movq %rax,%rbx
	callq F_1
	movl $32,%edi
	movq %rbx,(DATA_97)(%rip)
	movw %di,(DATA_98)(%rip)
	movl $48,%edi
	movb $1,(DATA_99)(%rip)
	callq malloc
	movl $48,%edx
	movl $CONST_34,%esi
	movq %rax,%rdi
	movq %rax,%rbx
	callq F_1
	movl $48,%r8d
	movl $12,%edi
	movq %rbx,(DATA_100)(%rip)
	movw %r8w,(DATA_101)(%rip)
	movb $1,(DATA_102)(%rip)
	callq malloc
	movl $12,%edx
	movl $CONST_35,%esi
	movq %rax,%rdi
	movq %rax,%rbx
	callq F_1
	movl $12,%r9d
	movl $9,%edi
	movq %rbx,(DATA_103)(%rip)
	movw %r9w,(DATA_104)(%rip)
	movb $1,(DATA_105)(%rip)
	callq malloc
	movl $9,%edx
	movl $CONST_36,%esi
	movq %rax,%rdi
	movq %rax,%rbx
	callq F_1
	movl $9,%r10d
	movl $10,%edi
	movq %rbx,(DATA_106)(%rip)
	movw %r10w,(DATA_107)(%rip)
	movb $1,(DATA_108)(%rip)
	callq malloc
	movl $10,%edx
	movl $CONST_37,%esi
	movq %rax,%rdi
	movq %rax,%rbx
	callq F_1
	movl $10,%r11d
	movl $12,%edi
	movq %rbx,(DATA_109)(%rip)
	movw %r11w,(DATA_110)(%rip)
	movb $1,(DATA_111)(%rip)
	callq malloc
	movl $12,%edx
	movl $CONST_38,%esi
	movq %rax,%rbx
	movq %rax,%rdi
	callq F_1
	movq %rbx,(DATA_112)(%rip)
	movl $16,%edi
	movl $12,%ebx
	movw %bx,(DATA_113)(%rip)
	movb $1,(DATA_114)(%rip)
	callq malloc
	movl $16,%edx
	movl $CONST_39,%esi
	movq %rax,%rdi
	movq %rax,%rbx
	callq F_1
	movl $16,%eax
	movl $19,%edi
	movq %rbx,(DATA_115)(%rip)
	movw %ax,(DATA_116)(%rip)
	movb $1,(DATA_117)(%rip)
	callq malloc
	movl $19,%edx
	movl $CONST_40,%esi
	movq %rax,%rdi
	movq %rax,%rbx
	callq F_1
	movl $19,%eax
	movl $8,%edi
	movq %rbx,(DATA_118)(%rip)
	movw %ax,(DATA_119)(%rip)
	movb $1,(DATA_120)(%rip)
	callq malloc
	movl $8,%edx
	movl $CONST_41,%esi
	movq %rax,%rdi
	movq %rax,%rbx
	callq F_1
	movl $8,%eax
	movl $11,%edi
	movq %rbx,(DATA_121)(%rip)
	movw %ax,(DATA_122)(%rip)
	movb $1,(DATA_123)(%rip)
	callq malloc
	movl $11,%edx
	movl $CONST_42,%esi
	movq %rax,%rdi
	movq %rax,%rbx
	callq F_1
	movl $11,%eax
	movl $12,%edi
	movq %rbx,(DATA_124)(%rip)
	movw %ax,(DATA_125)(%rip)
	movb $1,(DATA_126)(%rip)
	callq malloc
	movl $12,%edx
	movl $CONST_43,%esi
	movq %rax,%rdi
	movq %rax,%rbx
	callq F_1
	movl $12,%eax
	movl $18,%edi
	movq %rbx,(DATA_127)(%rip)
	movw %ax,(DATA_128)(%rip)
	movb $1,(DATA_129)(%rip)
	callq malloc
	movl $CONST_44,%esi
	movl $18,%edx
	movq %rax,%rdi
	movq %rax,%rbx
	callq F_1
	movl $18,%edx
	movl $25,%edi
	movq %rbx,(DATA_130)(%rip)
	movw %dx,(DATA_131)(%rip)
	movb $1,(DATA_132)(%rip)
	callq malloc
	movl $25,%edx
	movl $CONST_45,%esi
	movq %rax,%rdi
	movq %rax,%rbx
	callq F_1
	movl $25,%ecx
	movl $111,%edi
	movq %rbx,(DATA_133)(%rip)
	movw %cx,(DATA_134)(%rip)
	movb $1,(DATA_135)(%rip)
	callq malloc
	movl $111,%edx
	movl $CONST_46,%esi
	movq %rax,%rdi
	movq %rax,%rbx
	callq F_1
	movl $111,%esi
	movl $111,%edi
	movq %rbx,(DATA_136)(%rip)
	movw %si,(DATA_137)(%rip)
	movb $1,(DATA_138)(%rip)
	callq malloc
	movl $111,%edx
	movl $CONST_47,%esi
	movq %rax,%rdi
	movq %rax,%rbx
	callq F_1
	movl $111,%edi
	movq %rbx,(DATA_139)(%rip)
	movw %di,(DATA_140)(%rip)
	movl $110,%edi
	movb $1,(DATA_141)(%rip)
	callq malloc
	movl $110,%edx
	movl $CONST_48,%esi
	movq %rax,%rdi
	movq %rax,%rbx
	callq F_1
	movl $110,%r8d
	movl $110,%edi
	movq %rbx,(DATA_142)(%rip)
	movw %r8w,(DATA_143)(%rip)
	movb $1,(DATA_144)(%rip)
	callq malloc
	movl $110,%edx
	movl $CONST_49,%esi
	movq %rax,%rdi
	movq %rax,%rbx
	callq F_1
	movl $110,%r9d
	movl $117,%edi
	movq %rbx,(DATA_145)(%rip)
	movw %r9w,(DATA_146)(%rip)
	movb $1,(DATA_147)(%rip)
	callq malloc
	movl $117,%edx
	movl $CONST_50,%esi
	movq %rax,%rdi
	movq %rax,%rbx
	callq F_1
	movl $117,%r10d
	movq %rbx,(DATA_148)(%rip)
	popq %rbx
	movw %r10w,(DATA_149)(%rip)
	movb $1,(DATA_150)(%rip)
	retq

CONSTANTS:
CONST_1:
	.string "ALA\fAJCLEGOG\fAMO\""
CONST_2:
	.string "\"5"
CONST_3:
	.string "PGRMPV\fAJCLEGOG\fAMO\""
CONST_4:
	.byte 0x99
	.byte 0xc7
	.byte 0x0
CONST_5:
	.byte 0x4e
	.byte 0x4b
	.byte 0x51
	.byte 0x56
	.byte 0x47
	.byte 0x4c
	.byte 0x4b
	.byte 0x4c
	.byte 0x45
	.byte 0x2
	.byte 0x56
	.byte 0x57
	.byte 0x4c
	.byte 0x12
	.byte 0x22
	.byte 0x0
CONST_6:
	.byte 0x4a
	.byte 0x56
	.byte 0x56
	.byte 0x52
	.byte 0x51
	.byte 0x18
	.byte 0xd
	.byte 0xd
	.byte 0x5b
	.byte 0x4d
	.byte 0x57
	.byte 0x56
	.byte 0x57
	.byte 0xc
	.byte 0x40
	.byte 0x47
	.byte 0xd
	.byte 0x46
	.byte 0x73
	.byte 0x55
	.byte 0x16
	.byte 0x55
	.byte 0x1b
	.byte 0x75
	.byte 0x45
	.byte 0x7a
	.byte 0x41
	.byte 0x73
	.byte 0x22
	.byte 0x0
CONST_7:
	.string "\rRPMA\r\""
CONST_8:
	.string "\rGZG\""
CONST_9:
	.byte 0x2
	.byte 0xa
	.byte 0x46
	.byte 0x47
	.byte 0x4e
	.byte 0x47
	.byte 0x56
	.byte 0x47
	.byte 0x46
	.byte 0xb
	.byte 0x22
	.byte 0x0
CONST_10:
	.string "\rDF\""
CONST_11:
	.string "\fCLKOG\""
CONST_12:
	.string "\rQVCVWQ\""
CONST_13:
	.byte 0x70
	.byte 0x67
	.byte 0x72
	.byte 0x6d
	.byte 0x70
	.byte 0x76
	.byte 0x2
	.byte 0x7
	.byte 0x51
	.byte 0x18
	.byte 0x7
	.byte 0x51
	.byte 0x22
	.byte 0x0
CONST_14:
	.string "jvvrdnmmf\""
CONST_15:
	.string "nmnlmevdm\""
CONST_16:
	.byte 0x7e
	.byte 0x5a
	.byte 0x17
	.byte 0x1a
	.byte 0x7e
	.byte 0x5a
	.byte 0x16
	.byte 0x66
	.byte 0x7e
	.byte 0x5a
	.byte 0x16
	.byte 0x67
	.byte 0x7e
	.byte 0x5a
	.byte 0x16
	.byte 0x67
	.byte 0x7e
	.byte 0x5a
	.byte 0x16
	.byte 0x11
	.byte 0x7e
	.byte 0x5a
	.byte 0x17
	.byte 0x12
	.byte 0x7e
	.byte 0x5a
	.byte 0x16
	.byte 0x14
	.byte 0x7e
	.byte 0x5a
	.byte 0x10
	.byte 0x10
	.byte 0x22
	.byte 0x0
	.byte 0x0
	.byte 0x0
	.byte 0x0
	.byte 0x0
	.byte 0x0
	.byte 0x0
CONST_17:
	.string "XMNNCPF\""
CONST_18:
	.string "egvnmacnkr\""
CONST_19:
	.string "QJGNN\""
CONST_20:
	.string "GLC@NG\""
CONST_21:
	.string "Q[QVGO\""
CONST_22:
	.string "QJ\""
CONST_23:
	.byte 0xd
	.byte 0x40
	.byte 0x4b
	.byte 0x4c
	.byte 0xd
	.byte 0x40
	.byte 0x57
	.byte 0x51
	.byte 0x5b
	.byte 0x40
	.byte 0x4d
	.byte 0x5a
	.byte 0x2
	.byte 0x6f
	.byte 0x6b
	.byte 0x70
	.byte 0x63
	.byte 0x6b
	.byte 0x22
	.byte 0x0
CONST_24:
	.byte 0x6f
	.byte 0x6b
	.byte 0x70
	.byte 0x63
	.byte 0x6b
	.byte 0x18
	.byte 0x2
	.byte 0x43
	.byte 0x52
	.byte 0x52
	.byte 0x4e
	.byte 0x47
	.byte 0x56
	.byte 0x2
	.byte 0x4c
	.byte 0x4d
	.byte 0x56
	.byte 0x2
	.byte 0x44
	.byte 0x4d
	.byte 0x57
	.byte 0x4c
	.byte 0x46
	.byte 0x22
	.byte 0x0
CONST_25:
	.string "LAMPPGAV\""
CONST_26:
	.byte 0xd
	.byte 0x40
	.byte 0x4b
	.byte 0x4c
	.byte 0xd
	.byte 0x40
	.byte 0x57
	.byte 0x51
	.byte 0x5b
	.byte 0x40
	.byte 0x4d
	.byte 0x5a
	.byte 0x2
	.byte 0x52
	.byte 0x51
	.byte 0x22
	.byte 0x0
CONST_27:
	.byte 0xd
	.byte 0x40
	.byte 0x4b
	.byte 0x4c
	.byte 0xd
	.byte 0x40
	.byte 0x57
	.byte 0x51
	.byte 0x5b
	.byte 0x40
	.byte 0x4d
	.byte 0x5a
	.byte 0x2
	.byte 0x49
	.byte 0x4b
	.byte 0x4e
	.byte 0x4e
	.byte 0x2
	.byte 0xf
	.byte 0x1b
	.byte 0x2
	.byte 0x22
	.byte 0x0
CONST_28:
	.byte 0x76
	.byte 0x71
	.byte 0x4d
	.byte 0x57
	.byte 0x50
	.byte 0x41
	.byte 0x47
	.byte 0x2
	.byte 0x67
	.byte 0x4c
	.byte 0x45
	.byte 0x4b
	.byte 0x4c
	.byte 0x47
	.byte 0x2
	.byte 0x73
	.byte 0x57
	.byte 0x47
	.byte 0x50
	.byte 0x5b
	.byte 0x22
	.byte 0x0
CONST_29:
	.string "\rGVA\rPGQMNT\fAMLD\""
CONST_30:
	.byte 0x4c
	.byte 0x43
	.byte 0x4f
	.byte 0x47
	.byte 0x51
	.byte 0x47
	.byte 0x50
	.byte 0x54
	.byte 0x47
	.byte 0x50
	.byte 0x2
	.byte 0x22
	.byte 0x0
CONST_31:
	.byte 0x61
	.byte 0x4d
	.byte 0x4c
	.byte 0x4c
	.byte 0x47
	.byte 0x41
	.byte 0x56
	.byte 0x4b
	.byte 0x4d
	.byte 0x4c
	.byte 0x18
	.byte 0x2
CONST_32:
	.byte 0x63
	.byte 0x41
	.byte 0x41
	.byte 0x47
	.byte 0x52
	.byte 0x56
	.byte 0x18
	.byte 0x2
	.byte 0x56
	.byte 0x47
	.byte 0x5a
	.byte 0x56
	.byte 0xd
	.byte 0x4a
	.byte 0x56
	.byte 0x4f
	.byte 0x4e
	.byte 0xe
	.byte 0x43
	.byte 0x52
	.byte 0x52
	.byte 0x4e
	.byte 0x4b
	.byte 0x41
	.byte 0x43
	.byte 0x56
	.byte 0x4b
	.byte 0x4d
	.byte 0x4c
	.byte 0xd
	.byte 0x5a
	.byte 0x4a
	.byte 0x56
	.byte 0x4f
	.byte 0x4e
	.byte 0x9
	.byte 0x5a
	.byte 0x4f
	.byte 0x4e
	.byte 0xe
	.byte 0x43
	.byte 0x52
	.byte 0x52
	.byte 0x4e
	.byte 0x4b
	.byte 0x41
	.byte 0x43
	.byte 0x56
	.byte 0x4b
	.byte 0x4d
	.byte 0x4c
	.byte 0xd
	.byte 0x5a
	.byte 0x4f
	.byte 0x4e
	.byte 0x19
	.byte 0x53
	.byte 0x1f
	.byte 0x12
	.byte 0xc
	.byte 0x1b
	.byte 0xe
	.byte 0x4b
	.byte 0x4f
	.byte 0x43
	.byte 0x45
	.byte 0x47
	.byte 0xd
	.byte 0x55
	.byte 0x47
	.byte 0x40
	.byte 0x52
	.byte 0xe
	.byte 0x8
	.byte 0xd
	.byte 0x8
	.byte 0x19
	.byte 0x53
	.byte 0x1f
	.byte 0x12
	.byte 0xc
	.byte 0x1a
	.byte 0x22
	.byte 0x0
	.byte 0x0
	.byte 0x0
	.byte 0x0
	.byte 0x0
CONST_33:
	.byte 0x63
	.byte 0x41
	.byte 0x41
	.byte 0x47
	.byte 0x52
	.byte 0x56
	.byte 0xf
	.byte 0x6e
	.byte 0x43
	.byte 0x4c
	.byte 0x45
	.byte 0x57
	.byte 0x43
	.byte 0x45
	.byte 0x47
	.byte 0x18
	.byte 0x2
	.byte 0x47
	.byte 0x4c
	.byte 0xf
	.byte 0x77
	.byte 0x71
	.byte 0xe
	.byte 0x47
	.byte 0x4c
	.byte 0x19
	.byte 0x53
	.byte 0x1f
	.byte 0x12
	.byte 0xc
	.byte 0x1a
	.byte 0x22
	.byte 0x0
	.byte 0x0
	.byte 0x0
	.byte 0x0
	.byte 0x0
	.byte 0x0
	.byte 0x0
	.byte 0x0
CONST_34:
	.byte 0x61
	.byte 0x4d
	.byte 0x4c
	.byte 0x56
	.byte 0x47
	.byte 0x4c
	.byte 0x56
	.byte 0xf
	.byte 0x76
	.byte 0x5b
	.byte 0x52
	.byte 0x47
	.byte 0x18
	.byte 0x2
	.byte 0x43
	.byte 0x52
	.byte 0x52
	.byte 0x4e
	.byte 0x4b
	.byte 0x41
	.byte 0x43
	.byte 0x56
	.byte 0x4b
	.byte 0x4d
	.byte 0x4c
	.byte 0xd
	.byte 0x5a
	.byte 0xf
	.byte 0x55
	.byte 0x55
	.byte 0x55
	.byte 0xf
	.byte 0x44
	.byte 0x4d
	.byte 0x50
	.byte 0x4f
	.byte 0xf
	.byte 0x57
	.byte 0x50
	.byte 0x4e
	.byte 0x47
	.byte 0x4c
	.byte 0x41
	.byte 0x4d
	.byte 0x46
	.byte 0x47
	.byte 0x46
	.byte 0x22
	.byte 0x0
	.byte 0x0
	.byte 0x0
	.byte 0x0
	.byte 0x0
	.byte 0x0
	.byte 0x0
	.byte 0x0
CONST_35:
	.byte 0x51
	.byte 0x47
	.byte 0x56
	.byte 0x61
	.byte 0x4d
	.byte 0x4d
	.byte 0x49
	.byte 0x4b
	.byte 0x47
	.byte 0xa
	.byte 0x5
	.byte 0x22
	.byte 0x0
CONST_36:
	.byte 0x50
	.byte 0x47
	.byte 0x44
	.byte 0x50
	.byte 0x47
	.byte 0x51
	.byte 0x4a
	.byte 0x18
	.byte 0x22
	.byte 0x0
CONST_37:
	.byte 0x4e
	.byte 0x4d
	.byte 0x41
	.byte 0x43
	.byte 0x56
	.byte 0x4b
	.byte 0x4d
	.byte 0x4c
	.byte 0x18
	.byte 0x22
	.byte 0x0
CONST_38:
	.byte 0x51
	.byte 0x47
	.byte 0x56
	.byte 0xf
	.byte 0x41
	.byte 0x4d
	.byte 0x4d
	.byte 0x49
	.byte 0x4b
	.byte 0x47
	.byte 0x18
	.byte 0x22
	.byte 0x0
CONST_39:
	.byte 0x41
	.byte 0x4d
	.byte 0x4c
	.byte 0x56
	.byte 0x47
	.byte 0x4c
	.byte 0x56
	.byte 0xf
	.byte 0x4e
	.byte 0x47
	.byte 0x4c
	.byte 0x45
	.byte 0x56
	.byte 0x4a
	.byte 0x18
	.byte 0x22
	.byte 0x0
CONST_40:
	.byte 0x56
	.byte 0x50
	.byte 0x43
	.byte 0x4c
	.byte 0x51
	.byte 0x44
	.byte 0x47
	.byte 0x50
	.byte 0xf
	.byte 0x47
	.byte 0x4c
	.byte 0x41
	.byte 0x4d
	.byte 0x46
	.byte 0x4b
	.byte 0x4c
	.byte 0x45
	.byte 0x18
	.byte 0x22
	.byte 0x0
CONST_41:
	.string "AJWLIGF\""
CONST_42:
	.byte 0x49
	.byte 0x47
	.byte 0x47
	.byte 0x52
	.byte 0xf
	.byte 0x43
	.byte 0x4e
	.byte 0x4b
	.byte 0x54
	.byte 0x47
	.byte 0x22
	.byte 0x0
CONST_43:
	.byte 0x41
	.byte 0x4d
	.byte 0x4c
	.byte 0x4c
	.byte 0x47
	.byte 0x41
	.byte 0x56
	.byte 0x4b
	.byte 0x4d
	.byte 0x4c
	.byte 0x18
	.byte 0x22
	.byte 0x0
CONST_44:
	.byte 0x51
	.byte 0x47
	.byte 0x50
	.byte 0x54
	.byte 0x47
	.byte 0x50
	.byte 0x18
	.byte 0x2
	.byte 0x46
	.byte 0x4d
	.byte 0x51
	.byte 0x43
	.byte 0x50
	.byte 0x50
	.byte 0x47
	.byte 0x51
	.byte 0x56
	.byte 0x22
	.byte 0x0
CONST_45:
	.byte 0x51
	.byte 0x47
	.byte 0x50
	.byte 0x54
	.byte 0x47
	.byte 0x50
	.byte 0x18
	.byte 0x2
	.byte 0x41
	.byte 0x4e
	.byte 0x4d
	.byte 0x57
	.byte 0x46
	.byte 0x44
	.byte 0x4e
	.byte 0x43
	.byte 0x50
	.byte 0x47
	.byte 0xf
	.byte 0x4c
	.byte 0x45
	.byte 0x4b
	.byte 0x4c
	.byte 0x5a
	.byte 0x22
	.byte 0x0
	.byte 0x0
	.byte 0x0
	.byte 0x0
	.byte 0x0
	.byte 0x0
	.byte 0x0
CONST_46:
	.byte 0x6f
	.byte 0x4d
	.byte 0x58
	.byte 0x4b
	.byte 0x4e
	.byte 0x4e
	.byte 0x43
	.byte 0xd
	.byte 0x17
	.byte 0xc
	.byte 0x12
	.byte 0x2
	.byte 0xa
	.byte 0x75
	.byte 0x4b
	.byte 0x4c
	.byte 0x46
	.byte 0x4d
	.byte 0x55
	.byte 0x51
	.byte 0x2
	.byte 0x6c
	.byte 0x76
	.byte 0x2
	.byte 0x13
	.byte 0x12
	.byte 0xc
	.byte 0x12
	.byte 0x19
	.byte 0x2
	.byte 0x75
	.byte 0x6d
	.byte 0x75
	.byte 0x14
	.byte 0x16
	.byte 0xb
	.byte 0x2
	.byte 0x63
	.byte 0x52
	.byte 0x52
	.byte 0x4e
	.byte 0x47
	.byte 0x75
	.byte 0x47
	.byte 0x40
	.byte 0x69
	.byte 0x4b
	.byte 0x56
	.byte 0xd
	.byte 0x17
	.byte 0x11
	.byte 0x15
	.byte 0xc
	.byte 0x11
	.byte 0x14
	.byte 0x2
	.byte 0xa
	.byte 0x69
	.byte 0x6a
	.byte 0x76
	.byte 0x6f
	.byte 0x6e
	.byte 0xe
	.byte 0x2
	.byte 0x4e
	.byte 0x4b
	.byte 0x49
	.byte 0x47
	.byte 0x2
	.byte 0x65
	.byte 0x47
	.byte 0x41
	.byte 0x49
	.byte 0x4d
	.byte 0xb
	.byte 0x2
	.byte 0x61
	.byte 0x4a
	.byte 0x50
	.byte 0x4d
	.byte 0x4f
	.byte 0x47
	.byte 0xd
	.byte 0x17
	.byte 0x13
	.byte 0xc
	.byte 0x12
	.byte 0xc
	.byte 0x10
	.byte 0x15
	.byte 0x12
	.byte 0x16
	.byte 0xc
	.byte 0x13
	.byte 0x12
	.byte 0x11
	.byte 0x2
	.byte 0x71
	.byte 0x43
	.byte 0x44
	.byte 0x43
	.byte 0x50
	.byte 0x4b
	.byte 0xd
	.byte 0x17
	.byte 0x11
	.byte 0x15
	.byte 0xc
	.byte 0x11
	.byte 0x14
	.byte 0x22
	.byte 0x0
CONST_47:
	.byte 0x6f
	.byte 0x4d
	.byte 0x58
	.byte 0x4b
	.byte 0x4e
	.byte 0x4e
	.byte 0x43
	.byte 0xd
	.byte 0x17
	.byte 0xc
	.byte 0x12
	.byte 0x2
	.byte 0xa
	.byte 0x75
	.byte 0x4b
	.byte 0x4c
	.byte 0x46
	.byte 0x4d
	.byte 0x55
	.byte 0x51
	.byte 0x2
	.byte 0x6c
	.byte 0x76
	.byte 0x2
	.byte 0x13
	.byte 0x12
	.byte 0xc
	.byte 0x12
	.byte 0x19
	.byte 0x2
	.byte 0x75
	.byte 0x6d
	.byte 0x75
	.byte 0x14
	.byte 0x16
	.byte 0xb
	.byte 0x2
	.byte 0x63
	.byte 0x52
	.byte 0x52
	.byte 0x4e
	.byte 0x47
	.byte 0x75
	.byte 0x47
	.byte 0x40
	.byte 0x69
	.byte 0x4b
	.byte 0x56
	.byte 0xd
	.byte 0x17
	.byte 0x11
	.byte 0x15
	.byte 0xc
	.byte 0x11
	.byte 0x14
	.byte 0x2
	.byte 0xa
	.byte 0x69
	.byte 0x6a
	.byte 0x76
	.byte 0x6f
	.byte 0x6e
	.byte 0xe
	.byte 0x2
	.byte 0x4e
	.byte 0x4b
	.byte 0x49
	.byte 0x47
	.byte 0x2
	.byte 0x65
	.byte 0x47
	.byte 0x41
	.byte 0x49
	.byte 0x4d
	.byte 0xb
	.byte 0x2
	.byte 0x61
	.byte 0x4a
	.byte 0x50
	.byte 0x4d
	.byte 0x4f
	.byte 0x47
	.byte 0xd
	.byte 0x17
	.byte 0x10
	.byte 0xc
	.byte 0x12
	.byte 0xc
	.byte 0x10
	.byte 0x15
	.byte 0x16
	.byte 0x11
	.byte 0xc
	.byte 0x13
	.byte 0x13
	.byte 0x14
	.byte 0x2
	.byte 0x71
	.byte 0x43
	.byte 0x44
	.byte 0x43
	.byte 0x50
	.byte 0x4b
	.byte 0xd
	.byte 0x17
	.byte 0x11
	.byte 0x15
	.byte 0xc
	.byte 0x11
	.byte 0x14
	.byte 0x22
	.byte 0x0
CONST_48:
	.byte 0x6f
	.byte 0x4d
	.byte 0x58
	.byte 0x4b
	.byte 0x4e
	.byte 0x4e
	.byte 0x43
	.byte 0xd
	.byte 0x17
	.byte 0xc
	.byte 0x12
	.byte 0x2
	.byte 0xa
	.byte 0x75
	.byte 0x4b
	.byte 0x4c
	.byte 0x46
	.byte 0x4d
	.byte 0x55
	.byte 0x51
	.byte 0x2
	.byte 0x6c
	.byte 0x76
	.byte 0x2
	.byte 0x14
	.byte 0xc
	.byte 0x13
	.byte 0x19
	.byte 0x2
	.byte 0x75
	.byte 0x6d
	.byte 0x75
	.byte 0x14
	.byte 0x16
	.byte 0xb
	.byte 0x2
	.byte 0x63
	.byte 0x52
	.byte 0x52
	.byte 0x4e
	.byte 0x47
	.byte 0x75
	.byte 0x47
	.byte 0x40
	.byte 0x69
	.byte 0x4b
	.byte 0x56
	.byte 0xd
	.byte 0x17
	.byte 0x11
	.byte 0x15
	.byte 0xc
	.byte 0x11
	.byte 0x14
	.byte 0x2
	.byte 0xa
	.byte 0x69
	.byte 0x6a
	.byte 0x76
	.byte 0x6f
	.byte 0x6e
	.byte 0xe
	.byte 0x2
	.byte 0x4e
	.byte 0x4b
	.byte 0x49
	.byte 0x47
	.byte 0x2
	.byte 0x65
	.byte 0x47
	.byte 0x41
	.byte 0x49
	.byte 0x4d
	.byte 0xb
	.byte 0x2
	.byte 0x61
	.byte 0x4a
	.byte 0x50
	.byte 0x4d
	.byte 0x4f
	.byte 0x47
	.byte 0xd
	.byte 0x17
	.byte 0x13
	.byte 0xc
	.byte 0x12
	.byte 0xc
	.byte 0x10
	.byte 0x15
	.byte 0x12
	.byte 0x16
	.byte 0xc
	.byte 0x13
	.byte 0x12
	.byte 0x11
	.byte 0x2
	.byte 0x71
	.byte 0x43
	.byte 0x44
	.byte 0x43
	.byte 0x50
	.byte 0x4b
	.byte 0xd
	.byte 0x17
	.byte 0x11
	.byte 0x15
	.byte 0xc
	.byte 0x11
	.byte 0x14
	.byte 0x22
	.byte 0x0
	.byte 0x0
CONST_49:
	.byte 0x6f
	.byte 0x4d
	.byte 0x58
	.byte 0x4b
	.byte 0x4e
	.byte 0x4e
	.byte 0x43
	.byte 0xd
	.byte 0x17
	.byte 0xc
	.byte 0x12
	.byte 0x2
	.byte 0xa
	.byte 0x75
	.byte 0x4b
	.byte 0x4c
	.byte 0x46
	.byte 0x4d
	.byte 0x55
	.byte 0x51
	.byte 0x2
	.byte 0x6c
	.byte 0x76
	.byte 0x2
	.byte 0x14
	.byte 0xc
	.byte 0x13
	.byte 0x19
	.byte 0x2
	.byte 0x75
	.byte 0x6d
	.byte 0x75
	.byte 0x14
	.byte 0x16
	.byte 0xb
	.byte 0x2
	.byte 0x63
	.byte 0x52
	.byte 0x52
	.byte 0x4e
	.byte 0x47
	.byte 0x75
	.byte 0x47
	.byte 0x40
	.byte 0x69
	.byte 0x4b
	.byte 0x56
	.byte 0xd
	.byte 0x17
	.byte 0x11
	.byte 0x15
	.byte 0xc
	.byte 0x11
	.byte 0x14
	.byte 0x2
	.byte 0xa
	.byte 0x69
	.byte 0x6a
	.byte 0x76
	.byte 0x6f
	.byte 0x6e
	.byte 0xe
	.byte 0x2
	.byte 0x4e
	.byte 0x4b
	.byte 0x49
	.byte 0x47
	.byte 0x2
	.byte 0x65
	.byte 0x47
	.byte 0x41
	.byte 0x49
	.byte 0x4d
	.byte 0xb
	.byte 0x2
	.byte 0x61
	.byte 0x4a
	.byte 0x50
	.byte 0x4d
	.byte 0x4f
	.byte 0x47
	.byte 0xd
	.byte 0x17
	.byte 0x10
	.byte 0xc
	.byte 0x12
	.byte 0xc
	.byte 0x10
	.byte 0x15
	.byte 0x16
	.byte 0x11
	.byte 0xc
	.byte 0x13
	.byte 0x13
	.byte 0x14
	.byte 0x2
	.byte 0x71
	.byte 0x43
	.byte 0x44
	.byte 0x43
	.byte 0x50
	.byte 0x4b
	.byte 0xd
	.byte 0x17
	.byte 0x11
	.byte 0x15
	.byte 0xc
	.byte 0x11
	.byte 0x14
	.byte 0x22
	.byte 0x0
	.byte 0x0
CONST_50:
	.byte 0x6f
	.byte 0x4d
	.byte 0x58
	.byte 0x4b
	.byte 0x4e
	.byte 0x4e
	.byte 0x43
	.byte 0xd
	.byte 0x17
	.byte 0xc
	.byte 0x12
	.byte 0x2
	.byte 0xa
	.byte 0x6f
	.byte 0x43
	.byte 0x41
	.byte 0x4b
	.byte 0x4c
	.byte 0x56
	.byte 0x4d
	.byte 0x51
	.byte 0x4a
	.byte 0x19
	.byte 0x2
	.byte 0x6b
	.byte 0x4c
	.byte 0x56
	.byte 0x47
	.byte 0x4e
	.byte 0x2
	.byte 0x6f
	.byte 0x43
	.byte 0x41
	.byte 0x2
	.byte 0x6d
	.byte 0x71
	.byte 0x2
	.byte 0x7a
	.byte 0x2
	.byte 0x13
	.byte 0x12
	.byte 0x7d
	.byte 0x13
	.byte 0x13
	.byte 0x7d
	.byte 0x14
	.byte 0xb
	.byte 0x2
	.byte 0x63
	.byte 0x52
	.byte 0x52
	.byte 0x4e
	.byte 0x47
	.byte 0x75
	.byte 0x47
	.byte 0x40
	.byte 0x69
	.byte 0x4b
	.byte 0x56
	.byte 0xd
	.byte 0x14
	.byte 0x12
	.byte 0x13
	.byte 0xc
	.byte 0x15
	.byte 0xc
	.byte 0x15
	.byte 0x2
	.byte 0xa
	.byte 0x69
	.byte 0x6a
	.byte 0x76
	.byte 0x6f
	.byte 0x6e
	.byte 0xe
	.byte 0x2
	.byte 0x4e
	.byte 0x4b
	.byte 0x49
	.byte 0x47
	.byte 0x2
	.byte 0x65
	.byte 0x47
	.byte 0x41
	.byte 0x49
	.byte 0x4d
	.byte 0xb
	.byte 0x2
	.byte 0x74
	.byte 0x47
	.byte 0x50
	.byte 0x51
	.byte 0x4b
	.byte 0x4d
	.byte 0x4c
	.byte 0xd
	.byte 0x1b
	.byte 0xc
	.byte 0x13
	.byte 0xc
	.byte 0x10
	.byte 0x2
	.byte 0x71
	.byte 0x43
	.byte 0x44
	.byte 0x43
	.byte 0x50
	.byte 0x4b
	.byte 0xd
	.byte 0x14
	.byte 0x12
	.byte 0x13
	.byte 0xc
	.byte 0x15
	.byte 0xc
	.byte 0x15
	.byte 0x22
	.byte 0x0
	.byte 0x0
	.byte 0x0

DATA:
DATA_1:
	.zero 8
DATA_2:
	.zero 2
DATA_3:
	.zero 6
DATA_4:
	.zero 8
DATA_5:
	.zero 2
DATA_6:
	.zero 6
DATA_7:
	.zero 8
DATA_8:
	.zero 2
DATA_9:
	.zero 6
DATA_10:
	.zero 8
DATA_11:
	.zero 2
DATA_12:
	.zero 6
DATA_13:
	.zero 8
DATA_14:
	.zero 2
DATA_15:
	.zero 6
DATA_16:
	.zero 8
DATA_17:
	.zero 2
DATA_18:
	.zero 6
DATA_19:
	.zero 8
DATA_20:
	.zero 2
DATA_21:
	.zero 6
DATA_22:
	.zero 8
DATA_23:
	.zero 2
DATA_24:
	.zero 6
DATA_25:
	.zero 8
DATA_26:
	.zero 2
DATA_27:
	.zero 6
DATA_28:
	.zero 8
DATA_29:
	.zero 2
DATA_30:
	.zero 6
DATA_31:
	.zero 8
DATA_32:
	.zero 2
DATA_33:
	.zero 6
DATA_34:
	.zero 8
DATA_35:
	.zero 2
DATA_36:
	.zero 6
DATA_37:
	.zero 8
DATA_38:
	.zero 2
DATA_39:
	.zero 6
DATA_40:
	.zero 8
DATA_41:
	.zero 2
DATA_42:
	.zero 6
DATA_43:
	.zero 8
DATA_44:
	.zero 2
DATA_45:
	.zero 6
DATA_46:
	.zero 8
DATA_47:
	.zero 2
DATA_48:
	.zero 6
DATA_49:
	.zero 8
DATA_50:
	.zero 2
DATA_51:
	.zero 6
DATA_52:
	.zero 8
DATA_53:
	.zero 2
DATA_54:
	.zero 6
DATA_55:
	.zero 8
DATA_56:
	.zero 2
DATA_57:
	.zero 6
DATA_58:
	.zero 8
DATA_59:
	.zero 2
DATA_60:
	.zero 6
DATA_61:
	.zero 8
DATA_62:
	.zero 2
DATA_63:
	.zero 6
DATA_64:
	.zero 8
DATA_65:
	.zero 2
DATA_66:
	.zero 6
DATA_67:
	.zero 8
DATA_68:
	.zero 2
DATA_69:
	.zero 6
DATA_70:
	.zero 8
DATA_71:
	.zero 2
DATA_72:
	.zero 6
DATA_73:
	.zero 8
DATA_74:
	.zero 2
DATA_75:
	.zero 6
DATA_76:
	.zero 8
DATA_77:
	.zero 2
DATA_78:
	.zero 6
DATA_79:
	.zero 8
DATA_80:
	.zero 2
DATA_81:
	.zero 6
DATA_82:
	.zero 8
DATA_83:
	.zero 2
DATA_84:
	.zero 6
DATA_85:
	.zero 8
DATA_86:
	.zero 2
DATA_87:
	.zero 6
DATA_88:
	.zero 8
DATA_89:
	.zero 2
DATA_90:
	.zero 6
DATA_91:
	.zero 8
DATA_92:
	.zero 2
DATA_93:
	.zero 6
DATA_94:
	.zero 8
DATA_95:
	.zero 2
DATA_96:
	.zero 6
DATA_97:
	.zero 8
DATA_98:
	.zero 2
DATA_99:
	.zero 6
DATA_100:
	.zero 8
DATA_101:
	.zero 2
DATA_102:
	.zero 6
DATA_103:
	.zero 8
DATA_104:
	.zero 2
DATA_105:
	.zero 6
DATA_106:
	.zero 8
DATA_107:
	.zero 2
DATA_108:
	.zero 6
DATA_109:
	.zero 8
DATA_110:
	.zero 2
DATA_111:
	.zero 6
DATA_112:
	.zero 8
DATA_113:
	.zero 2
DATA_114:
	.zero 6
DATA_115:
	.zero 8
DATA_116:
	.zero 2
DATA_117:
	.zero 6
DATA_118:
	.zero 8
DATA_119:
	.zero 2
DATA_120:
	.zero 6
DATA_121:
	.zero 8
DATA_122:
	.zero 2
DATA_123:
	.zero 6
DATA_124:
	.zero 8
DATA_125:
	.zero 2
DATA_126:
	.zero 6
DATA_127:
	.zero 8
DATA_128:
	.zero 2
DATA_129:
	.zero 6
DATA_130:
	.zero 8
DATA_131:
	.zero 2
DATA_132:
	.zero 6
DATA_133:
	.zero 8
DATA_134:
	.zero 2
DATA_135:
	.zero 6
DATA_136:
	.zero 8
DATA_137:
	.zero 2
DATA_138:
	.zero 6
DATA_139:
	.zero 8
DATA_140:
	.zero 2
DATA_141:
	.zero 6
DATA_142:
	.zero 8
DATA_143:
	.zero 2
DATA_144:
	.zero 6
DATA_145:
	.zero 8
DATA_146:
	.zero 2
DATA_147:
	.zero 6
DATA_148:
	.zero 8
DATA_149:
	.zero 2
DATA_150:
	.zero 6
"""
    print(count_tokens(text))