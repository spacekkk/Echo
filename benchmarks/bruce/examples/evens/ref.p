// Function: evens
void evens(uint *param_1,long param_2,int param_3)

{
  uint *puVar1;
  int iVar2;
  long lVar3;
  
  if (0 < param_3) {
    iVar2 = 0;
    puVar1 = param_1 + (ulong)(param_3 - 1) + 1;
    do {
      if ((*param_1 & 1) == 0) {
        lVar3 = (long)iVar2;
        iVar2 = iVar2 + 1;
        *(uint *)(param_2 + lVar3 * 4) = *param_1;
      }
      param_1 = param_1 + 1;
    } while (puVar1 != param_1);
  }
  return;
}

