// Function: sum_of_squares
int sum_of_squares(undefined1 (*param_1) [16],uint param_2)

{
  long lVar1;
  undefined1 auVar2 [16];
  undefined1 (*pauVar3) [16];
  uint uVar4;
  ulong uVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  int iVar9;
  
  if ((int)param_2 < 1) {
    iVar6 = 0;
  }
  else {
    if (param_2 - 1 < 3) {
      uVar4 = 0;
      iVar6 = 0;
    }
    else {
      iVar6 = 0;
      iVar7 = 0;
      iVar8 = 0;
      iVar9 = 0;
      pauVar3 = param_1;
      do {
        auVar2 = *pauVar3;
        pauVar3 = pauVar3 + 1;
        uVar5 = auVar2._8_8_ >> 0x20;
        iVar6 = iVar6 + auVar2._0_4_ * auVar2._0_4_;
        iVar7 = iVar7 + auVar2._4_4_ * auVar2._4_4_;
        iVar8 = iVar8 + (int)((auVar2._8_8_ & 0xffffffff) * (ulong)auVar2._8_4_);
        iVar9 = iVar9 + (int)(uVar5 * uVar5);
      } while (pauVar3 != param_1 + (ulong)((param_2 >> 2) - 1) + 1);
      uVar4 = param_2 & 0xfffffffc;
      iVar6 = iVar6 + iVar8 + iVar7 + iVar9;
      if ((param_2 & 3) == 0) {
        return iVar6;
      }
    }
    lVar1 = (long)(int)uVar4 * 4;
    iVar6 = iVar6 + *(int *)(*param_1 + (long)(int)uVar4 * 4) *
                    *(int *)(*param_1 + (long)(int)uVar4 * 4);
    if ((int)(uVar4 + 1) < (int)param_2) {
      iVar6 = iVar6 + *(int *)(*param_1 + lVar1 + 4) * *(int *)(*param_1 + lVar1 + 4);
      if ((int)(uVar4 + 2) < (int)param_2) {
        return iVar6 + *(int *)(*param_1 + lVar1 + 8) * *(int *)(*param_1 + lVar1 + 8);
      }
    }
  }
  return iVar6;
}

