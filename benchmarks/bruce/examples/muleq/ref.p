// Function: muleq
void muleq(long param_1,long param_2,uint param_3)

{
  undefined8 *puVar1;
  int *piVar2;
  ulong uVar3;
  ulong uVar4;
  uint uVar5;
  long lVar6;
  ulong uVar7;
  
  if (0 < (int)param_3) {
    if (((ulong)(param_1 - (param_2 + 4)) < 9) || (param_3 - 1 < 3)) {
      uVar7 = 0;
      do {
        *(int *)(param_1 + uVar7 * 4) =
             *(int *)(param_1 + uVar7 * 4) * *(int *)(param_2 + uVar7 * 4);
        uVar7 = uVar7 + 1;
      } while (uVar7 != param_3);
    }
    else {
      lVar6 = 0;
      do {
        uVar7 = ((ulong *)(param_1 + lVar6))[1];
        uVar3 = ((ulong *)(param_2 + lVar6))[1];
        uVar4 = ((ulong *)(param_1 + lVar6))[1];
        uVar5 = ((uint *)(param_2 + lVar6))[2];
        puVar1 = (undefined8 *)(param_1 + lVar6);
        *puVar1 = CONCAT44((int)((*(ulong *)(param_1 + lVar6) >> 0x20) *
                                (*(ulong *)(param_2 + lVar6) >> 0x20)),
                           (int)((*(ulong *)(param_1 + lVar6) & 0xffffffff) *
                                (ulong)*(uint *)(param_2 + lVar6)));
        *(int *)(puVar1 + 2) = (int)((uVar4 & 0xffffffff) * (ulong)uVar5);
        *(int *)((long)puVar1 + 0x14) = (int)((uVar7 >> 0x20) * (uVar3 >> 0x20));
        lVar6 = lVar6 + 0x10;
      } while (lVar6 != (ulong)(param_3 >> 2) << 4);
      uVar5 = param_3 & 0xfffffffc;
      if ((param_3 & 3) != 0) {
        lVar6 = (ulong)uVar5 * 4;
        *(int *)(param_1 + lVar6) = *(int *)(param_1 + lVar6) * *(int *)(param_2 + (ulong)uVar5 * 4)
        ;
        if (((int)(uVar5 + 1) < (int)param_3) &&
           (piVar2 = (int *)(param_1 + 4 + lVar6), *piVar2 = *piVar2 * *(int *)(param_2 + 4 + lVar6)
           , (int)(uVar5 + 2) < (int)param_3)) {
          piVar2 = (int *)(param_1 + 8 + lVar6);
          *piVar2 = *piVar2 * *(int *)(param_2 + 8 + lVar6);
          return;
        }
      }
    }
  }
  return;
}

