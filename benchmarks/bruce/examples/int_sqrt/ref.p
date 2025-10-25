// Function: int_sqrt
int int_sqrt(int param_1)

{
  int iVar1;
  int iVar2;
  
  if (-1 < param_1) {
    iVar1 = 0;
    do {
      iVar2 = iVar1;
      param_1 = (param_1 - iVar2) - (iVar2 + 1);
      iVar1 = iVar2 + 1;
    } while (-1 < param_1);
    return iVar2;
  }
  return -1;
}

