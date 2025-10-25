// Function: diveq_sca
void diveq_sca(int *param_1,int param_2,int param_3)

{
  int *piVar1;
  int *piVar2;
  
  if (0 < param_3) {
    piVar1 = param_1;
    do {
      piVar2 = piVar1 + 1;
      *piVar1 = *piVar1 / param_2;
      piVar1 = piVar2;
    } while (piVar2 != param_1 + (ulong)(param_3 - 1) + 1);
  }
  return;
}

