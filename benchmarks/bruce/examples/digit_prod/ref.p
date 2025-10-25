// Function: digit_prod
int digit_prod(uint param_1)

{
  bool bVar1;
  int iVar2;
  
  iVar2 = 1;
  if (1 < (int)param_1) {
    do {
      iVar2 = iVar2 * (param_1 % 10);
      bVar1 = 0x13 < (int)param_1;
      param_1 = param_1 / 10;
    } while (bVar1);
  }
  return iVar2;
}

