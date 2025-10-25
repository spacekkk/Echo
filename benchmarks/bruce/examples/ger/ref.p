// Function: ger
void ger(int param_1,uint param_2,float *param_3,long param_4,long param_5)

{
  float *pfVar1;
  float *pfVar2;
  float *pfVar3;
  float *pfVar4;
  float fVar5;
  undefined8 uVar6;
  undefined8 uVar7;
  float fVar8;
  float fVar9;
  float fVar10;
  float fVar11;
  float fVar12;
  float fVar13;
  uint uVar14;
  int iVar15;
  long lVar16;
  float *pfVar17;
  float *pfVar18;
  long lVar19;
  ulong uVar20;
  long lVar21;
  float *pfVar22;
  uint uVar23;
  uint uVar24;
  
  if (param_1 < 1) {
    return;
  }
  if (0 < (int)param_2) {
    lVar16 = (long)(int)param_2;
    uVar24 = param_2 & 0xfffffffc;
    lVar21 = 0;
    pfVar22 = (float *)(param_5 + lVar16 * 4);
    iVar15 = 0;
    pfVar17 = param_3;
    do {
      pfVar1 = (float *)(param_5 + lVar21 * 4);
      pfVar18 = pfVar17 + 1;
      if ((pfVar1 < pfVar18 && pfVar17 < pfVar22 || param_2 == 1) ||
         ((ulong)((long)pfVar1 - (param_4 + 4)) < 9)) {
        uVar20 = 0;
        do {
          pfVar1[uVar20] = *pfVar17 * *(float *)(param_4 + uVar20 * 4) + pfVar1[uVar20];
          uVar20 = uVar20 + 1;
        } while (uVar20 != param_2);
      }
      else if (param_2 - 1 < 3) {
        uVar20 = 0;
        uVar14 = 0;
        uVar23 = param_2;
LAB_00100111:
        uVar6 = *(undefined8 *)(param_4 + uVar20 * 4);
        fVar5 = *pfVar17;
        pfVar1 = (float *)(param_5 + (uVar20 + lVar21) * 4);
        uVar7 = *(undefined8 *)pfVar1;
        *pfVar1 = (float)uVar7 + (float)uVar6 * fVar5;
        pfVar1[1] = (float)((ulong)uVar7 >> 0x20) + (float)((ulong)uVar6 >> 0x20) * fVar5;
        uVar14 = uVar14 + (uVar23 & 0xfffffffe);
        if (uVar23 != (uVar23 & 0xfffffffe)) {
LAB_00100145:
          pfVar1 = (float *)(param_5 + (long)(int)(iVar15 + uVar14) * 4);
          *pfVar1 = *(float *)(param_4 + (long)(int)uVar14 * 4) * *pfVar17 + *pfVar1;
        }
      }
      else {
        fVar5 = *pfVar17;
        lVar19 = 0;
        do {
          pfVar2 = (float *)(param_4 + lVar19);
          fVar8 = pfVar2[1];
          fVar9 = pfVar2[2];
          fVar10 = pfVar2[3];
          pfVar3 = (float *)((long)pfVar1 + lVar19);
          fVar11 = pfVar3[1];
          fVar12 = pfVar3[2];
          fVar13 = pfVar3[3];
          pfVar4 = (float *)((long)pfVar1 + lVar19);
          *pfVar4 = *pfVar2 * fVar5 + *pfVar3;
          pfVar4[1] = fVar8 * fVar5 + fVar11;
          pfVar4[2] = fVar9 * fVar5 + fVar12;
          pfVar4[3] = fVar10 * fVar5 + fVar13;
          lVar19 = lVar19 + 0x10;
        } while (lVar19 != ((ulong)((param_2 >> 2) - 1) + 1) * 0x10);
        if (uVar24 != param_2) {
          uVar14 = uVar24;
          if ((param_2 & 3) != 1) {
            uVar20 = (ulong)uVar24;
            uVar23 = param_2 & 3;
            goto LAB_00100111;
          }
          goto LAB_00100145;
        }
      }
      pfVar22 = pfVar22 + lVar16;
      iVar15 = iVar15 + param_2;
      lVar21 = lVar21 + lVar16;
      pfVar17 = pfVar18;
    } while (pfVar18 != param_3 + (ulong)(param_1 - 1) + 1);
  }
  return;
}

