// Function: sum_abs
int sum_abs(uint *param_1,uint param_2)

{
  uint *puVar1;
  uint *puVar2;
  uint *puVar3;
  uint *puVar4;
  uint uVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  int iVar9;
  uint uVar10;
  uint uVar11;
  uint uVar12;
  uint uVar13;
  
  if ((int)param_2 < 1) {
    iVar6 = 0;
  }
  else {
    if (param_2 - 1 < 3) {
      uVar5 = 0;
      iVar6 = 0;
    }
    else {
      iVar6 = 0;
      iVar7 = 0;
      iVar8 = 0;
      iVar9 = 0;
      puVar4 = param_1;
      do {
        uVar5 = *puVar4;
        puVar1 = puVar4 + 1;
        puVar2 = puVar4 + 2;
        puVar3 = puVar4 + 3;
        puVar4 = puVar4 + 4;
        uVar10 = (int)uVar5 >> 0x1f;
        uVar11 = (int)*puVar1 >> 0x1f;
        uVar12 = (int)*puVar2 >> 0x1f;
        uVar13 = (int)*puVar3 >> 0x1f;
        iVar6 = iVar6 + ((uVar5 ^ uVar10) - uVar10);
        iVar7 = iVar7 + ((*puVar1 ^ uVar11) - uVar11);
        iVar8 = iVar8 + ((*puVar2 ^ uVar12) - uVar12);
        iVar9 = iVar9 + ((*puVar3 ^ uVar13) - uVar13);
      } while (puVar4 != param_1 + (ulong)((param_2 >> 2) - 1) * 4 + 4);
      uVar5 = param_2 & 0xfffffffc;
      iVar6 = iVar6 + iVar8 + iVar7 + iVar9;
      if ((param_2 & 3) == 0) {
        return iVar6;
      }
    }
    uVar10 = param_1[(int)uVar5];
    uVar11 = -uVar10;
    if (0 < (int)uVar10) {
      uVar11 = uVar10;
    }
    iVar6 = iVar6 + uVar11;
    if ((int)(uVar5 + 1) < (int)param_2) {
      uVar10 = param_1[(long)(int)uVar5 + 1];
      uVar11 = -uVar10;
      if (0 < (int)uVar10) {
        uVar11 = uVar10;
      }
      iVar6 = iVar6 + uVar11;
      if ((int)(uVar5 + 2) < (int)param_2) {
        uVar5 = param_1[(long)(int)uVar5 + 2];
        uVar10 = -uVar5;
        if (0 < (int)uVar5) {
          uVar10 = uVar5;
        }
        return iVar6 + uVar10;
      }
    }
  }
  return iVar6;
}

