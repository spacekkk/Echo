// Function: min_elt
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

uint min_elt(uint *param_1,uint param_2)

{
  uint *puVar1;
  uint *puVar2;
  uint *puVar3;
  uint uVar4;
  uint *puVar5;
  uint *puVar6;
  uint *puVar7;
  uint *puVar8;
  uint uVar9;
  uint uVar10;
  uint uVar11;
  uint uVar12;
  uint uVar13;
  
  if ((int)param_2 < 1) {
    uVar10 = 0x7fffffff;
  }
  else {
    if (param_2 - 1 < 3) {
      uVar9 = 0;
      uVar10 = 0x7fffffff;
    }
    else {
      puVar8 = param_1;
      uVar10 = __LC0;
      uVar11 = _UNK_00100104;
      uVar12 = _UNK_00100108;
      uVar13 = _UNK_0010010c;
      do {
        uVar9 = *puVar8;
        puVar1 = puVar8 + 1;
        puVar2 = puVar8 + 2;
        puVar3 = puVar8 + 3;
        uVar4 = *puVar8;
        puVar5 = puVar8 + 1;
        puVar6 = puVar8 + 2;
        puVar7 = puVar8 + 3;
        puVar8 = puVar8 + 4;
        uVar10 = uVar10 & -(uint)((int)uVar10 < (int)uVar9) |
                 ~-(uint)((int)uVar10 < (int)uVar9) & uVar4;
        uVar11 = uVar11 & -(uint)((int)uVar11 < (int)*puVar1) |
                 ~-(uint)((int)uVar11 < (int)*puVar1) & *puVar5;
        uVar12 = uVar12 & -(uint)((int)uVar12 < (int)*puVar2) |
                 ~-(uint)((int)uVar12 < (int)*puVar2) & *puVar6;
        uVar13 = uVar13 & -(uint)((int)uVar13 < (int)*puVar3) |
                 ~-(uint)((int)uVar13 < (int)*puVar3) & *puVar7;
      } while (puVar8 != param_1 + (ulong)((param_2 >> 2) - 1) * 4 + 4);
      uVar9 = param_2 & 0xfffffffc;
      uVar12 = ~-(uint)((int)uVar10 < (int)uVar12) & uVar12 |
               uVar10 & -(uint)((int)uVar10 < (int)uVar12);
      uVar11 = ~-(uint)((int)uVar11 < (int)uVar13) & uVar13 |
               uVar11 & -(uint)((int)uVar11 < (int)uVar13);
      uVar10 = -(uint)((int)uVar12 < (int)uVar11);
      uVar10 = ~uVar10 & uVar11 | uVar12 & uVar10;
      if ((param_2 & 3) == 0) {
        return uVar10;
      }
    }
    if ((int)param_1[(int)uVar9] < (int)uVar10) {
      uVar10 = param_1[(int)uVar9];
    }
    if ((int)(uVar9 + 1) < (int)param_2) {
      if ((int)param_1[(long)(int)uVar9 + 1] < (int)uVar10) {
        uVar10 = param_1[(long)(int)uVar9 + 1];
      }
      if ((int)(uVar9 + 2) < (int)param_2) {
        if ((int)param_1[(long)(int)uVar9 + 2] < (int)uVar10) {
          uVar10 = param_1[(long)(int)uVar9 + 2];
        }
        return uVar10;
      }
    }
  }
  return uVar10;
}

