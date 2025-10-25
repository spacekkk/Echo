// Function: matsub
void matsub(long param_1,long param_2,int param_3,uint param_4)

{
  long lVar1;
  int *piVar2;
  int *piVar3;
  int *piVar4;
  undefined8 *puVar5;
  undefined8 uVar6;
  undefined8 uVar7;
  int iVar8;
  int iVar9;
  int iVar10;
  int iVar11;
  int iVar12;
  int iVar13;
  uint uVar14;
  long lVar15;
  long lVar16;
  ulong uVar17;
  int iVar18;
  uint uVar19;
  int iVar20;
  long lVar21;
  uint uVar22;
  
  if ((0 < param_3) && (0 < (int)param_4)) {
    uVar19 = param_4 & 0xfffffffc;
    lVar21 = 0;
    iVar20 = 0;
    iVar18 = 0;
    lVar16 = param_2;
    do {
      lVar15 = lVar21 * 4;
      lVar1 = param_1 + lVar15;
      if (((ulong)(lVar1 - (lVar16 + 4)) < 9) || (param_4 == 1)) {
        do {
          *(int *)(param_1 + lVar15) = *(int *)(param_1 + lVar15) - *(int *)(param_2 + lVar15);
          lVar15 = lVar15 + 4;
        } while (((ulong)(param_4 - 1) * 4 - param_2) + 4 + lVar16 != lVar15);
      }
      else if (param_4 - 1 < 3) {
        uVar17 = 0;
        uVar14 = 0;
        uVar22 = param_4;
LAB_001000f4:
        puVar5 = (undefined8 *)(param_1 + (uVar17 + lVar21) * 4);
        uVar6 = *(undefined8 *)(param_2 + (uVar17 + lVar21) * 4);
        uVar7 = *puVar5;
        *puVar5 = CONCAT44((int)((ulong)uVar7 >> 0x20) - (int)((ulong)uVar6 >> 0x20),
                           (int)uVar7 - (int)uVar6);
        uVar14 = uVar14 + (uVar22 & 0xfffffffe);
        if (uVar22 != (uVar22 & 0xfffffffe)) {
LAB_0010011b:
          piVar2 = (int *)(param_1 + (long)(int)(uVar14 + iVar20) * 4);
          *piVar2 = *piVar2 - *(int *)(param_2 + (long)(int)(uVar14 + iVar20) * 4);
        }
      }
      else {
        lVar15 = 0;
        do {
          piVar2 = (int *)(lVar1 + lVar15);
          iVar8 = piVar2[1];
          iVar9 = piVar2[2];
          iVar10 = piVar2[3];
          piVar3 = (int *)(lVar16 + lVar15);
          iVar11 = piVar3[1];
          iVar12 = piVar3[2];
          iVar13 = piVar3[3];
          piVar4 = (int *)(lVar1 + lVar15);
          *piVar4 = *piVar2 - *piVar3;
          piVar4[1] = iVar8 - iVar11;
          piVar4[2] = iVar9 - iVar12;
          piVar4[3] = iVar10 - iVar13;
          lVar15 = lVar15 + 0x10;
        } while (lVar15 != ((ulong)((param_4 >> 2) - 1) + 1) * 0x10);
        if (uVar19 != param_4) {
          uVar14 = uVar19;
          if ((param_4 & 3) != 1) {
            uVar17 = (ulong)uVar19;
            uVar22 = param_4 & 3;
            goto LAB_001000f4;
          }
          goto LAB_0010011b;
        }
      }
      iVar18 = iVar18 + 1;
      lVar16 = lVar16 + (long)(int)param_4 * 4;
      iVar20 = iVar20 + param_4;
      lVar21 = lVar21 + (int)param_4;
    } while (param_3 != iVar18);
  }
  return;
}

