// Function: vabs
void vabs(uint *param_1,uint param_2)

{
  uint *puVar1;
  uint *puVar2;
  uint uVar3;
  uint uVar4;
  uint uVar5;
  uint uVar6;
  
  if (0 < (int)param_2) {
    if (param_2 - 1 < 3) {
      uVar3 = 0;
    }
    else {
      puVar1 = param_1;
      do {
        puVar2 = puVar1 + 4;
        uVar3 = (int)*puVar1 >> 0x1f;
        uVar4 = (int)puVar1[1] >> 0x1f;
        uVar5 = (int)puVar1[2] >> 0x1f;
        uVar6 = (int)puVar1[3] >> 0x1f;
        *puVar1 = -((*puVar1 ^ uVar3) - uVar3);
        puVar1[1] = -((puVar1[1] ^ uVar4) - uVar4);
        puVar1[2] = -((puVar1[2] ^ uVar5) - uVar5);
        puVar1[3] = -((puVar1[3] ^ uVar6) - uVar6);
        puVar1 = puVar2;
      } while (puVar2 != param_1 + (ulong)((param_2 >> 2) - 1) * 4 + 4);
      uVar3 = param_2 & 0xfffffffc;
      if ((param_2 & 3) == 0) {
        return;
      }
    }
    uVar4 = param_1[(int)uVar3];
    uVar5 = -uVar4;
    if (0 < (int)uVar4) {
      uVar5 = uVar4;
    }
    param_1[(int)uVar3] = -uVar5;
    if ((int)(uVar3 + 1) < (int)param_2) {
      uVar4 = param_1[(long)(int)uVar3 + 1];
      uVar5 = -uVar4;
      if (0 < (int)uVar4) {
        uVar5 = uVar4;
      }
      param_1[(long)(int)uVar3 + 1] = -uVar5;
      if ((int)(uVar3 + 2) < (int)param_2) {
        uVar4 = param_1[(long)(int)uVar3 + 2];
        uVar5 = -uVar4;
        if (0 < (int)uVar4) {
          uVar5 = uVar4;
        }
        param_1[(long)(int)uVar3 + 2] = -uVar5;
      }
    }
  }
  return;
}

