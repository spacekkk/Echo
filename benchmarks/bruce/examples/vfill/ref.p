// Function: vfill
void vfill(undefined4 *param_1,undefined4 param_2,uint param_3)

{
  uint uVar1;
  undefined4 *puVar2;
  
  if (0 < (int)param_3) {
    if (param_3 - 1 < 3) {
      uVar1 = 0;
    }
    else {
      puVar2 = param_1;
      do {
        *puVar2 = param_2;
        puVar2[1] = param_2;
        puVar2[2] = param_2;
        puVar2[3] = param_2;
        puVar2 = puVar2 + 4;
      } while (puVar2 != param_1 + (ulong)((param_3 >> 2) - 1) * 4 + 4);
      uVar1 = param_3 & 0xfffffffc;
      if ((param_3 & 3) == 0) {
        return;
      }
    }
    param_1[(int)uVar1] = param_2;
    if (((int)(uVar1 + 1) < (int)param_3) &&
       (param_1[(long)(int)uVar1 + 1] = param_2, (int)(uVar1 + 2) < (int)param_3)) {
      param_1[(long)(int)uVar1 + 2] = param_2;
    }
  }
  return;
}

