// Function: replace_first
void replace_first(undefined4 *param_1,uint param_2)

{
  undefined4 uVar1;
  uint uVar2;
  undefined4 *puVar3;
  
  if ((-1 < (int)param_2) && (uVar1 = *param_1, 0 < (int)param_2)) {
    if (param_2 - 1 < 3) {
      uVar2 = 0;
    }
    else {
      puVar3 = param_1;
      do {
        *puVar3 = uVar1;
        puVar3[1] = uVar1;
        puVar3[2] = uVar1;
        puVar3[3] = uVar1;
        puVar3 = puVar3 + 4;
      } while (puVar3 != param_1 + (ulong)((param_2 >> 2) - 1) * 4 + 4);
      uVar2 = param_2 & 0xfffffffc;
      if ((param_2 & 3) == 0) {
        return;
      }
    }
    param_1[(int)uVar2] = uVar1;
    if (((int)(uVar2 + 1) < (int)param_2) &&
       (param_1[(long)(int)uVar2 + 1] = uVar1, (int)(uVar2 + 2) < (int)param_2)) {
      param_1[(long)(int)uVar2 + 2] = uVar1;
    }
  }
  return;
}

