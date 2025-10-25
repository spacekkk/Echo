// Function: mean
float mean(float *param_1,uint param_2)

{
  float fVar1;
  float *pfVar2;
  float *pfVar3;
  float *pfVar4;
  uint uVar5;
  float *pfVar6;
  float fVar7;
  
  if ((int)param_2 < 1) {
    return 0.0 / (float)(int)param_2;
  }
  if (param_2 - 1 < 3) {
    uVar5 = 0;
    fVar7 = 0.0;
  }
  else {
    fVar7 = 0.0;
    pfVar6 = param_1;
    do {
      fVar1 = *pfVar6;
      pfVar2 = pfVar6 + 1;
      pfVar3 = pfVar6 + 2;
      pfVar4 = pfVar6 + 3;
      pfVar6 = pfVar6 + 4;
      fVar7 = fVar7 + fVar1 + *pfVar2 + *pfVar3 + *pfVar4;
    } while (pfVar6 != param_1 + (ulong)((param_2 >> 2) - 1) * 4 + 4);
    uVar5 = param_2 & 0xfffffffc;
    if ((param_2 & 3) == 0) goto LAB_00100092;
  }
  fVar7 = fVar7 + param_1[(int)uVar5];
  if (((int)(uVar5 + 1) < (int)param_2) &&
     (fVar7 = fVar7 + param_1[(long)(int)uVar5 + 1], (int)(uVar5 + 2) < (int)param_2)) {
    fVar7 = fVar7 + param_1[(long)(int)uVar5 + 2];
  }
LAB_00100092:
  return fVar7 / (float)(int)param_2;
}

