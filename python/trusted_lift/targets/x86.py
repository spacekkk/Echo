
class X86Model:
    def __init__(self):
        # 64-bit general purpose
        gpr64 = ["rax", "rbx", "rcx", "rdx", "rsi", "rdi", "rbp", "rsp",
                 "r8", "r9", "r10", "r11", "r12", "r13", "r14", "r15"]
        
        # 32-bit general purpose
        gpr32 = ["eax", "ebx", "ecx", "edx", "esi", "edi", "ebp", "esp",
                 "r8d", "r9d", "r10d", "r11d", "r12d", "r13d", "r14d", "r15d"]
        
        # 16-bit general purpose
        gpr16 = ["ax", "bx", "cx", "dx", "si", "di", "bp", "sp",
                 "r8w", "r9w", "r10w", "r11w", "r12w", "r13w", "r14w", "r15w"]
        
        # 8-bit general purpose (low parts)
        gpr8_low = ["al", "bl", "cl", "dl", "sil", "dil", "bpl", "spl",
                    "r8b", "r9b", "r10b", "r11b", "r12b", "r13b", "r14b", "r15b"]
        
        # 8-bit general purpose (high parts, legacy only)
        gpr8_high = ["ah", "bh", "ch", "dh"]

        # MMX (64-bit multimedia regs)
        mmx_regs = ["mm0", "mm1", "mm2", "mm3", "mm4", "mm5", "mm6", "mm7"]
        
        # SSE / AVX XMM (128-bit)
        xmm_regs = [f"xmm{i}" for i in range(16)]
        
        # YMM (256-bit, AVX)
        ymm_regs = [f"ymm{i}" for i in range(16)]
        
        # ZMM (512-bit, AVX-512)
        zmm_regs = [f"zmm{i}" for i in range(32)]# MMX (64-bit multimedia regs)


        self.register_classes = [
            gpr8_low, gpr8_high, gpr16, gpr32, gpr64,
            mmx_regs, xmm_regs, ymm_regs, zmm_regs,
        ]

        self.jump_instructions = {
            'jmp',      # unconditional jump
            'call',     # call subroutine
            'ret',      # return
            'retq',      # return

            # conditionals (equal / not equal)
            'je', 'jz',         # jump if equal / zero
            'jne', 'jnz',       # jump if not equal / not zero

            # unsigned comparisons
            'ja', 'jnbe',       # jump if above (CF=0 and ZF=0)
            'jae', 'jnb',       # jump if above or equal (CF=0)
            'jb', 'jnae',       # jump if below (CF=1)
            'jbe', 'jna',       # jump if below or equal (CF=1 or ZF=1)

            # signed comparisons
            'jg', 'jnle',       # jump if greater (ZF=0 and SF=OF)
            'jge', 'jnl',       # jump if greater or equal (SF=OF)
            'jl', 'jnge',       # jump if less (SF≠OF)
            'jle', 'jng',       # jump if less or equal (ZF=1 or SF≠OF)

            # flags
            'jc', 'jnc',        # carry flag
            'jo', 'jno',        # overflow flag
            'js', 'jns',        # sign flag
            'jp', 'jpe',        # parity even
            'jnp', 'jpo',       # parity odd

            # loop and counter based
            'loop', 'loope', 'loopz', 'loopne', 'loopnz',
            'jcxz', 'jecxz', 'jrcxz',
        }
