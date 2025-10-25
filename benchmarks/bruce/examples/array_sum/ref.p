// Function: array_sum
int array_sum(int *param_1,uint param_2)

{
  int iVar1;
  int *piVar2;
  int *piVar3;
  int *piVar4;
  int *piVar5;
  uint uVar6;
  int iVar7;
  int iVar8;
  int iVar9;
  int iVar10;
  
  if ((int)param_2 < 1) {
    iVar7 = 0;
  }
  else {
    if (param_2 - 1 < 3) {
      uVar6 = 0;
      iVar7 = 0;
    }
    else {
      iVar7 = 0;
      iVar8 = 0;
      iVar9 = 0;
      iVar10 = 0;
      piVar5 = param_1;
      do {
        iVar1 = *piVar5;
        piVar2 = piVar5 + 1;
        piVar3 = piVar5 + 2;
        piVar4 = piVar5 + 3;
        piVar5 = piVar5 + 4;
        iVar7 = iVar7 + iVar1;
        iVar8 = iVar8 + *piVar2;
        iVar9 = iVar9 + *piVar3;
        iVar10 = iVar10 + *piVar4;
      } while (piVar5 != param_1 + (ulong)((param_2 >> 2) - 1) * 4 + 4);
      uVar6 = param_2 & 0xfffffffc;
      iVar7 = iVar7 + iVar9 + iVar8 + iVar10;
      if ((param_2 & 3) == 0) {
        return iVar7;
      }
    }
    iVar7 = iVar7 + param_1[(int)uVar6];
    if ((int)(uVar6 + 1) < (int)param_2) {
      iVar7 = iVar7 + param_1[(long)(int)uVar6 + 1];
      if ((int)(uVar6 + 2) < (int)param_2) {
        return iVar7 + param_1[(long)(int)uVar6 + 2];
      }
    }
  }
  return iVar7;
}

