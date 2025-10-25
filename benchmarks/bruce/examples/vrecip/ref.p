// Function: vrecip
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void vrecip(undefined1 (*param_1) [16],uint param_2)

{
  undefined1 auVar1 [16];
  float fVar2;
  uint uVar3;
  undefined1 (*pauVar4) [16];
  undefined1 (*pauVar5) [16];
  long lVar6;
  undefined1 auVar7 [16];
  
  if (0 < (int)param_2) {
    if (param_2 - 1 < 3) {
      uVar3 = 0;
    }
    else {
      auVar1._4_12_ = _UNK_001000b4;
      auVar1._0_4_ = _LC1;
      pauVar4 = param_1;
      do {
        pauVar5 = pauVar4 + 1;
        auVar7 = divps(auVar1,*pauVar4);
        *pauVar4 = auVar7;
        pauVar4 = pauVar5;
      } while (pauVar5 != param_1 + (ulong)((param_2 >> 2) - 1) + 1);
      uVar3 = param_2 & 0xfffffffc;
      if ((param_2 & 3) == 0) {
        return;
      }
    }
    fVar2 = _LC1;
    lVar6 = (long)(int)uVar3 * 4;
    *(float *)(*param_1 + lVar6) = _LC1 / *(float *)(*param_1 + lVar6);
    if (((int)(uVar3 + 1) < (int)param_2) &&
       (*(float *)(*param_1 + lVar6 + 4) = fVar2 / *(float *)(*param_1 + lVar6 + 4),
       (int)(uVar3 + 2) < (int)param_2)) {
      *(float *)(*param_1 + lVar6 + 8) = fVar2 / *(float *)(*param_1 + lVar6 + 8);
    }
  }
  return;
}

