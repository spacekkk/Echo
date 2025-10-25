// Function: collatz
int collatz(uint param_1)

{
  int iVar1;
  
  iVar1 = 0;
  if ((int)param_1 < 2) {
    return 0;
  }
  do {
    while( true ) {
      iVar1 = iVar1 + 1;
      if ((param_1 & 1) == 0) break;
      param_1 = param_1 * 3 + 1;
    }
    param_1 = (int)param_1 >> 1;
  } while (param_1 != 1);
  return iVar1;
}

