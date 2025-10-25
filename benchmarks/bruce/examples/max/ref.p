// Function: max
ulong max(long param_1,int param_2)

{
  int iVar1;
  ulong uVar2;
  int iVar3;
  ulong uVar4;
  
  if (0 < param_2) {
    uVar2 = 0;
    iVar3 = -0x80000000;
    uVar4 = 0xffffffff;
    do {
      iVar1 = *(int *)(param_1 + uVar2 * 4);
      if (iVar3 < iVar1) {
        uVar4 = uVar2 & 0xffffffff;
        iVar3 = iVar1;
      }
      uVar2 = uVar2 + 1;
    } while ((long)param_2 != uVar2);
    return uVar4;
  }
  return 0xffffffff;
}

