// Function: fir
void fir(long param_1,int *param_2,int *param_3,int param_4)

{
  int *piVar1;
  int iVar2;
  int iVar3;
  int *piVar4;
  int iVar5;
  int *piVar6;
  
  if (0 < param_4) {
    piVar1 = param_2 + (ulong)(param_4 - 1) + 1;
    do {
      *param_2 = 0;
      iVar5 = 0;
      piVar4 = (int *)(param_1 + (long)param_4 * 4);
      piVar6 = param_3;
      do {
        iVar2 = *piVar6;
        iVar3 = *piVar4;
        piVar4 = piVar4 + -1;
        piVar6 = piVar6 + 1;
        iVar5 = iVar5 + iVar2 * iVar3;
        *param_2 = iVar5;
      } while ((int *)(param_1 + -4) != piVar4);
      param_2 = param_2 + 1;
    } while (param_2 != piVar1);
  }
  return;
}

