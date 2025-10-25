// Function: merge
void merge(long param_1,long param_2,int *param_3,int param_4,int param_5)

{
  int *piVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  long lVar5;
  int iVar6;
  
  if (param_4 + param_5 < 1) {
    return;
  }
  piVar1 = param_3 + (ulong)((param_4 + param_5) - 1) + 1;
  iVar6 = 0;
  iVar3 = 0;
  do {
    if (iVar3 < param_4) {
      if (iVar6 < param_5) {
        iVar2 = *(int *)(param_1 + (long)iVar3 * 4);
        iVar4 = *(int *)(param_2 + (long)iVar6 * 4);
        if (iVar2 < iVar4) {
          iVar3 = iVar3 + 1;
          iVar4 = iVar2;
        }
        else {
          iVar6 = iVar6 + 1;
        }
        goto LAB_00100045;
      }
      if (param_4 <= iVar3) goto LAB_00100078;
      lVar5 = (long)iVar3;
      iVar3 = iVar3 + 1;
      *param_3 = *(int *)(param_1 + lVar5 * 4);
    }
    else {
LAB_00100078:
      lVar5 = (long)iVar6;
      iVar6 = iVar6 + 1;
      iVar4 = *(int *)(param_2 + lVar5 * 4);
LAB_00100045:
      *param_3 = iVar4;
    }
    param_3 = param_3 + 1;
    if (param_3 == piVar1) {
      return;
    }
  } while( true );
}

