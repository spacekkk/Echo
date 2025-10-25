// Function: muleq_sca
void muleq_sca(ulong *param_1,uint param_2,uint param_3)

{
  int *piVar1;
  undefined1 auVar2 [16];
  ulong *puVar3;
  ulong *puVar4;
  uint uVar5;
  long lVar6;
  
  if (0 < (int)param_3) {
    if (param_3 - 1 < 3) {
      uVar5 = 0;
    }
    else {
      auVar2._4_4_ = param_2;
      auVar2._0_4_ = param_2;
      auVar2._8_4_ = param_2;
      auVar2._12_4_ = param_2;
      puVar3 = param_1;
      do {
        puVar4 = puVar3 + 2;
        *puVar3 = CONCAT44((int)((*puVar3 >> 0x20) * (ulong)param_2),
                           (int)((*puVar3 & 0xffffffff) * (ulong)param_2));
        *(int *)(puVar3 + 2) = (int)((puVar3[1] & 0xffffffff) * (ulong)param_2);
        *(int *)((long)puVar3 + 0x14) = (int)((puVar3[1] >> 0x20) * (auVar2._8_8_ >> 0x20));
        puVar3 = puVar4;
      } while (puVar4 != param_1 + (ulong)((param_3 >> 2) - 1) * 2 + 2);
      uVar5 = param_3 & 0xfffffffc;
      if ((param_3 & 3) == 0) {
        return;
      }
    }
    lVar6 = (long)(int)uVar5 * 4;
    *(int *)((long)param_1 + lVar6) = *(int *)((long)param_1 + lVar6) * param_2;
    if (((int)(uVar5 + 1) < (int)param_3) &&
       (piVar1 = (int *)((long)param_1 + lVar6 + 4), *piVar1 = *piVar1 * param_2,
       (int)(uVar5 + 2) < (int)param_3)) {
      piVar1 = (int *)((long)param_1 + lVar6 + 8);
      *piVar1 = *piVar1 * param_2;
    }
  }
  return;
}

