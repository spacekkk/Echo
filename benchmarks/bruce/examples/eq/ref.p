// Function: eq
undefined4 eq(long param_1,long param_2,int param_3)

{
  long lVar1;
  undefined4 uVar2;
  
  if (0 < param_3) {
    lVar1 = 0;
    uVar2 = 1;
    do {
      if (*(int *)(param_1 + lVar1 * 4) != *(int *)(param_2 + lVar1 * 4)) {
        uVar2 = 0;
      }
      lVar1 = lVar1 + 1;
    } while (param_3 != lVar1);
    return uVar2;
  }
  return 1;
}

