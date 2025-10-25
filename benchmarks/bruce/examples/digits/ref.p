// Function: digits
int digits(uint param_1)

{
  bool bVar1;
  int iVar2;
  
  iVar2 = 0;
  if (0 < (int)param_1) {
    do {
      iVar2 = iVar2 + 1;
      bVar1 = 9 < (int)param_1;
      param_1 = param_1 / 10;
    } while (bVar1);
  }
  return iVar2;
}

