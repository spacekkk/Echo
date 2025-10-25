// Function: fact
int fact(int param_1)

{
  int iVar1;
  
  iVar1 = 1;
  if (1 < param_1) {
    do {
      iVar1 = iVar1 * param_1;
      param_1 = param_1 + -1;
    } while (param_1 != 1);
    return iVar1;
  }
  return iVar1;
}

