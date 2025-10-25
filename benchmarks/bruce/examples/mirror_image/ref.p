// Function: mirror_image
undefined4 mirror_image(int *param_1,long param_2,int param_3)

{
  int *piVar1;
  int *piVar2;
  undefined4 uVar3;
  
  if (0 < param_3) {
    uVar3 = 1;
    piVar1 = param_1 + (ulong)(param_3 - 1) + 1;
    piVar2 = (int *)(param_2 + -4 + (long)param_3 * 4);
    do {
      if (*param_1 != *piVar2) {
        uVar3 = 0;
      }
      param_1 = param_1 + 1;
      piVar2 = piVar2 + -1;
    } while (param_1 != piVar1);
    return uVar3;
  }
  return 1;
}

