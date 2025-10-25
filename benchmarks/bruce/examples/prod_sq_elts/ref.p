// Function: prod_sq_elts
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong prod_sq_elts(undefined1 (*param_1) [16],uint param_2)

{
  long lVar1;
  undefined1 auVar2 [16];
  undefined1 (*pauVar3) [16];
  ulong uVar4;
  uint uVar5;
  ulong uVar6;
  long lVar8;
  undefined1 auVar7 [16];
  undefined1 auVar9 [16];
  undefined4 uVar11;
  ulong uVar12;
  undefined4 uVar13;
  ulong uVar10;
  
  if ((int)param_2 < 1) {
    return 1;
  }
  if (param_2 - 1 < 0x1e) {
    uVar5 = 0;
    uVar4 = 1;
  }
  else {
    pauVar3 = param_1;
    uVar4 = __LC0;
    uVar10 = _UNK_00100118;
    do {
      auVar2 = *pauVar3;
      pauVar3 = pauVar3 + 1;
      lVar8 = (uVar10 & 0xffffffff) * (ulong)auVar2._8_4_;
      auVar7._8_4_ = (undefined4)lVar8;
      auVar7._0_8_ = lVar8 << 0x20;
      auVar7._12_4_ = (int)((uVar10 >> 0x20) * (ulong)auVar2._12_4_);
      uVar12 = (ulong)auVar2._0_4_ * ((uVar4 & 0xffffffff) * (ulong)auVar2._0_4_ & 0xffffffff);
      uVar6 = ((uVar4 >> 0x20) * (ulong)auVar2._4_4_ & 0xffffffff) * (ulong)auVar2._4_4_;
      uVar11 = (undefined4)uVar12;
      uVar13 = (undefined4)((auVar2._8_8_ & 0xffffffff) * (auVar7._8_8_ & 0xffffffff));
      auVar9._4_4_ = uVar13;
      auVar9._0_4_ = uVar11;
      auVar9._8_4_ = uVar13;
      auVar9._12_4_ = (int)((auVar7._8_8_ >> 0x20) * (ulong)auVar2._12_4_);
      uVar10 = auVar9._8_8_;
      uVar4 = CONCAT44((int)uVar6,uVar11);
    } while (pauVar3 != param_1 + (ulong)((param_2 >> 2) - 1) + 1);
    uVar5 = param_2 & 0xfffffffc;
    uVar4 = ((uVar10 >> 0x20) * (uVar6 & 0xffffffff) & 0xffffffff) *
            ((uVar10 & 0xffffffff) * (uVar12 & 0xffffffff) & 0xffffffff) & 0xffffffff;
    if ((param_2 & 3) == 0) {
      return uVar4;
    }
  }
  lVar8 = (long)(int)uVar5;
  do {
    lVar1 = lVar8 * 4;
    lVar8 = lVar8 + 1;
    uVar4 = (ulong)(uint)((int)uVar4 * *(int *)(*param_1 + lVar1) * *(int *)(*param_1 + lVar1));
  } while ((int)lVar8 < (int)param_2);
  return uVar4;
}

