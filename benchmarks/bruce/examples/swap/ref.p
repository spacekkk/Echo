// Function: swap
void swap(long param_1,long param_2,uint param_3)

{
  undefined8 *puVar1;
  undefined4 uVar2;
  undefined8 uVar3;
  undefined8 uVar4;
  undefined8 uVar5;
  long lVar6;
  undefined4 *puVar7;
  undefined4 *puVar8;
  uint uVar9;
  undefined8 *puVar11;
  ulong uVar10;
  
  if (0 < (int)param_3) {
    if (((ulong)((param_1 + 0xf) - param_2) < 0x1f) || (param_3 == 1)) {
      lVar6 = 0;
      do {
        uVar2 = *(undefined4 *)(param_1 + lVar6 * 4);
        *(undefined4 *)(param_1 + lVar6 * 4) = *(undefined4 *)(param_2 + lVar6 * 4);
        *(undefined4 *)(param_2 + lVar6 * 4) = uVar2;
        lVar6 = lVar6 + 1;
      } while (lVar6 != (int)param_3);
      return;
    }
    if (param_3 - 1 < 3) {
      uVar10 = 0;
      uVar9 = 0;
    }
    else {
      lVar6 = 0;
      do {
        uVar3 = *(undefined8 *)(param_1 + lVar6);
        uVar4 = ((undefined8 *)(param_1 + lVar6))[1];
        uVar5 = ((undefined8 *)(param_2 + lVar6))[1];
        *(undefined8 *)(param_1 + lVar6) = *(undefined8 *)(param_2 + lVar6);
        ((undefined8 *)(param_1 + lVar6))[1] = uVar5;
        *(undefined8 *)(param_2 + lVar6) = uVar3;
        ((undefined8 *)(param_2 + lVar6))[1] = uVar4;
        lVar6 = lVar6 + 0x10;
      } while (lVar6 != (ulong)(param_3 >> 2) << 4);
      uVar9 = param_3 & 0xfffffffc;
      uVar10 = (ulong)uVar9;
      if (param_3 == uVar9) {
        return;
      }
      param_3 = param_3 - uVar9;
      if (param_3 == 1) goto LAB_0010009c;
    }
    puVar1 = (undefined8 *)(param_1 + uVar10 * 4);
    puVar11 = (undefined8 *)(uVar10 * 4 + param_2);
    uVar3 = *puVar1;
    *puVar1 = *puVar11;
    *puVar11 = uVar3;
    uVar9 = uVar9 + (param_3 & 0xfffffffe);
    if (param_3 != (param_3 & 0xfffffffe)) {
LAB_0010009c:
      puVar8 = (undefined4 *)(param_1 + (long)(int)uVar9 * 4);
      puVar7 = (undefined4 *)((long)(int)uVar9 * 4 + param_2);
      uVar2 = *puVar8;
      *puVar8 = *puVar7;
      *puVar7 = uVar2;
      return;
    }
  }
  return;
}

