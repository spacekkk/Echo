// Function: sum_of_lists_multiplied_after_dividing_by_three
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int sum_of_lists_multiplied_after_dividing_by_three
              (undefined1 (*param_1) [16],long param_2,uint param_3)

{
  undefined8 *puVar1;
  ulong uVar2;
  ulong uVar3;
  undefined1 *puVar4;
  undefined1 *puVar5;
  undefined1 *puVar6;
  undefined1 *puVar7;
  uint uVar8;
  undefined1 (*pauVar9) [16];
  undefined1 (*pauVar10) [16];
  ulong uVar11;
  uint uVar12;
  uint uVar13;
  long lVar14;
  int iVar15;
  int iVar17;
  int iVar18;
  undefined1 auVar16 [16];
  int iVar19;
  undefined1 auVar20 [16];
  undefined1 auVar21 [16];
  undefined1 auVar23 [16];
  undefined1 auVar24 [16];
  uint uVar22;
  
  uVar8 = _UNK_001002d8;
  uVar12 = __LC0;
  if ((int)param_3 < 1) {
    return 0;
  }
  uVar13 = param_3 - 1;
  if (uVar13 < 3) {
    uVar12 = 0;
LAB_001000ca:
    lVar14 = (long)(int)uVar12 * 4;
    *(int *)(*param_1 + lVar14) = *(int *)(*param_1 + lVar14) / 3;
    if (((int)(uVar12 + 1) < (int)param_3) &&
       (*(int *)(*param_1 + lVar14 + 4) = *(int *)(*param_1 + lVar14 + 4) / 3,
       (int)(uVar12 + 2) < (int)param_3)) {
      *(int *)(*param_1 + lVar14 + 8) = *(int *)(*param_1 + lVar14 + 8) / 3;
    }
  }
  else {
    auVar24._0_4_ = -(uint)((int)__LC0 < 0);
    auVar24._4_4_ = -(uint)(_UNK_001002d4 < 0);
    auVar24._8_4_ = -(uint)((int)_UNK_001002d8 < 0);
    auVar24._12_4_ = -(uint)(_UNK_001002dc < 0);
    pauVar10 = param_1;
    do {
      auVar23 = *pauVar10;
      pauVar9 = pauVar10 + 1;
      iVar17 = auVar23._4_4_;
      auVar16._0_8_ = auVar23._0_8_;
      auVar16._8_4_ = iVar17;
      auVar16._12_4_ = iVar17;
      iVar15 = auVar23._0_4_;
      auVar20._0_4_ = -(uint)(iVar15 < 0);
      auVar20._4_4_ = -(uint)(iVar15 < 0);
      auVar20._8_4_ = -(uint)(iVar17 < 0);
      auVar20._12_4_ = -(uint)(iVar17 < 0);
      uVar22 = auVar23._8_4_;
      auVar21._4_4_ = uVar22;
      auVar21._0_4_ = uVar22;
      auVar21._12_4_ = auVar23._12_4_;
      auVar21._8_4_ = auVar21._12_4_;
      auVar23._0_4_ = -(uint)((int)uVar22 < 0);
      auVar23._4_4_ = -(uint)((int)uVar22 < 0);
      auVar23._8_4_ = -(uint)((int)auVar21._12_4_ < 0);
      auVar23._12_4_ = -(uint)((int)auVar21._12_4_ < 0);
      *(int *)*pauVar10 =
           (int)((auVar16._0_8_ & 0xffffffff) * (ulong)uVar12 +
                 ((ulong)auVar20._0_4_ * (ulong)uVar12 +
                  (ulong)auVar24._0_4_ * (auVar16._0_8_ & 0xffffffff) << 0x20) >> 0x20) -
           (iVar15 >> 0x1f);
      *(int *)(*pauVar10 + 4) =
           (int)((auVar16._8_8_ & 0xffffffff) * (ulong)uVar8 +
                 ((auVar20._8_8_ & 0xffffffff) * (ulong)uVar8 +
                  (auVar24._8_8_ & 0xffffffff) * (auVar16._8_8_ & 0xffffffff) << 0x20) >> 0x20) -
           (iVar17 >> 0x1f);
      *(int *)(*pauVar10 + 8) =
           (int)((ulong)uVar22 * (ulong)uVar12 +
                 ((ulong)auVar23._0_4_ * (ulong)uVar12 + (ulong)auVar24._0_4_ * (ulong)uVar22 <<
                 0x20) >> 0x20) - ((int)uVar22 >> 0x1f);
      *(int *)(*pauVar10 + 0xc) =
           (int)((auVar21._8_8_ & 0xffffffff) * (ulong)uVar8 +
                 ((auVar23._8_8_ & 0xffffffff) * (ulong)uVar8 +
                  (auVar24._8_8_ & 0xffffffff) * (ulong)auVar21._12_4_ << 0x20) >> 0x20) -
           ((int)auVar21._12_4_ >> 0x1f);
      pauVar10 = pauVar9;
    } while (pauVar9 != param_1 + (ulong)((param_3 >> 2) - 1) + 1);
    uVar12 = param_3 & 0xfffffffc;
    if ((param_3 & 3) != 0) goto LAB_001000ca;
  }
  if (((ulong)((long)param_1 - (param_2 + 4)) < 9) || (uVar13 < 3)) {
    uVar11 = 0;
    do {
      *(int *)(*param_1 + uVar11 * 4) =
           *(int *)(*param_1 + uVar11 * 4) * *(int *)(param_2 + uVar11 * 4);
      uVar11 = uVar11 + 1;
    } while (uVar11 != param_3);
    if (uVar13 < 3) {
      uVar12 = 0;
      iVar15 = 0;
      goto LAB_00100259;
    }
  }
  else {
    lVar14 = 0;
    do {
      uVar11 = *(ulong *)((long)(*param_1 + lVar14) + 8);
      uVar2 = ((ulong *)(param_2 + lVar14))[1];
      uVar3 = *(ulong *)((long)(*param_1 + lVar14) + 8);
      uVar12 = ((uint *)(param_2 + lVar14))[2];
      puVar1 = (undefined8 *)(*param_1 + lVar14);
      *puVar1 = CONCAT44((int)((*(ulong *)(*param_1 + lVar14) >> 0x20) *
                              (*(ulong *)(param_2 + lVar14) >> 0x20)),
                         (int)((*(ulong *)(*param_1 + lVar14) & 0xffffffff) *
                              (ulong)*(uint *)(param_2 + lVar14)));
      *(int *)(puVar1 + 2) = (int)((uVar3 & 0xffffffff) * (ulong)uVar12);
      *(int *)((long)puVar1 + 0x14) = (int)((uVar11 >> 0x20) * (uVar2 >> 0x20));
      lVar14 = lVar14 + 0x10;
    } while (lVar14 != (ulong)(param_3 >> 2) << 4);
    uVar12 = param_3 & 0xfffffffc;
    if ((param_3 & 3) != 0) {
      lVar14 = (ulong)uVar12 * 4;
      *(int *)(*param_1 + lVar14) =
           *(int *)(*param_1 + lVar14) * *(int *)(param_2 + (ulong)uVar12 * 4);
      if (((int)(uVar12 + 1) < (int)param_3) &&
         (*(int *)(*param_1 + lVar14 + 4) =
               *(int *)(*param_1 + lVar14 + 4) * *(int *)(param_2 + 4 + lVar14),
         (int)(uVar12 + 2) < (int)param_3)) {
        *(int *)(*param_1 + lVar14 + 8) =
             *(int *)(*param_1 + lVar14 + 8) * *(int *)(param_2 + 8 + lVar14);
      }
    }
  }
  iVar15 = 0;
  iVar17 = 0;
  iVar18 = 0;
  iVar19 = 0;
  pauVar10 = param_1;
  do {
    puVar4 = *pauVar10;
    puVar5 = *pauVar10;
    puVar6 = *pauVar10;
    puVar7 = *pauVar10;
    pauVar10 = pauVar10 + 1;
    iVar15 = iVar15 + *(int *)puVar4;
    iVar17 = iVar17 + *(int *)(puVar5 + 4);
    iVar18 = iVar18 + *(int *)(puVar6 + 8);
    iVar19 = iVar19 + *(int *)(puVar7 + 0xc);
  } while (param_1 + (ulong)((param_3 >> 2) - 1) + 1 != pauVar10);
  uVar12 = param_3 & 0xfffffffc;
  iVar15 = iVar15 + iVar18 + iVar17 + iVar19;
  if ((param_3 & 3) == 0) {
    return iVar15;
  }
LAB_00100259:
  lVar14 = (long)(int)uVar12 * 4;
  iVar15 = iVar15 + *(int *)(*param_1 + (long)(int)uVar12 * 4);
  if (((int)(uVar12 + 1) < (int)param_3) &&
     (iVar15 = iVar15 + *(int *)(*param_1 + lVar14 + 4), (int)(uVar12 + 2) < (int)param_3)) {
    return iVar15 + *(int *)(*param_1 + lVar14 + 8);
  }
  return iVar15;
}

