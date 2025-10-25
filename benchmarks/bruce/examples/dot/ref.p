// Function: dot
int dot(long param_1,long param_2,uint param_3)

{
  ulong *puVar1;
  ulong *puVar2;
  ulong *puVar3;
  uint *puVar4;
  long lVar5;
  uint uVar6;
  long lVar7;
  int iVar8;
  int iVar9;
  int iVar10;
  int iVar11;
  
  if ((int)param_3 < 1) {
    iVar8 = 0;
  }
  else {
    if (param_3 - 1 < 3) {
      uVar6 = 0;
      iVar8 = 0;
    }
    else {
      lVar5 = 0;
      iVar8 = 0;
      iVar9 = 0;
      iVar10 = 0;
      iVar11 = 0;
      do {
        puVar1 = (ulong *)(param_1 + lVar5);
        puVar2 = (ulong *)(param_2 + lVar5);
        puVar3 = (ulong *)(param_1 + lVar5);
        puVar4 = (uint *)(param_2 + lVar5);
        lVar5 = lVar5 + 0x10;
        iVar8 = iVar8 + (int)((*puVar3 & 0xffffffff) * (ulong)*puVar4);
        iVar9 = iVar9 + (int)((*puVar1 >> 0x20) * (*puVar2 >> 0x20));
        iVar10 = iVar10 + (int)((puVar3[1] & 0xffffffff) * (ulong)puVar4[2]);
        iVar11 = iVar11 + (int)((puVar1[1] >> 0x20) * (puVar2[1] >> 0x20));
      } while (lVar5 != (ulong)(param_3 >> 2) << 4);
      uVar6 = param_3 & 0xfffffffc;
      iVar8 = iVar8 + iVar10 + iVar9 + iVar11;
      if ((param_3 & 3) == 0) {
        return iVar8;
      }
    }
    lVar7 = (long)(int)uVar6;
    lVar5 = lVar7 * 4;
    iVar8 = iVar8 + *(int *)(param_1 + lVar7 * 4) * *(int *)(param_2 + lVar7 * 4);
    if ((int)(uVar6 + 1) < (int)param_3) {
      iVar8 = iVar8 + *(int *)(param_1 + 4 + lVar5) * *(int *)(param_2 + 4 + lVar5);
      if ((int)(uVar6 + 2) < (int)param_3) {
        return iVar8 + *(int *)(param_2 + 8 + lVar5) * *(int *)(param_1 + 8 + lVar5);
      }
    }
  }
  return iVar8;
}

