// Function: a_pow_n
int a_pow_n(int param_1,int param_2)

{
  int iVar1;
  int iVar2;
  
  if (0 < param_2) {
    iVar1 = 0;
    iVar2 = 1;
    do {
      iVar1 = iVar1 + 1;
      iVar2 = iVar2 * param_1;
    } while (param_2 != iVar1);
    return iVar2;
  }
  return 1;
}

