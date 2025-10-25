// Function: mem_cmp
int mem_cmp(long param_1,long param_2,int param_3)

{
  int iVar1;
  long lVar2;
  int iVar3;
  
  if (0 < param_3) {
    iVar3 = 0;
    for (lVar2 = 1;
        (iVar3 == 0 &&
        (iVar3 = (int)*(char *)(param_1 + -1 + lVar2) - (int)*(char *)(param_2 + -1 + lVar2),
        param_3 != lVar2)); lVar2 = lVar2 + 1) {
    }
    iVar1 = -(uint)(iVar3 != 0);
    if (0 < iVar3) {
      iVar1 = 1;
    }
    return iVar1;
  }
  return 0;
}

