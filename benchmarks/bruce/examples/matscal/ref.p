// Function: matscal
void matscal(ulong *param_1,uint param_2,int param_3,uint param_4)

{
  int *piVar1;
  undefined1 auVar2 [16];
  uint uVar3;
  ulong *puVar4;
  ulong *puVar5;
  int iVar6;
  ulong *puVar7;
  int iVar8;
  
  if ((param_3 < 1) || ((int)param_4 < 1)) {
    return;
  }
  auVar2._4_4_ = param_2;
  auVar2._0_4_ = param_2;
  auVar2._8_4_ = param_2;
  auVar2._12_4_ = param_2;
  iVar6 = 0;
  iVar8 = 0;
  puVar7 = param_1;
  do {
    puVar4 = puVar7;
    if (param_4 - 1 < 3) {
      uVar3 = 0;
LAB_001000b8:
      piVar1 = (int *)((long)param_1 + (long)(int)(iVar6 + uVar3) * 4);
      *piVar1 = *piVar1 * param_2;
      if ((int)(uVar3 + 1) < (int)param_4) {
        piVar1 = (int *)((long)param_1 + (long)(int)(uVar3 + 1 + iVar6) * 4);
        *piVar1 = *piVar1 * param_2;
        if ((int)(uVar3 + 2) < (int)param_4) {
          piVar1 = (int *)((long)param_1 + (long)(int)(uVar3 + 2 + iVar6) * 4);
          *piVar1 = *piVar1 * param_2;
        }
      }
    }
    else {
      do {
        puVar5 = puVar4 + 2;
        *puVar4 = CONCAT44((int)((*puVar4 >> 0x20) * (ulong)param_2),
                           (int)((*puVar4 & 0xffffffff) * (ulong)param_2));
        *(int *)(puVar4 + 2) = (int)((puVar4[1] & 0xffffffff) * (ulong)param_2);
        *(int *)((long)puVar4 + 0x14) = (int)((puVar4[1] >> 0x20) * (auVar2._8_8_ >> 0x20));
        puVar4 = puVar5;
      } while (puVar5 != puVar7 + ((ulong)((param_4 >> 2) - 1) + 1) * 2);
      uVar3 = param_4 & 0xfffffffc;
      if ((param_4 & 0xfffffffc) != param_4) goto LAB_001000b8;
    }
    iVar8 = iVar8 + 1;
    iVar6 = iVar6 + param_4;
    puVar7 = (ulong *)((long)puVar7 + (long)(int)param_4 * 4);
    if (param_3 == iVar8) {
      return;
    }
  } while( true );
}

