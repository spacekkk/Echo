// Function: len
undefined8 len(float *param_1,uint param_2)

{
  float *pfVar1;
  float *pfVar2;
  float *pfVar3;
  uint uVar4;
  float *pfVar5;
  float fVar6;
  undefined1 auVar7 [16];
  undefined1 auVar8 [16];
  undefined1 auVar9 [16];
  undefined1 extraout_var [12];
  
  if ((int)param_2 < 1) {
    return 0;
  }
  if (param_2 - 1 < 3) {
    uVar4 = 0;
    auVar7 = ZEXT816(0);
  }
  else {
    auVar7 = ZEXT816(0);
    pfVar5 = param_1;
    do {
      fVar6 = *pfVar5;
      pfVar1 = pfVar5 + 1;
      pfVar2 = pfVar5 + 2;
      pfVar3 = pfVar5 + 3;
      pfVar5 = pfVar5 + 4;
      auVar7._0_4_ = auVar7._0_4_ + fVar6 * fVar6 + *pfVar1 * *pfVar1 + *pfVar2 * *pfVar2 +
                     *pfVar3 * *pfVar3;
    } while (pfVar5 != param_1 + (ulong)((param_2 >> 2) - 1) * 4 + 4);
    uVar4 = param_2 & 0xfffffffc;
    if ((param_2 & 3) == 0) goto LAB_001000bd;
  }
  auVar7._0_4_ = auVar7._0_4_ + param_1[(int)uVar4] * param_1[(int)uVar4];
  if ((int)(uVar4 + 1) < (int)param_2) {
    auVar7._0_4_ = auVar7._0_4_ + param_1[(long)(int)uVar4 + 1] * param_1[(long)(int)uVar4 + 1];
    if ((int)(uVar4 + 2) < (int)param_2) {
      auVar7._0_4_ = auVar7._0_4_ + param_1[(long)(int)uVar4 + 2] * param_1[(long)(int)uVar4 + 2];
    }
  }
LAB_001000bd:
  fVar6 = auVar7._0_4_;
  if (0.0 <= fVar6) {
    auVar8._4_12_ = auVar7._4_12_;
    auVar8._0_4_ = SQRT(fVar6);
    return auVar8._0_8_;
  }
  auVar9._0_4_ = sqrtf(fVar6);
  auVar9._4_12_ = extraout_var;
  return auVar9._0_8_;
}

// Function: <EXTERNAL>::sqrtf
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Unknown calling convention -- yet parameter storage is locked */

float sqrtf(float __x)

{
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

