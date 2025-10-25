// Function: search
ulong search(long param_1,int param_2,int param_3)

{
  int iVar1;
  uint uVar2;
  ulong uVar3;
  int iVar4;
  
  if (param_3 < 1) {
    return 0xffffffff;
  }
  iVar4 = 0;
  uVar2 = 0xffffffff;
  while (uVar2 == 0xffffffff) {
    uVar3 = (ulong)iVar4;
    iVar1 = *(int *)(param_1 + uVar3 * 4);
    while (iVar1 != param_2) {
      uVar3 = uVar3 + 1;
      iVar4 = (int)uVar3;
      if (param_3 <= iVar4) goto LAB_00100016;
      iVar1 = *(int *)(param_1 + uVar3 * 4);
    }
    iVar4 = iVar4 + 1;
    uVar2 = (uint)uVar3;
    if (param_3 <= iVar4) {
      return uVar3 & 0xffffffff;
    }
  }
LAB_00100016:
  return (ulong)uVar2;
}

