// Function: last_zero_idx
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

uint last_zero_idx(int *param_1,uint param_2)

{
  int iVar1;
  int *piVar2;
  int *piVar3;
  int *piVar4;
  int *piVar5;
  uint uVar6;
  uint uVar7;
  uint uVar8;
  uint uVar9;
  uint uVar10;
  uint uVar11;
  uint uVar12;
  uint uVar13;
  
  if ((int)param_2 < 1) {
    uVar7 = 0;
  }
  else {
    if (param_2 - 1 < 3) {
      uVar6 = 0;
      uVar7 = 0;
    }
    else {
      uVar13 = 0xffffffff;
      uVar10 = 0xffffffff;
      uVar11 = 0xffffffff;
      uVar12 = 0xffffffff;
      piVar5 = param_1;
      uVar7 = __LC0;
      uVar6 = _UNK_00100124;
      uVar8 = _UNK_00100128;
      uVar9 = _UNK_0010012c;
      do {
        iVar1 = *piVar5;
        piVar2 = piVar5 + 1;
        piVar3 = piVar5 + 2;
        piVar4 = piVar5 + 3;
        piVar5 = piVar5 + 4;
        uVar10 = ~-(uint)(iVar1 == 0) & uVar10 | uVar7 & -(uint)(iVar1 == 0);
        uVar11 = ~-(uint)(*piVar2 == 0) & uVar11 | uVar6 & -(uint)(*piVar2 == 0);
        uVar12 = ~-(uint)(*piVar3 == 0) & uVar12 | uVar8 & -(uint)(*piVar3 == 0);
        uVar13 = ~-(uint)(*piVar4 == 0) & uVar13 | uVar9 & -(uint)(*piVar4 == 0);
        uVar7 = uVar7 + __LC1;
        uVar6 = uVar6 + _UNK_00100134;
        uVar8 = uVar8 + _UNK_00100138;
        uVar9 = uVar9 + _UNK_0010013c;
      } while (param_1 + (ulong)((param_2 >> 2) - 1) * 4 + 4 != piVar5);
      uVar6 = ~-(uint)((int)uVar10 < (int)uVar12) & uVar10 |
              uVar12 & -(uint)((int)uVar10 < (int)uVar12);
      uVar8 = ~-(uint)((int)uVar11 < (int)uVar13) & uVar11 |
              uVar13 & -(uint)((int)uVar11 < (int)uVar13);
      uVar7 = -(uint)((int)uVar6 < (int)uVar8);
      uVar7 = ~uVar7 & uVar6 | uVar8 & uVar7;
      if (uVar7 == 0xffffffff) {
        uVar7 = 0;
      }
      uVar6 = param_2 & 0xfffffffc;
      if ((param_2 & 3) == 0) {
        return uVar7;
      }
    }
    if (param_1[(int)uVar6] == 0) {
      uVar7 = uVar6;
    }
    if ((int)(uVar6 + 1) < (int)param_2) {
      uVar8 = uVar6 + 1;
      if (param_1[(long)(int)uVar6 + 1] != 0) {
        uVar8 = uVar7;
      }
      if ((int)(uVar6 + 2) < (int)param_2) {
        uVar7 = uVar6 + 2;
        if (param_1[(long)(int)uVar6 + 2] != 0) {
          uVar7 = uVar8;
        }
        return uVar7;
      }
      return uVar8;
    }
  }
  return uVar7;
}

