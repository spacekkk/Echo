// Function: convol
void convol(int param_1,int param_2,float *param_3,float *param_4,long param_5)

{
  float fVar1;
  uint uVar2;
  ulong uVar3;
  float *pfVar4;
  float *pfVar5;
  uint uVar6;
  ulong uVar7;
  float fVar8;
  float fVar9;
  float fVar10;
  
  if (0 < param_1) {
    uVar6 = -param_2;
    uVar7 = 0;
    do {
      uVar3 = uVar7 & 0xffffffff;
      fVar10 = 0.0;
      pfVar4 = param_4;
      pfVar5 = param_3;
      fVar9 = fVar10;
      if (0 < param_2) {
        do {
          fVar8 = fVar10;
          if (-1 < (int)uVar3) {
            fVar8 = *pfVar5;
          }
          fVar1 = *pfVar4;
          uVar2 = (int)uVar3 - 1;
          uVar3 = (ulong)uVar2;
          pfVar4 = pfVar4 + 1;
          pfVar5 = pfVar5 + -1;
          fVar9 = fVar9 + fVar8 * fVar1;
        } while (uVar2 != uVar6);
      }
      *(float *)(param_5 + uVar7 * 4) = fVar9;
      uVar7 = uVar7 + 1;
      uVar6 = uVar6 + 1;
      param_3 = param_3 + 1;
    } while (uVar7 != (long)param_1);
    return;
  }
  return;
}

