// Function: len_sq
undefined8 len_sq(float *param_1,uint param_2)

{
  float fVar1;
  float *pfVar2;
  float *pfVar3;
  float *pfVar4;
  uint uVar5;
  float *pfVar6;
  undefined1 auVar8 [16];
  undefined1 auVar9 [16];
  undefined1 auVar10 [16];
  undefined1 auVar11 [16];
  undefined8 uVar7;
  
  if ((int)param_2 < 1) {
    uVar7 = 0;
  }
  else {
    if (param_2 - 1 < 3) {
      uVar5 = 0;
      auVar8 = (undefined1  [16])0x0;
    }
    else {
      auVar8 = (undefined1  [16])0x0;
      pfVar6 = param_1;
      do {
        fVar1 = *pfVar6;
        pfVar2 = pfVar6 + 1;
        pfVar3 = pfVar6 + 2;
        pfVar4 = pfVar6 + 3;
        pfVar6 = pfVar6 + 4;
        auVar8._0_4_ = auVar8._0_4_ + fVar1 * fVar1 + *pfVar2 * *pfVar2 + *pfVar3 * *pfVar3 +
                       *pfVar4 * *pfVar4;
      } while (pfVar6 != param_1 + (ulong)((param_2 >> 2) - 1) * 4 + 4);
      uVar5 = param_2 & 0xfffffffc;
      if ((param_2 & 3) == 0) {
        return auVar8._0_8_;
      }
    }
    auVar9._4_12_ = auVar8._4_12_;
    auVar9._0_4_ = auVar8._0_4_ + param_1[(int)uVar5] * param_1[(int)uVar5];
    uVar7 = auVar9._0_8_;
    if ((int)(uVar5 + 1) < (int)param_2) {
      auVar10._0_4_ = auVar9._0_4_ + param_1[(long)(int)uVar5 + 1] * param_1[(long)(int)uVar5 + 1];
      auVar10._4_12_ = auVar9._4_12_;
      uVar7 = auVar10._0_8_;
      if ((int)(uVar5 + 2) < (int)param_2) {
        auVar11._0_4_ =
             auVar10._0_4_ + param_1[(long)(int)uVar5 + 2] * param_1[(long)(int)uVar5 + 2];
        auVar11._4_12_ = auVar9._4_12_;
        return auVar11._0_8_;
      }
    }
  }
  return uVar7;
}

