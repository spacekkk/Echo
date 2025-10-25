// Function: cube_in_place
void cube_in_place(undefined1 (*param_1) [16],uint param_2)

{
  undefined1 auVar1 [16];
  uint uVar2;
  undefined1 (*pauVar3) [16];
  undefined1 (*pauVar4) [16];
  int iVar5;
  long lVar7;
  undefined1 auVar6 [16];
  ulong uVar8;
  
  if (0 < (int)param_2) {
    if (param_2 - 1 < 3) {
      uVar2 = 0;
    }
    else {
      pauVar3 = param_1;
      do {
        auVar1 = *pauVar3;
        pauVar4 = pauVar3 + 1;
        uVar8 = auVar1._8_8_;
        iVar5 = auVar1._0_4_;
        lVar7 = (uVar8 & 0xffffffff) * (ulong)auVar1._8_4_;
        auVar6._8_4_ = (undefined4)lVar7;
        auVar6._0_8_ = lVar7 << 0x20;
        auVar6._12_4_ = (int)((uVar8 >> 0x20) * (ulong)auVar1._12_4_);
        *(ulong *)*pauVar3 =
             CONCAT44((int)(((auVar1._0_8_ >> 0x20) * (ulong)auVar1._4_4_ & 0xffffffff) *
                           (ulong)auVar1._4_4_),iVar5 * iVar5 * iVar5);
        *(int *)pauVar3[1] = (int)((uVar8 & 0xffffffff) * (auVar6._8_8_ & 0xffffffff));
        *(int *)(pauVar3[1] + 4) = (int)((auVar6._8_8_ >> 0x20) * (ulong)auVar1._12_4_);
        pauVar3 = pauVar4;
      } while (pauVar4 != param_1 + (ulong)((param_2 >> 2) - 1) + 1);
      uVar2 = param_2 & 0xfffffffc;
      if ((param_2 & 3) == 0) {
        return;
      }
    }
    lVar7 = (long)(int)uVar2 * 4;
    iVar5 = *(int *)(*param_1 + lVar7);
    *(int *)(*param_1 + lVar7) = iVar5 * iVar5 * iVar5;
    if ((int)(uVar2 + 1) < (int)param_2) {
      iVar5 = *(int *)(*param_1 + lVar7 + 4);
      *(int *)(*param_1 + lVar7 + 4) = iVar5 * iVar5 * iVar5;
      if ((int)(uVar2 + 2) < (int)param_2) {
        iVar5 = *(int *)(*param_1 + lVar7 + 8);
        *(int *)(*param_1 + lVar7 + 8) = iVar5 * iVar5 * iVar5;
      }
    }
  }
  return;
}

