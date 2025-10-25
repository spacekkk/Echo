// Function: fact_fact
int fact_fact(int param_1)

{
  int iVar1;
  
  iVar1 = 1;
  if (1 < param_1) {
    do {
      iVar1 = iVar1 * param_1;
      param_1 = param_1 + -2;
    } while (1 < param_1);
    return iVar1;
  }
  return iVar1;
}

