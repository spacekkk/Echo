// Function: matmul
void matmul(long param_1,int *param_2,long param_3,int param_4,int param_5,int param_6)

{
  int *piVar1;
  int *piVar2;
  int iVar3;
  int *piVar4;
  int *piVar5;
  int iVar6;
  int *piVar7;
  int iVar8;
  int iVar9;
  long lVar10;
  
  if ((0 < param_4) && (0 < param_6)) {
    lVar10 = 0;
    iVar9 = 0;
    iVar8 = 0;
    do {
      iVar6 = 0;
      piVar5 = (int *)(param_3 + lVar10 * 4);
      piVar7 = param_2;
      do {
        *piVar5 = 0;
        iVar3 = 0;
        piVar1 = (int *)(param_1 + (long)iVar9 * 4);
        piVar4 = piVar7;
        if (0 < param_5) {
          do {
            piVar2 = piVar1 + 1;
            iVar3 = iVar3 + *piVar1 * *piVar4;
            *piVar5 = iVar3;
            piVar1 = piVar2;
            piVar4 = piVar4 + param_6;
          } while ((int *)(param_1 + 4 + ((long)iVar9 + (ulong)(param_5 - 1)) * 4) != piVar2);
        }
        iVar6 = iVar6 + 1;
        piVar5 = piVar5 + 1;
        piVar7 = piVar7 + 1;
      } while (param_6 != iVar6);
      iVar8 = iVar8 + 1;
      iVar9 = iVar9 + param_5;
      lVar10 = lVar10 + param_6;
    } while (param_4 != iVar8);
  }
  return;
}

