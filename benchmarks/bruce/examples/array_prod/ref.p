// Function: array_prod
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong array_prod(ulong *param_1,uint param_2)

{
  ulong *puVar1;
  ulong *puVar2;
  uint uVar3;
  ulong *puVar4;
  long lVar5;
  ulong uVar6;
  ulong uVar7;
  undefined1 auVar8 [16];
  undefined4 uVar10;
  ulong uVar11;
  undefined4 uVar12;
  ulong uVar9;
  
  if ((int)param_2 < 1) {
    return 1;
  }
  if (param_2 - 1 < 0x1b) {
    uVar3 = 0;
    uVar6 = 1;
  }
  else {
    puVar4 = param_1;
    uVar6 = __LC0;
    uVar9 = _UNK_001000f8;
    do {
      uVar11 = *puVar4;
      puVar2 = puVar4 + 1;
      uVar7 = *puVar4;
      puVar1 = puVar4 + 1;
      puVar4 = puVar4 + 2;
      uVar11 = (uVar11 & 0xffffffff) * (uVar6 & 0xffffffff);
      uVar7 = (uVar7 >> 0x20) * (uVar6 >> 0x20);
      uVar10 = (undefined4)uVar11;
      uVar12 = (undefined4)((*puVar2 & 0xffffffff) * (uVar9 & 0xffffffff));
      auVar8._4_4_ = uVar12;
      auVar8._0_4_ = uVar10;
      auVar8._8_4_ = uVar12;
      auVar8._12_4_ = (int)((*puVar1 >> 0x20) * (uVar9 >> 0x20));
      uVar9 = auVar8._8_8_;
      uVar6 = CONCAT44((int)uVar7,uVar10);
    } while (puVar4 != param_1 + (ulong)((param_2 >> 2) - 1) * 2 + 2);
    uVar3 = param_2 & 0xfffffffc;
    uVar6 = ((uVar9 >> 0x20) * (uVar7 & 0xffffffff) & 0xffffffff) *
            ((uVar9 & 0xffffffff) * (uVar11 & 0xffffffff) & 0xffffffff) & 0xffffffff;
    if ((param_2 & 3) == 0) {
      return uVar6;
    }
  }
  lVar5 = (long)(int)uVar3;
  do {
    uVar6 = (ulong)(uint)((int)uVar6 * *(int *)((long)param_1 + lVar5 * 4));
    lVar5 = lVar5 + 1;
  } while ((int)lVar5 < (int)param_2);
  return uVar6;
}

