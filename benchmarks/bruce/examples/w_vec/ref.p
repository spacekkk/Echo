// Function: w_vec
void w_vec(float param_1,long param_2,long param_3,long param_4,uint param_5)

{
  float *pfVar1;
  float *pfVar2;
  float *pfVar3;
  undefined8 uVar4;
  undefined8 uVar5;
  float fVar6;
  float fVar7;
  float fVar8;
  float fVar9;
  float fVar10;
  float fVar11;
  long lVar12;
  ulong uVar13;
  uint uVar14;
  
  if (0 < (int)param_5) {
    if (((ulong)(param_4 - (param_3 + 4)) < 9 || param_5 == 1) ||
       ((ulong)(param_4 - (param_2 + 4)) < 9)) {
      lVar12 = 0;
      do {
        *(float *)(param_4 + lVar12 * 4) =
             *(float *)(param_2 + lVar12 * 4) * param_1 + *(float *)(param_3 + lVar12 * 4);
        lVar12 = lVar12 + 1;
      } while (lVar12 != (int)param_5);
      return;
    }
    if (param_5 - 1 < 3) {
      uVar14 = 0;
    }
    else {
      lVar12 = 0;
      do {
        pfVar1 = (float *)(param_2 + lVar12);
        fVar6 = pfVar1[1];
        fVar7 = pfVar1[2];
        fVar8 = pfVar1[3];
        pfVar2 = (float *)(param_3 + lVar12);
        fVar9 = pfVar2[1];
        fVar10 = pfVar2[2];
        fVar11 = pfVar2[3];
        pfVar3 = (float *)(param_4 + lVar12);
        *pfVar3 = *pfVar1 * param_1 + *pfVar2;
        pfVar3[1] = fVar6 * param_1 + fVar9;
        pfVar3[2] = fVar7 * param_1 + fVar10;
        pfVar3[3] = fVar8 * param_1 + fVar11;
        lVar12 = lVar12 + 0x10;
      } while ((ulong)(param_5 >> 2) << 4 != lVar12);
      uVar14 = param_5 & 0xfffffffc;
      if (param_5 == uVar14) {
        return;
      }
      param_5 = param_5 - uVar14;
      if (param_5 == 1) goto LAB_001000c8;
    }
    uVar13 = (ulong)uVar14;
    uVar4 = *(undefined8 *)(param_2 + uVar13 * 4);
    uVar5 = *(undefined8 *)(param_3 + uVar13 * 4);
    *(ulong *)(param_4 + uVar13 * 4) =
         CONCAT44((float)((ulong)uVar4 >> 0x20) * param_1 + (float)((ulong)uVar5 >> 0x20),
                  (float)uVar4 * param_1 + (float)uVar5);
    uVar14 = uVar14 + (param_5 & 0xfffffffe);
    if (param_5 != (param_5 & 0xfffffffe)) {
LAB_001000c8:
      lVar12 = (long)(int)uVar14;
      *(float *)(param_4 + lVar12 * 4) =
           param_1 * *(float *)(param_2 + lVar12 * 4) + *(float *)(param_3 + lVar12 * 4);
      return;
    }
  }
  return;
}

