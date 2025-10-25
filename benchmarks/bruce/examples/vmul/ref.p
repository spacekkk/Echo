// Function: vmul
void vmul(long param_1,long param_2,long param_3,uint param_4)

{
  undefined8 *puVar1;
  ulong uVar2;
  ulong uVar3;
  long lVar4;
  ulong uVar5;
  uint uVar6;
  
  if (0 < (int)param_4) {
    if (((ulong)(param_3 - (param_1 + 4)) < 9 || param_4 - 1 < 3) ||
       ((ulong)(param_3 - (param_2 + 4)) < 9)) {
      uVar5 = 0;
      do {
        *(int *)(param_3 + uVar5 * 4) =
             *(int *)(param_1 + uVar5 * 4) * *(int *)(param_2 + uVar5 * 4);
        uVar5 = uVar5 + 1;
      } while (uVar5 != param_4);
    }
    else {
      lVar4 = 0;
      do {
        uVar5 = ((ulong *)(param_1 + lVar4))[1];
        uVar2 = ((ulong *)(param_2 + lVar4))[1];
        uVar3 = ((ulong *)(param_1 + lVar4))[1];
        uVar6 = ((uint *)(param_2 + lVar4))[2];
        puVar1 = (undefined8 *)(param_3 + lVar4);
        *puVar1 = CONCAT44((int)((*(ulong *)(param_1 + lVar4) >> 0x20) *
                                (*(ulong *)(param_2 + lVar4) >> 0x20)),
                           (int)((*(ulong *)(param_1 + lVar4) & 0xffffffff) *
                                (ulong)*(uint *)(param_2 + lVar4)));
        *(int *)(puVar1 + 2) = (int)((uVar3 & 0xffffffff) * (ulong)uVar6);
        *(int *)((long)puVar1 + 0x14) = (int)((uVar5 >> 0x20) * (uVar2 >> 0x20));
        lVar4 = lVar4 + 0x10;
      } while (lVar4 != (ulong)(param_4 >> 2) << 4);
      uVar6 = param_4 & 0xfffffffc;
      if ((param_4 & 3) != 0) {
        uVar5 = (ulong)uVar6;
        lVar4 = uVar5 * 4;
        *(int *)(param_3 + uVar5 * 4) =
             *(int *)(param_1 + uVar5 * 4) * *(int *)(param_2 + uVar5 * 4);
        if (((int)(uVar6 + 1) < (int)param_4) &&
           (*(int *)(param_3 + 4 + lVar4) =
                 *(int *)(param_1 + 4 + lVar4) * *(int *)(param_2 + 4 + lVar4),
           (int)(uVar6 + 2) < (int)param_4)) {
          *(int *)(param_3 + 8 + lVar4) =
               *(int *)(param_1 + 8 + lVar4) * *(int *)(param_2 + 8 + lVar4);
          return;
        }
      }
    }
  }
  return;
}

