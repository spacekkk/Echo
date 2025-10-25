// Function: reverse_int
int reverse_int(uint param_1)

{
  bool bVar1;
  int iVar2;
  
  iVar2 = 0;
  if (0 < (int)param_1) {
    do {
      iVar2 = param_1 % 10 + iVar2 * 10;
      bVar1 = 9 < (int)param_1;
      param_1 = param_1 / 10;
    } while (bVar1);
  }
  return iVar2;
}

