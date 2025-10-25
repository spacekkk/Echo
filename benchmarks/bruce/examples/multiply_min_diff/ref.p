// Function: multiply_min_diff
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void multiply_min_diff(long param_1,long param_2,uint param_3,long param_4)

{
  int *piVar1;
  int *piVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  long lVar6;
  uint uVar7;
  ulong uVar8;
  uint uVar9;
  uint uVar10;
  uint uVar11;
  uint uVar12;
  uint uVar13;
  uint uVar14;
  uint uVar15;
  
  if ((int)param_3 < 1) {
    return;
  }
  if (param_3 - 1 < 3) {
    uVar11 = 0;
    uVar9 = 10000;
  }
  else {
    lVar6 = 0;
    uVar9 = __LC0;
    uVar7 = _UNK_001001b4;
    uVar12 = _UNK_001001b8;
    uVar10 = _UNK_001001bc;
    do {
      piVar1 = (int *)(param_1 + lVar6);
      piVar2 = (int *)(param_2 + lVar6);
      lVar6 = lVar6 + 0x10;
      uVar11 = -(uint)((int)uVar9 < *piVar1 - *piVar2);
      uVar13 = -(uint)((int)uVar7 < piVar1[1] - piVar2[1]);
      uVar14 = -(uint)((int)uVar12 < piVar1[2] - piVar2[2]);
      uVar15 = -(uint)((int)uVar10 < piVar1[3] - piVar2[3]);
      uVar9 = uVar9 & uVar11 | ~uVar11 & *piVar1 - *piVar2;
      uVar7 = uVar7 & uVar13 | ~uVar13 & piVar1[1] - piVar2[1];
      uVar12 = uVar12 & uVar14 | ~uVar14 & piVar1[2] - piVar2[2];
      uVar10 = uVar10 & uVar15 | ~uVar15 & piVar1[3] - piVar2[3];
    } while (lVar6 != (ulong)(param_3 >> 2) << 4);
    uVar11 = param_3 & 0xfffffffc;
    uVar9 = uVar9 & -(uint)((int)uVar9 < (int)uVar12) | ~-(uint)((int)uVar9 < (int)uVar12) & uVar12;
    uVar7 = uVar7 & -(uint)((int)uVar7 < (int)uVar10) | ~-(uint)((int)uVar7 < (int)uVar10) & uVar10;
    uVar12 = -(uint)((int)uVar9 < (int)uVar7);
    uVar9 = ~uVar12 & uVar7 | uVar9 & uVar12;
    if ((param_3 & 3) == 0) goto LAB_001000f1;
  }
  lVar6 = (long)(int)uVar11;
  uVar7 = *(int *)(param_1 + lVar6 * 4) - *(int *)(param_2 + lVar6 * 4);
  lVar6 = lVar6 * 4;
  if ((int)uVar7 < (int)uVar9) {
    uVar9 = uVar7;
  }
  if ((int)(uVar11 + 1) < (int)param_3) {
    uVar7 = *(int *)(param_1 + 4 + lVar6) - *(int *)(param_2 + 4 + lVar6);
    if ((int)uVar7 < (int)uVar9) {
      uVar9 = uVar7;
    }
    if (((int)(uVar11 + 2) < (int)param_3) &&
       (uVar11 = *(int *)(param_1 + 8 + lVar6) - *(int *)(param_2 + 8 + lVar6),
       (int)uVar11 < (int)uVar9)) {
      uVar9 = uVar11;
    }
  }
LAB_001000f1:
  if ((8 < (ulong)(param_4 - (param_1 + 4))) && (2 < param_3 - 1)) {
    lVar6 = 0;
    do {
      piVar1 = (int *)(param_1 + lVar6);
      iVar3 = piVar1[1];
      iVar4 = piVar1[2];
      iVar5 = piVar1[3];
      piVar2 = (int *)(param_4 + lVar6);
      *piVar2 = *piVar1 - uVar9;
      piVar2[1] = iVar3 - uVar9;
      piVar2[2] = iVar4 - uVar9;
      piVar2[3] = iVar5 - uVar9;
      lVar6 = lVar6 + 0x10;
    } while (lVar6 != (ulong)(param_3 >> 2) << 4);
    uVar11 = param_3 & 0xfffffffc;
    if ((param_3 & 3) != 0) {
      uVar8 = (ulong)uVar11;
      lVar6 = uVar8 * 4;
      *(uint *)(param_4 + uVar8 * 4) = *(int *)(param_1 + uVar8 * 4) - uVar9;
      if (((int)(uVar11 + 1) < (int)param_3) &&
         (*(uint *)(param_4 + 4 + lVar6) = *(int *)(param_1 + 4 + lVar6) - uVar9,
         (int)(uVar11 + 2) < (int)param_3)) {
        *(uint *)(param_4 + 8 + lVar6) = *(int *)(param_1 + 8 + lVar6) - uVar9;
      }
    }
    return;
  }
  uVar8 = 0;
  do {
    *(uint *)(param_4 + uVar8 * 4) = *(int *)(param_1 + uVar8 * 4) - uVar9;
    uVar8 = uVar8 + 1;
  } while (param_3 != uVar8);
  return;
}

