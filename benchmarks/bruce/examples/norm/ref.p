// Function: norm
void norm(float *param_1,undefined1 (*param_2) [16],uint param_3)

{
  float fVar1;
  float *pfVar2;
  float *pfVar3;
  float *pfVar4;
  uint uVar5;
  float *pfVar6;
  undefined1 (*pauVar7) [16];
  undefined1 (*pauVar8) [16];
  long lVar9;
  undefined1 auVar10 [16];
  float fVar11;
  
  if ((int)param_3 < 1) {
    return;
  }
  if (param_3 - 1 < 3) {
    uVar5 = 0;
    fVar11 = 0.0;
LAB_0010006f:
    fVar11 = fVar11 + param_1[(int)uVar5];
    if (((int)(uVar5 + 1) < (int)param_3) &&
       (fVar11 = fVar11 + param_1[(long)(int)uVar5 + 1], (int)(uVar5 + 2) < (int)param_3)) {
      fVar11 = fVar11 + param_1[(long)(int)uVar5 + 2];
    }
    if (param_3 - 1 < 3) {
      uVar5 = 0;
      goto LAB_001000dd;
    }
  }
  else {
    fVar11 = 0.0;
    pfVar6 = param_1;
    do {
      fVar1 = *pfVar6;
      pfVar2 = pfVar6 + 1;
      pfVar3 = pfVar6 + 2;
      pfVar4 = pfVar6 + 3;
      pfVar6 = pfVar6 + 4;
      fVar11 = fVar11 + fVar1 + *pfVar2 + *pfVar3 + *pfVar4;
    } while (pfVar6 != param_1 + (ulong)((param_3 >> 2) - 1) * 4 + 4);
    uVar5 = param_3 & 0xfffffffc;
    if ((param_3 & 3) != 0) goto LAB_0010006f;
  }
  pauVar7 = param_2;
  do {
    pauVar8 = pauVar7 + 1;
    auVar10._4_4_ = fVar11;
    auVar10._0_4_ = fVar11;
    auVar10._8_4_ = fVar11;
    auVar10._12_4_ = fVar11;
    auVar10 = divps(*pauVar7,auVar10);
    *pauVar7 = auVar10;
    pauVar7 = pauVar8;
  } while (param_2 + (ulong)((param_3 >> 2) - 1) + 1 != pauVar8);
  uVar5 = param_3 & 0xfffffffc;
  if ((param_3 & 3) == 0) {
    return;
  }
LAB_001000dd:
  lVar9 = (long)(int)uVar5 * 4;
  *(float *)(*param_2 + lVar9) = *(float *)(*param_2 + lVar9) / fVar11;
  if (((int)(uVar5 + 1) < (int)param_3) &&
     (*(float *)(*param_2 + lVar9 + 4) = *(float *)(*param_2 + lVar9 + 4) / fVar11,
     (int)(uVar5 + 2) < (int)param_3)) {
    *(float *)(*param_2 + lVar9 + 8) = *(float *)(*param_2 + lVar9 + 8) / fVar11;
  }
  return;
}

