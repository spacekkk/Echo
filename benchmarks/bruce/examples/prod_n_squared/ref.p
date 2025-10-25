// Function: prod_n_squared
int prod_n_squared(int param_1)

{
  int iVar1;
  int iVar2;
  
  if (1 < param_1) {
    iVar2 = 1;
    iVar1 = 1;
    do {
      iVar1 = iVar1 * iVar2 * iVar2;
      iVar2 = iVar2 + 1;
    } while (param_1 != iVar2);
    return iVar1;
  }
  return 1;
}

