// Function: count_odds
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int count_odds(int *param_1,uint param_2)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int *piVar6;
  int *piVar7;
  int *piVar8;
  int *piVar9;
  uint uVar10;
  int iVar11;
  int iVar12;
  int iVar13;
  int iVar14;
  
  if ((int)param_2 < 1) {
    iVar11 = 0;
  }
  else {
    if (param_2 - 1 < 3) {
      uVar10 = 0;
      iVar11 = 0;
    }
    else {
      iVar11 = 0;
      iVar12 = 0;
      iVar13 = 0;
      iVar14 = 0;
      piVar9 = param_1;
      do {
        iVar5 = *piVar9;
        piVar6 = piVar9 + 1;
        piVar7 = piVar9 + 2;
        piVar8 = piVar9 + 3;
        piVar9 = piVar9 + 4;
        iVar3 = iVar5 >> 0x1f;
        iVar4 = *piVar6 >> 0x1f;
        iVar2 = *piVar7 >> 0x1f;
        iVar1 = *piVar8 >> 0x1f;
        iVar11 = iVar11 + (uint)((iVar5 - iVar3 & __LC0) + iVar3 == __LC0);
        iVar12 = iVar12 + (uint)((*piVar6 - iVar4 & _UNK_00100134) + iVar4 == _UNK_00100134);
        iVar13 = iVar13 + (uint)((*piVar7 - iVar2 & _UNK_00100138) + iVar2 == _UNK_00100138);
        iVar14 = iVar14 + (uint)((*piVar8 - iVar1 & _UNK_0010013c) + iVar1 == _UNK_0010013c);
      } while (param_1 + (ulong)((param_2 >> 2) - 1) * 4 + 4 != piVar9);
      uVar10 = param_2 & 0xfffffffc;
      iVar11 = iVar11 + iVar13 + iVar12 + iVar14;
      if ((param_2 & 3) == 0) {
        return iVar11;
      }
    }
    iVar11 = iVar11 + (uint)(param_1[(int)uVar10] % 2 == 1);
    if ((int)(uVar10 + 1) < (int)param_2) {
      iVar11 = iVar11 + (uint)(param_1[(long)(int)uVar10 + 1] % 2 == 1);
      if ((int)(uVar10 + 2) < (int)param_2) {
        return iVar11 + (uint)(param_1[(long)(int)uVar10 + 2] % 2 == 1);
      }
    }
  }
  return iVar11;
}

