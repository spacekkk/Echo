// Function: vcopy
void vcopy(long param_1,long param_2,uint param_3)

{
  undefined8 uVar1;
  uint uVar2;
  long lVar3;
  ulong uVar4;
  
  if (0 < (int)param_3) {
    if (((ulong)(param_2 - (param_1 + 4)) < 9) || (param_3 - 1 < 3)) {
      uVar4 = 0;
      do {
        *(undefined4 *)(param_2 + uVar4 * 4) = *(undefined4 *)(param_1 + uVar4 * 4);
        uVar4 = uVar4 + 1;
      } while (uVar4 != param_3);
    }
    else {
      lVar3 = 0;
      do {
        uVar1 = ((undefined8 *)(param_1 + lVar3))[1];
        *(undefined8 *)(param_2 + lVar3) = *(undefined8 *)(param_1 + lVar3);
        ((undefined8 *)(param_2 + lVar3))[1] = uVar1;
        lVar3 = lVar3 + 0x10;
      } while (lVar3 != (ulong)(param_3 >> 2) << 4);
      uVar2 = param_3 & 0xfffffffc;
      if ((param_3 & 3) != 0) {
        uVar4 = (ulong)uVar2;
        lVar3 = uVar4 * 4;
        *(undefined4 *)(param_2 + uVar4 * 4) = *(undefined4 *)(param_1 + uVar4 * 4);
        if (((int)(uVar2 + 1) < (int)param_3) &&
           (*(undefined4 *)(param_2 + 4 + lVar3) = *(undefined4 *)(param_1 + 4 + lVar3),
           (int)(uVar2 + 2) < (int)param_3)) {
          *(undefined4 *)(param_2 + 8 + lVar3) = *(undefined4 *)(param_1 + 8 + lVar3);
          return;
        }
      }
    }
  }
  return;
}

