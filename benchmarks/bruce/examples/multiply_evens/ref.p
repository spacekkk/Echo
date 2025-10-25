// Function: multiply_evens
void multiply_evens(long param_1,int *param_2,int param_3,int *param_4)

{
  uint uVar1;
  long lVar2;
  
  if (0 < param_3) {
    lVar2 = 0;
    do {
      uVar1 = *(int *)(param_1 + lVar2 * 4) - param_2[lVar2];
      if ((uVar1 & 1) == 0) {
        *param_4 = uVar1 * *param_2;
      }
      lVar2 = lVar2 + 1;
    } while (param_3 != lVar2);
  }
  return;
}

