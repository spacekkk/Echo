// Function: binary_mul_sum
int binary_mul_sum(long param_1,long param_2,uint param_3)

{
  ulong *puVar1;
  ulong *puVar2;
  long lVar3;
  int *piVar4;
  ulong uVar5;
  uint uVar6;
  int *piVar7;
  undefined1 auVar8 [16];
  int iVar9;
  int iVar10;
  int iVar11;
  int iVar12;
  
  if ((int)param_3 < 1) {
    iVar9 = 0;
  }
  else {
    if (((ulong)((param_1 + 0xf) - param_2) < 0x1f) || (param_3 - 1 < 3)) {
      iVar9 = 0;
      uVar5 = 0;
      do {
        iVar10 = *(int *)(param_2 + uVar5 * 4) + *(int *)(param_1 + uVar5 * 4);
        *(int *)(param_2 + uVar5 * 4) = iVar10;
        lVar3 = uVar5 * 4;
        uVar5 = uVar5 + 1;
        iVar9 = iVar9 + iVar10 * *(int *)(param_1 + lVar3);
      } while (uVar5 != param_3);
      return iVar9;
    }
    lVar3 = 0;
    iVar9 = 0;
    iVar10 = 0;
    iVar11 = 0;
    iVar12 = 0;
    do {
      piVar4 = (int *)(param_1 + lVar3);
      piVar7 = (int *)(param_2 + lVar3);
      auVar8._0_4_ = *piVar4 + *piVar7;
      auVar8._4_4_ = piVar4[1] + piVar7[1];
      auVar8._8_4_ = piVar4[2] + piVar7[2];
      auVar8._12_4_ = piVar4[3] + piVar7[3];
      *(undefined1 (*) [16])(param_2 + lVar3) = auVar8;
      puVar1 = (ulong *)(param_1 + lVar3);
      puVar2 = (ulong *)(param_1 + lVar3);
      lVar3 = lVar3 + 0x10;
      iVar9 = iVar9 + (int)((*puVar1 & 0xffffffff) * (ulong)auVar8._0_4_);
      iVar10 = iVar10 + (int)((*puVar2 >> 0x20) * (ulong)auVar8._4_4_);
      iVar11 = iVar11 + (int)((puVar1[1] & 0xffffffff) * (ulong)auVar8._8_4_);
      iVar12 = iVar12 + (int)((puVar2[1] >> 0x20) * (auVar8._8_8_ >> 0x20));
    } while (lVar3 != (ulong)(param_3 >> 2) << 4);
    uVar6 = param_3 & 0xfffffffc;
    iVar9 = iVar9 + iVar11 + iVar10 + iVar12;
    if ((param_3 & 3) != 0) {
      lVar3 = (ulong)uVar6 * 4;
      iVar10 = *(int *)(param_2 + lVar3) + *(int *)(param_1 + lVar3);
      *(int *)(param_2 + lVar3) = iVar10;
      iVar9 = iVar9 + iVar10 * *(int *)(param_1 + lVar3);
      if ((int)(uVar6 + 1) < (int)param_3) {
        piVar4 = (int *)(param_1 + lVar3 + 4);
        piVar7 = (int *)(lVar3 + 4 + param_2);
        iVar10 = *piVar7 + *piVar4;
        *piVar7 = iVar10;
        iVar9 = iVar9 + iVar10 * *piVar4;
        if ((int)(uVar6 + 2) < (int)param_3) {
          piVar4 = (int *)(param_1 + lVar3 + 8);
          piVar7 = (int *)(lVar3 + 8 + param_2);
          iVar10 = *piVar7 + *piVar4;
          *piVar7 = iVar10;
          return iVar9 + iVar10 * *piVar4;
        }
      }
    }
  }
  return iVar9;
}

