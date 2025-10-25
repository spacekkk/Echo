// Function: matmul_sca
void matmul_sca(long param_1,long param_2,uint param_3,int param_4,uint param_5)

{
  ulong *puVar1;
  ulong *puVar2;
  undefined8 *puVar3;
  undefined1 auVar4 [16];
  ulong uVar5;
  ulong uVar6;
  long lVar7;
  int iVar8;
  uint uVar9;
  long lVar10;
  int iVar11;
  
  if ((param_4 < 1) || ((int)param_5 < 1)) {
    return;
  }
  iVar11 = 0;
  auVar4._4_4_ = param_3;
  auVar4._0_4_ = param_3;
  auVar4._8_4_ = param_3;
  auVar4._12_4_ = param_3;
  lVar10 = 0;
  uVar9 = param_5 & 0xfffffffc;
  iVar8 = 0;
  do {
    if ((ulong)(param_2 - (param_1 + 4)) < 9) {
LAB_00100148:
      lVar7 = lVar10;
      do {
        *(uint *)(param_2 + lVar7) = *(int *)(param_1 + lVar7) * param_3;
        lVar7 = lVar7 + 4;
      } while (lVar7 != (ulong)param_5 * 4 + lVar10);
    }
    else {
      lVar7 = 0;
      if (param_5 - 1 < 3) goto LAB_00100148;
      do {
        puVar1 = (ulong *)(lVar10 + param_1 + lVar7);
        uVar5 = puVar1[1];
        puVar2 = (ulong *)(lVar10 + param_1 + lVar7);
        uVar6 = puVar2[1];
        puVar3 = (undefined8 *)(param_2 + lVar10 + lVar7);
        *puVar3 = CONCAT44((int)((*puVar1 >> 0x20) * (ulong)param_3),
                           (int)((*puVar2 & 0xffffffff) * (ulong)param_3));
        *(int *)(puVar3 + 2) = (int)((uVar6 & 0xffffffff) * (ulong)param_3);
        *(int *)((long)puVar3 + 0x14) = (int)((uVar5 >> 0x20) * (auVar4._8_8_ >> 0x20));
        lVar7 = lVar7 + 0x10;
      } while (lVar7 != ((ulong)((param_5 >> 2) - 1) + 1) * 0x10);
      if (((uVar9 != param_5) &&
          (*(uint *)(param_2 + (long)(int)(iVar11 + uVar9) * 4) =
                *(int *)(param_1 + (long)(int)(iVar11 + uVar9) * 4) * param_3,
          (int)(uVar9 + 1) < (int)param_5)) &&
         (lVar7 = (long)(int)(iVar11 + uVar9 + 1),
         *(uint *)(param_2 + lVar7 * 4) = *(int *)(param_1 + lVar7 * 4) * param_3,
         (int)(uVar9 + 2) < (int)param_5)) {
        lVar7 = (long)(int)(uVar9 + 2 + iVar11);
        *(uint *)(param_2 + lVar7 * 4) = *(int *)(param_1 + lVar7 * 4) * param_3;
      }
    }
    iVar8 = iVar8 + 1;
    lVar10 = lVar10 + (long)(int)param_5 * 4;
    iVar11 = iVar11 + param_5;
    if (param_4 == iVar8) {
      return;
    }
  } while( true );
}

