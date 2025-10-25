// Function: gemv
void gemv(int param_1,uint param_2,long param_3,long param_4,float *param_5)

{
  float *pfVar1;
  float *pfVar2;
  float *pfVar3;
  uint uVar4;
  long lVar5;
  int iVar6;
  float fVar7;
  
  if (param_1 < 1) {
    return;
  }
  iVar6 = 0;
  pfVar3 = param_5 + (ulong)(param_1 - 1) + 1;
  do {
    fVar7 = 0.0;
    if (0 < (int)param_2) {
      if (param_2 - 1 < 3) {
        uVar4 = 0;
      }
      else {
        fVar7 = 0.0;
        lVar5 = 0;
        do {
          pfVar1 = (float *)(param_4 + lVar5);
          pfVar2 = (float *)(param_3 + (long)iVar6 * 4 + lVar5);
          lVar5 = lVar5 + 0x10;
          fVar7 = fVar7 + *pfVar1 * *pfVar2 + pfVar1[1] * pfVar2[1] + pfVar1[2] * pfVar2[2] +
                  pfVar1[3] * pfVar2[3];
        } while (lVar5 != ((ulong)((param_2 >> 2) - 1) + 1) * 0x10);
        uVar4 = param_2 & 0xfffffffc;
        if ((param_2 & 0xfffffffc) == param_2) goto LAB_00100109;
      }
      lVar5 = (long)(int)uVar4 * 4;
      fVar7 = fVar7 + *(float *)(param_3 + (long)(int)(iVar6 + uVar4) * 4) *
                      *(float *)(param_4 + (long)(int)uVar4 * 4);
      if ((int)(uVar4 + 1) < (int)param_2) {
        fVar7 = fVar7 + *(float *)(param_3 + (long)(int)(uVar4 + 1 + iVar6) * 4) *
                        *(float *)(param_4 + 4 + lVar5);
        if ((int)(uVar4 + 2) < (int)param_2) {
          fVar7 = fVar7 + *(float *)(param_3 + (long)(int)(uVar4 + 2 + iVar6) * 4) *
                          *(float *)(param_4 + 8 + lVar5);
        }
      }
    }
LAB_00100109:
    *param_5 = fVar7;
    param_5 = param_5 + 1;
    iVar6 = iVar6 + param_2;
    if (param_5 == pfVar3) {
      return;
    }
  } while( true );
}

