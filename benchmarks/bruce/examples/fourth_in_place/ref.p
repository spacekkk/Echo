// Function: fourth_in_place
void fourth_in_place(undefined1 (*param_1) [16],uint param_2)

{
  int iVar1;
  undefined1 (*pauVar2) [16];
  undefined1 (*pauVar3) [16];
  uint uVar4;
  long lVar6;
  undefined1 auVar5 [16];
  int iVar7;
  ulong uVar8;
  
  if (0 < (int)param_2) {
    if (param_2 - 1 < 3) {
      uVar4 = 0;
    }
    else {
      pauVar2 = param_1;
      do {
        auVar5 = *pauVar2;
        pauVar3 = pauVar2 + 1;
        iVar1 = auVar5._0_4_ * auVar5._0_4_;
        lVar6 = (auVar5._8_8_ & 0xffffffff) * (ulong)auVar5._8_4_;
        uVar8 = auVar5._8_8_ >> 0x20;
        iVar7 = auVar5._4_4_ * auVar5._4_4_;
        auVar5._8_4_ = (undefined4)lVar6;
        auVar5._0_8_ = lVar6 << 0x20;
        auVar5._12_4_ = (int)(uVar8 * uVar8);
        uVar8 = auVar5._8_8_;
        *(ulong *)*pauVar2 = CONCAT44(iVar7 * iVar7,iVar1 * iVar1);
        *(int *)pauVar2[1] = (int)((uVar8 & 0xffffffff) * (uVar8 & 0xffffffff));
        *(int *)(pauVar2[1] + 4) = (int)((uVar8 >> 0x20) * (uVar8 >> 0x20));
        pauVar2 = pauVar3;
      } while (pauVar3 != param_1 + (ulong)((param_2 >> 2) - 1) + 1);
      uVar4 = param_2 & 0xfffffffc;
      if ((param_2 & 3) == 0) {
        return;
      }
    }
    lVar6 = (long)(int)uVar4 * 4;
    iVar1 = *(int *)(*param_1 + lVar6);
    iVar1 = iVar1 * iVar1;
    *(int *)(*param_1 + lVar6) = iVar1 * iVar1;
    if (((int)(uVar4 + 1) < (int)param_2) &&
       (iVar1 = *(int *)(*param_1 + lVar6 + 4), iVar1 = iVar1 * iVar1,
       *(int *)(*param_1 + lVar6 + 4) = iVar1 * iVar1, (int)(uVar4 + 2) < (int)param_2)) {
      iVar1 = *(int *)(*param_1 + lVar6 + 8);
      iVar1 = iVar1 * iVar1;
      *(int *)(*param_1 + lVar6 + 8) = iVar1 * iVar1;
    }
  }
  return;
}

