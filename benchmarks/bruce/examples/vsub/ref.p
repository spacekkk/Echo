// Function: vsub
void vsub(long param_1,long param_2,long param_3,uint param_4)

{
  int *piVar1;
  int *piVar2;
  int *piVar3;
  undefined8 uVar4;
  undefined8 uVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  int iVar9;
  int iVar10;
  int iVar11;
  long lVar12;
  ulong uVar13;
  uint uVar14;
  
  if (0 < (int)param_4) {
    if (((ulong)(param_3 - (param_2 + 4)) < 9 || param_4 == 1) ||
       ((ulong)(param_3 - (param_1 + 4)) < 9)) {
      lVar12 = 0;
      do {
        *(int *)(param_3 + lVar12 * 4) =
             *(int *)(param_1 + lVar12 * 4) - *(int *)(param_2 + lVar12 * 4);
        lVar12 = lVar12 + 1;
      } while (lVar12 != (int)param_4);
      return;
    }
    if (param_4 - 1 < 3) {
      uVar14 = 0;
    }
    else {
      lVar12 = 0;
      do {
        piVar1 = (int *)(param_1 + lVar12);
        iVar6 = piVar1[1];
        iVar7 = piVar1[2];
        iVar8 = piVar1[3];
        piVar2 = (int *)(param_2 + lVar12);
        iVar9 = piVar2[1];
        iVar10 = piVar2[2];
        iVar11 = piVar2[3];
        piVar3 = (int *)(param_3 + lVar12);
        *piVar3 = *piVar1 - *piVar2;
        piVar3[1] = iVar6 - iVar9;
        piVar3[2] = iVar7 - iVar10;
        piVar3[3] = iVar8 - iVar11;
        lVar12 = lVar12 + 0x10;
      } while ((ulong)(param_4 >> 2) << 4 != lVar12);
      uVar14 = param_4 & 0xfffffffc;
      if (param_4 == uVar14) {
        return;
      }
      param_4 = param_4 - uVar14;
      if (param_4 == 1) goto LAB_001000b8;
    }
    uVar13 = (ulong)uVar14;
    uVar4 = *(undefined8 *)(param_1 + uVar13 * 4);
    uVar5 = *(undefined8 *)(param_2 + uVar13 * 4);
    *(ulong *)(param_3 + uVar13 * 4) =
         CONCAT44((int)((ulong)uVar4 >> 0x20) - (int)((ulong)uVar5 >> 0x20),(int)uVar4 - (int)uVar5)
    ;
    uVar14 = uVar14 + (param_4 & 0xfffffffe);
    if (param_4 != (param_4 & 0xfffffffe)) {
LAB_001000b8:
      lVar12 = (long)(int)uVar14;
      *(int *)(param_3 + lVar12 * 4) =
           *(int *)(param_1 + lVar12 * 4) - *(int *)(param_2 + lVar12 * 4);
      return;
    }
  }
  return;
}

