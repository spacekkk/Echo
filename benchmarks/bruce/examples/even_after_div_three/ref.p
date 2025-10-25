// Function: even_after_div_three
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int even_after_div_three(long param_1,int param_2,int param_3)

{
  undefined1 (*pauVar1) [16];
  long lVar2;
  undefined1 (*pauVar3) [16];
  undefined1 (*pauVar4) [16];
  undefined1 (*pauVar5) [16];
  uint uVar6;
  int iVar7;
  int iVar9;
  undefined1 auVar10 [16];
  undefined1 auVar11 [16];
  int iVar13;
  int iVar14;
  int iVar15;
  int iVar16;
  undefined1 auVar17 [16];
  undefined1 auVar18 [16];
  undefined1 auVar8 [16];
  uint uVar12;
  
  if (param_3 < param_2) {
    uVar6 = param_2 - param_3;
    if (uVar6 - 1 < 3) {
      iVar13 = 0;
    }
    else {
      iVar13 = 0;
      iVar14 = 0;
      iVar15 = 0;
      iVar16 = 0;
      pauVar5 = (undefined1 (*) [16])(param_1 + (long)param_3 * 4);
      auVar17._0_4_ = -(uint)((int)__LC0 < 0);
      auVar17._4_4_ = -(uint)(_UNK_001001c4 < 0);
      auVar17._8_4_ = -(uint)((int)_UNK_001001c8 < 0);
      auVar17._12_4_ = -(uint)(_UNK_001001cc < 0);
      pauVar1 = pauVar5 + 1;
      pauVar3 = pauVar1;
      while( true ) {
        pauVar4 = pauVar3;
        auVar18 = *pauVar5;
        iVar9 = auVar18._4_4_;
        auVar8._0_8_ = auVar18._0_8_;
        auVar8._8_4_ = iVar9;
        auVar8._12_4_ = iVar9;
        iVar7 = auVar18._0_4_;
        auVar10._0_4_ = -(uint)(iVar7 < 0);
        auVar10._4_4_ = -(uint)(iVar7 < 0);
        auVar10._8_4_ = -(uint)(iVar9 < 0);
        auVar10._12_4_ = -(uint)(iVar9 < 0);
        uVar12 = auVar18._8_4_;
        auVar11._4_4_ = uVar12;
        auVar11._0_4_ = uVar12;
        auVar11._12_4_ = auVar18._12_4_;
        auVar11._8_4_ = auVar11._12_4_;
        auVar18._0_4_ = -(uint)((int)uVar12 < 0);
        auVar18._4_4_ = -(uint)((int)uVar12 < 0);
        auVar18._8_4_ = -(uint)((int)auVar11._12_4_ < 0);
        auVar18._12_4_ = -(uint)((int)auVar11._12_4_ < 0);
        iVar13 = iVar13 + (uint)(((int)((auVar8._0_8_ & 0xffffffff) * (ulong)__LC0 +
                                        ((ulong)auVar10._0_4_ * (ulong)__LC0 +
                                         (ulong)auVar17._0_4_ * (auVar8._0_8_ & 0xffffffff) << 0x20)
                                       >> 0x20) - (iVar7 >> 0x1f) & __LC1) == 0);
        iVar14 = iVar14 + (uint)(((int)((auVar8._8_8_ & 0xffffffff) * (ulong)_UNK_001001c8 +
                                        ((auVar10._8_8_ & 0xffffffff) * (ulong)_UNK_001001c8 +
                                         (auVar17._8_8_ & 0xffffffff) * (auVar8._8_8_ & 0xffffffff)
                                        << 0x20) >> 0x20) - (iVar9 >> 0x1f) & _UNK_001001d4) == 0);
        iVar15 = iVar15 + (uint)(((int)((ulong)uVar12 * (ulong)__LC0 +
                                        ((ulong)auVar18._0_4_ * (ulong)__LC0 +
                                         (ulong)auVar17._0_4_ * (ulong)uVar12 << 0x20) >> 0x20) -
                                  ((int)uVar12 >> 0x1f) & _UNK_001001d8) == 0);
        iVar16 = iVar16 + (uint)(((int)((auVar11._8_8_ & 0xffffffff) * (ulong)_UNK_001001c8 +
                                        ((auVar18._8_8_ & 0xffffffff) * (ulong)_UNK_001001c8 +
                                         (auVar17._8_8_ & 0xffffffff) * (ulong)auVar11._12_4_ <<
                                        0x20) >> 0x20) - ((int)auVar11._12_4_ >> 0x1f) &
                                 _UNK_001001dc) == 0);
        if (pauVar1 + ((uVar6 >> 2) - 1) == pauVar4) break;
        pauVar3 = pauVar4 + 1;
        pauVar5 = pauVar4;
      }
      param_3 = param_3 + (uVar6 & 0xfffffffc);
      iVar13 = iVar13 + iVar15 + iVar14 + iVar16;
      if (uVar6 == (uVar6 & 0xfffffffc)) {
        return iVar13;
      }
    }
    lVar2 = (long)param_3 * 4;
    iVar13 = iVar13 + (uint)((*(int *)(param_1 + (long)param_3 * 4) / 3 & 1U) == 0);
    if (param_3 + 1 < param_2) {
      iVar13 = iVar13 + (uint)((*(int *)(param_1 + 4 + lVar2) / 3 & 1U) == 0);
      if (param_3 + 2 < param_2) {
        return iVar13 + (uint)((*(int *)(param_1 + 8 + lVar2) / 3 & 1U) == 0);
      }
    }
  }
  else {
    iVar13 = 0;
  }
  return iVar13;
}

