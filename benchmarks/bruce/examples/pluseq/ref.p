// Function: pluseq
void pluseq(long param_1,long param_2,uint param_3)

{
  int *piVar1;
  int *piVar2;
  int *piVar3;
  undefined8 *puVar4;
  undefined8 uVar5;
  undefined8 uVar6;
  int iVar7;
  int iVar8;
  int iVar9;
  int iVar10;
  int iVar11;
  int iVar12;
  long lVar13;
  uint uVar14;
  ulong uVar15;
  
  if (0 < (int)param_3) {
    if (((ulong)(param_1 - (param_2 + 4)) < 9) || (param_3 == 1)) {
      lVar13 = 0;
      do {
        piVar1 = (int *)(param_1 + lVar13 * 4);
        *piVar1 = *piVar1 + *(int *)(param_2 + lVar13 * 4);
        lVar13 = lVar13 + 1;
      } while (lVar13 != (int)param_3);
      return;
    }
    if (param_3 - 1 < 3) {
      uVar15 = 0;
      uVar14 = 0;
    }
    else {
      lVar13 = 0;
      do {
        piVar1 = (int *)(param_1 + lVar13);
        iVar7 = piVar1[1];
        iVar8 = piVar1[2];
        iVar9 = piVar1[3];
        piVar2 = (int *)(param_2 + lVar13);
        iVar10 = piVar2[1];
        iVar11 = piVar2[2];
        iVar12 = piVar2[3];
        piVar3 = (int *)(param_1 + lVar13);
        *piVar3 = *piVar1 + *piVar2;
        piVar3[1] = iVar7 + iVar10;
        piVar3[2] = iVar8 + iVar11;
        piVar3[3] = iVar9 + iVar12;
        lVar13 = lVar13 + 0x10;
      } while (lVar13 != (ulong)(param_3 >> 2) << 4);
      uVar14 = param_3 & 0xfffffffc;
      uVar15 = (ulong)uVar14;
      if (param_3 == uVar14) {
        return;
      }
      param_3 = param_3 - uVar14;
      if (param_3 == 1) goto LAB_001000a2;
    }
    puVar4 = (undefined8 *)(param_1 + uVar15 * 4);
    uVar5 = *(undefined8 *)(param_2 + uVar15 * 4);
    uVar6 = *puVar4;
    *puVar4 = CONCAT44((int)((ulong)uVar5 >> 0x20) + (int)((ulong)uVar6 >> 0x20),
                       (int)uVar5 + (int)uVar6);
    uVar14 = uVar14 + (param_3 & 0xfffffffe);
    if (param_3 != (param_3 & 0xfffffffe)) {
LAB_001000a2:
      piVar1 = (int *)(param_1 + (long)(int)uVar14 * 4);
      *piVar1 = *piVar1 + *(int *)(param_2 + (long)(int)uVar14 * 4);
      return;
    }
  }
  return;
}

