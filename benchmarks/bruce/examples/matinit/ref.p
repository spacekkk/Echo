// Function: matinit
void matinit(undefined4 *param_1,undefined4 param_2,int param_3,uint param_4)

{
  uint uVar1;
  undefined4 *puVar2;
  int iVar3;
  undefined4 *puVar4;
  int iVar5;
  
  if ((param_3 < 1) || ((int)param_4 < 1)) {
    return;
  }
  iVar3 = 0;
  iVar5 = 0;
  puVar4 = param_1;
  do {
    puVar2 = puVar4;
    if (param_4 - 1 < 3) {
      uVar1 = 0;
LAB_00100084:
      param_1[(int)(iVar3 + uVar1)] = param_2;
      if ((int)(uVar1 + 1) < (int)param_4) {
        param_1[(int)(uVar1 + 1 + iVar3)] = param_2;
        if ((int)(uVar1 + 2) < (int)param_4) {
          param_1[(int)(uVar1 + 2 + iVar3)] = param_2;
        }
      }
    }
    else {
      do {
        *puVar2 = param_2;
        puVar2[1] = param_2;
        puVar2[2] = param_2;
        puVar2[3] = param_2;
        puVar2 = puVar2 + 4;
      } while (puVar2 != puVar4 + ((ulong)((param_4 >> 2) - 1) + 1) * 4);
      uVar1 = param_4 & 0xfffffffc;
      if ((param_4 & 0xfffffffc) != param_4) goto LAB_00100084;
    }
    iVar5 = iVar5 + 1;
    iVar3 = iVar3 + param_4;
    puVar4 = puVar4 + (int)param_4;
    if (param_3 == iVar5) {
      return;
    }
  } while( true );
}

