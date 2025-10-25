// Function: sum_n_squared
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int sum_n_squared(uint param_1)

{
  undefined1 auVar1 [16];
  uint uVar2;
  uint uVar3;
  ulong uVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  int iVar9;
  int iVar10;
  int iVar11;
  
  if ((int)param_1 < 1) {
    return 0;
  }
  if ((int)param_1 < 0x13) {
    iVar6 = 0;
    uVar3 = param_1;
  }
  else {
    uVar2 = 0;
    iVar11 = param_1 + _UNK_001000cc;
    iVar5 = 0;
    iVar7 = 0;
    iVar8 = 0;
    iVar9 = 0;
    iVar6 = param_1 + __LC0;
    iVar10 = param_1 + _UNK_001000c4;
    uVar3 = param_1 + _UNK_001000c8;
    do {
      auVar1._4_4_ = iVar10;
      auVar1._0_4_ = iVar6;
      auVar1._8_4_ = uVar3;
      auVar1._12_4_ = iVar11;
      uVar2 = uVar2 + 1;
      iVar11 = iVar11 + _UNK_001000dc;
      uVar4 = auVar1._8_8_ >> 0x20;
      iVar5 = iVar5 + iVar6 * iVar6;
      iVar7 = iVar7 + iVar10 * iVar10;
      iVar8 = iVar8 + (int)((auVar1._8_8_ & 0xffffffff) * (ulong)uVar3);
      iVar9 = iVar9 + (int)(uVar4 * uVar4);
      iVar6 = iVar6 + __LC1;
      iVar10 = iVar10 + _UNK_001000d4;
      uVar3 = uVar3 + _UNK_001000d8;
    } while (uVar2 != param_1 >> 2);
    uVar3 = param_1 - (param_1 & 0xfffffffc);
    iVar6 = iVar5 + iVar8 + iVar7 + iVar9;
    if (param_1 == (param_1 & 0xfffffffc)) {
      return iVar6;
    }
  }
  do {
    iVar6 = iVar6 + uVar3 * uVar3;
    uVar3 = uVar3 - 1;
  } while (uVar3 != 0);
  return iVar6;
}

