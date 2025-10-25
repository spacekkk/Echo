// Function: subeq_sca
void subeq_sca(int *param_1,int param_2,uint param_3)

{
  int *piVar1;
  int *piVar2;
  uint uVar3;
  
  if (0 < (int)param_3) {
    if (param_3 - 1 < 3) {
      uVar3 = 0;
    }
    else {
      piVar1 = param_1;
      do {
        piVar2 = piVar1 + 4;
        *piVar1 = *piVar1 - param_2;
        piVar1[1] = piVar1[1] - param_2;
        piVar1[2] = piVar1[2] - param_2;
        piVar1[3] = piVar1[3] - param_2;
        piVar1 = piVar2;
      } while (piVar2 != param_1 + (ulong)((param_3 >> 2) - 1) * 4 + 4);
      uVar3 = param_3 & 0xfffffffc;
      if ((param_3 & 3) == 0) {
        return;
      }
    }
    param_1[(int)uVar3] = param_1[(int)uVar3] - param_2;
    if (((int)(uVar3 + 1) < (int)param_3) &&
       (param_1[(long)(int)uVar3 + 1] = param_1[(long)(int)uVar3 + 1] - param_2,
       (int)(uVar3 + 2) < (int)param_3)) {
      param_1[(long)(int)uVar3 + 2] = param_1[(long)(int)uVar3 + 2] - param_2;
    }
  }
  return;
}

