// Function: clamp
void clamp(int *param_1,int param_2)

{
  int *piVar1;
  
  if (0 < param_2) {
    piVar1 = param_1 + (ulong)(param_2 - 1) + 1;
    do {
      if (*param_1 < 0) {
        *param_1 = 0;
      }
      param_1 = param_1 + 1;
    } while (param_1 != piVar1);
  }
  return;
}

