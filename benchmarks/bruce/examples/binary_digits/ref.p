// Function: binary_digits
int binary_digits(int param_1)

{
  int iVar1;
  
  iVar1 = 1;
  if (1 < param_1) {
    do {
      param_1 = param_1 >> 1;
      iVar1 = iVar1 + 1;
    } while (param_1 != 1);
    return iVar1;
  }
  return iVar1;
}

