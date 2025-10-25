// Function: array_inc
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void array_inc(int *param_1,uint param_2)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int *piVar5;
  int *piVar6;
  uint uVar7;
  
  iVar4 = _UNK_0010008c;
  iVar3 = _UNK_00100088;
  iVar2 = _UNK_00100084;
  iVar1 = __LC0;
  if (0 < (int)param_2) {
    if (param_2 - 1 < 3) {
      uVar7 = 0;
    }
    else {
      piVar5 = param_1;
      do {
        piVar6 = piVar5 + 4;
        *piVar5 = *piVar5 + iVar1;
        piVar5[1] = piVar5[1] + iVar2;
        piVar5[2] = piVar5[2] + iVar3;
        piVar5[3] = piVar5[3] + iVar4;
        piVar5 = piVar6;
      } while (piVar6 != param_1 + (ulong)((param_2 >> 2) - 1) * 4 + 4);
      uVar7 = param_2 & 0xfffffffc;
      if ((param_2 & 3) == 0) {
        return;
      }
    }
    param_1[(int)uVar7] = param_1[(int)uVar7] + 1;
    if (((int)(uVar7 + 1) < (int)param_2) &&
       (param_1[(long)(int)uVar7 + 1] = param_1[(long)(int)uVar7 + 1] + 1,
       (int)(uVar7 + 2) < (int)param_2)) {
      param_1[(long)(int)uVar7 + 2] = param_1[(long)(int)uVar7 + 2] + 1;
    }
  }
  return;
}

