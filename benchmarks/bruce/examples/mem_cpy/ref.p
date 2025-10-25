// Function: mem_cpy
void mem_cpy(long param_1,long param_2,uint param_3)

{
  undefined8 uVar1;
  int iVar2;
  long lVar3;
  ulong uVar4;
  uint uVar5;
  int iVar6;
  uint uVar7;
  
  if ((int)param_3 < 1) {
    return;
  }
  if (((ulong)(param_1 - (param_2 + 1)) < 0xf) || (param_3 - 1 < 7)) {
    uVar4 = 0;
    do {
      *(undefined1 *)(param_1 + uVar4) = *(undefined1 *)(param_2 + uVar4);
      uVar4 = uVar4 + 1;
    } while (uVar4 != param_3);
    return;
  }
  if (param_3 - 1 < 0xf) {
    uVar4 = 0;
    uVar5 = 0;
    uVar7 = param_3;
  }
  else {
    lVar3 = 0;
    do {
      uVar1 = ((undefined8 *)(param_2 + lVar3))[1];
      *(undefined8 *)(param_1 + lVar3) = *(undefined8 *)(param_2 + lVar3);
      ((undefined8 *)(param_1 + lVar3))[1] = uVar1;
      lVar3 = lVar3 + 0x10;
    } while (lVar3 != (ulong)(param_3 >> 4) << 4);
    uVar5 = param_3 & 0xfffffff0;
    uVar4 = (ulong)uVar5;
    if (param_3 == uVar5) {
      return;
    }
    uVar7 = param_3 - uVar5;
    if ((param_3 - uVar5) - 1 < 7) goto LAB_00100092;
  }
  *(undefined8 *)(param_1 + uVar4) = *(undefined8 *)(param_2 + uVar4);
  uVar5 = uVar5 + (uVar7 & 0xfffffff8);
  if (uVar7 == (uVar7 & 0xfffffff8)) {
    return;
  }
LAB_00100092:
  *(undefined1 *)(param_1 + (int)uVar5) = *(undefined1 *)(param_2 + (int)uVar5);
  iVar6 = uVar5 + 1;
  if (iVar6 < (int)param_3) {
    *(undefined1 *)(param_1 + iVar6) = *(undefined1 *)(param_2 + iVar6);
    iVar6 = uVar5 + 2;
    if (iVar6 < (int)param_3) {
      *(undefined1 *)(param_1 + iVar6) = *(undefined1 *)(param_2 + iVar6);
      iVar6 = uVar5 + 3;
      if (iVar6 < (int)param_3) {
        *(undefined1 *)(param_1 + iVar6) = *(undefined1 *)(param_2 + iVar6);
        iVar6 = uVar5 + 4;
        if (iVar6 < (int)param_3) {
          *(undefined1 *)(param_1 + iVar6) = *(undefined1 *)(param_2 + iVar6);
          iVar6 = uVar5 + 5;
          if (iVar6 < (int)param_3) {
            iVar2 = uVar5 + 6;
            *(undefined1 *)(param_1 + iVar6) = *(undefined1 *)(param_2 + iVar6);
            if (iVar2 < (int)param_3) {
              *(undefined1 *)(param_1 + iVar2) = *(undefined1 *)(param_2 + iVar2);
              return;
            }
          }
        }
      }
    }
  }
  return;
}

