// Function: member
undefined8 member(int *param_1,int param_2,int param_3)

{
  int *piVar1;
  undefined8 uVar2;
  
  if (0 < param_2) {
    piVar1 = param_1 + (ulong)(param_2 - 1) + 1;
    uVar2 = 0;
    do {
      if (param_3 == *param_1) {
        uVar2 = 1;
      }
      param_1 = param_1 + 1;
    } while (param_1 != piVar1);
    return uVar2;
  }
  return 0;
}

