// Function: triangle_prod
int triangle_prod(int param_1)

{
  int iVar1;
  int iVar2;
  int iVar3;
  
  iVar3 = 1;
  if ((1 < param_1) && (iVar2 = 2, param_1 != 2)) {
    do {
      iVar1 = 1;
      do {
        iVar3 = iVar3 * iVar1;
        iVar1 = iVar1 + 1;
      } while (iVar2 != iVar1);
      iVar2 = iVar2 + 1;
    } while (param_1 != iVar2);
  }
  return iVar3;
}

