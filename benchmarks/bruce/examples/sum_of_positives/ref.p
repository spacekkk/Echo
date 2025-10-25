// Function: sum_of_positives
void sum_of_positives(long param_1,long param_2,long param_3,int param_4)

{
  int iVar1;
  int iVar2;
  long lVar3;
  int iVar4;
  long lVar5;
  
  if (0 < param_4) {
    lVar3 = 0;
    iVar4 = 0;
    do {
      iVar1 = *(int *)(param_1 + lVar3 * 4);
      if (0 < iVar1) {
        iVar2 = *(int *)(param_2 + lVar3 * 4);
        lVar5 = (long)iVar4;
        if (iVar2 <= iVar1) {
          iVar2 = iVar1;
        }
        iVar4 = iVar4 + 1;
        *(int *)(param_3 + lVar5 * 4) = iVar2 + iVar1;
      }
      lVar3 = lVar3 + 1;
    } while (param_4 != lVar3);
  }
  return;
}

