// Function: subtract_of_min_reverse
void subtract_of_min_reverse(ulong param_1,long param_2,ulong param_3,uint param_4)

{
  uint *puVar1;
  uint *puVar2;
  int *piVar3;
  int *piVar4;
  int iVar5;
  int iVar6;
  uint uVar7;
  uint uVar8;
  uint uVar9;
  uint uVar10;
  uint uVar11;
  int iVar12;
  uint uVar13;
  long lVar14;
  long lVar15;
  ulong uVar16;
  ulong uVar17;
  uint uVar18;
  uint uVar19;
  uint uVar20;
  uint uVar21;
  
  if (0 < (int)param_4) {
    lVar14 = (long)(int)param_4 * 4;
    uVar17 = param_1 + lVar14;
    if (((param_3 - (param_1 + 4) < 9 || param_4 - 1 < 3) || param_3 - (param_2 + 4) < 9) ||
       (param_1 < param_3 + lVar14 && param_3 < uVar17)) {
      uVar16 = 0;
      do {
        iVar5 = *(int *)(param_2 + uVar16 * 4);
        iVar6 = *(int *)(uVar17 - 4);
        if (iVar5 < *(int *)(uVar17 - 4)) {
          iVar6 = iVar5;
        }
        uVar17 = uVar17 - 4;
        *(int *)(param_3 + uVar16 * 4) = *(int *)(param_1 + uVar16 * 4) - iVar6;
        uVar16 = uVar16 + 1;
      } while (uVar16 != param_4);
    }
    else {
      lVar15 = 0;
      do {
        puVar1 = (uint *)(param_2 + lVar15);
        uVar13 = puVar1[1];
        uVar7 = puVar1[2];
        uVar8 = puVar1[3];
        puVar2 = (uint *)(((param_1 - 0x10) + lVar14) - lVar15);
        uVar9 = *puVar2;
        uVar10 = puVar2[1];
        uVar11 = puVar2[2];
        uVar18 = -(uint)((int)*puVar1 < (int)puVar2[3]);
        uVar19 = -(uint)((int)uVar13 < (int)uVar11);
        uVar20 = -(uint)((int)uVar7 < (int)uVar10);
        uVar21 = -(uint)((int)uVar8 < (int)uVar9);
        piVar3 = (int *)(param_1 + lVar15);
        iVar5 = piVar3[1];
        iVar6 = piVar3[2];
        iVar12 = piVar3[3];
        piVar4 = (int *)(param_3 + lVar15);
        *piVar4 = *piVar3 - (~uVar18 & puVar2[3] | *puVar1 & uVar18);
        piVar4[1] = iVar5 - (~uVar19 & uVar11 | uVar13 & uVar19);
        piVar4[2] = iVar6 - (~uVar20 & uVar10 | uVar7 & uVar20);
        piVar4[3] = iVar12 - (~uVar21 & uVar9 | uVar8 & uVar21);
        lVar15 = lVar15 + 0x10;
      } while (lVar15 != (ulong)(param_4 >> 2) << 4);
      uVar13 = param_4 & 0xfffffffc;
      if ((param_4 & 3) != 0) {
        uVar17 = (ulong)uVar13;
        iVar5 = *(int *)(param_2 + uVar17 * 4);
        lVar14 = uVar17 * 4;
        iVar6 = *(int *)((param_1 - 4) + (long)(int)(param_4 - uVar13) * 4);
        if (iVar5 < iVar6) {
          iVar6 = iVar5;
        }
        *(int *)(param_3 + uVar17 * 4) = *(int *)(param_1 + uVar17 * 4) - iVar6;
        if ((int)(uVar13 + 1) < (int)param_4) {
          iVar5 = *(int *)(param_2 + 4 + lVar14);
          iVar6 = *(int *)((param_1 - 4) + (long)(int)(param_4 - (uVar13 + 1)) * 4);
          if (iVar5 < iVar6) {
            iVar6 = iVar5;
          }
          *(int *)(param_3 + 4 + lVar14) = *(int *)(param_1 + 4 + lVar14) - iVar6;
          if ((int)(uVar13 + 2) < (int)param_4) {
            iVar5 = *(int *)((param_1 - 4) + (long)(int)(param_4 - (uVar13 + 2)) * 4);
            iVar6 = *(int *)(param_2 + 8 + lVar14);
            if (iVar6 < iVar5) {
              iVar5 = iVar6;
            }
            *(int *)(param_3 + 8 + lVar14) = *(int *)(param_1 + 8 + lVar14) - iVar5;
            return;
          }
        }
      }
    }
  }
  return;
}

