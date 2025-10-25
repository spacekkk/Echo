// Function: max_elt
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

uint max_elt(uint *param_1,uint param_2)

{
  uint *puVar1;
  uint *puVar2;
  uint *puVar3;
  uint *puVar4;
  uint uVar5;
  uint uVar6;
  uint uVar7;
  uint uVar8;
  uint uVar9;
  uint uVar10;
  uint uVar11;
  uint uVar12;
  uint uVar13;
  
  if ((int)param_2 < 1) {
    uVar6 = 0x80000000;
  }
  else {
    if (param_2 - 1 < 3) {
      uVar5 = 0;
      uVar6 = 0x80000000;
    }
    else {
      puVar4 = param_1;
      uVar6 = __LC0;
      uVar11 = _UNK_00100104;
      uVar12 = _UNK_00100108;
      uVar13 = _UNK_0010010c;
      do {
        uVar5 = *puVar4;
        puVar1 = puVar4 + 1;
        puVar2 = puVar4 + 2;
        puVar3 = puVar4 + 3;
        puVar4 = puVar4 + 4;
        uVar7 = -(uint)((int)uVar6 < (int)uVar5);
        uVar8 = -(uint)((int)uVar11 < (int)*puVar1);
        uVar9 = -(uint)((int)uVar12 < (int)*puVar2);
        uVar10 = -(uint)((int)uVar13 < (int)*puVar3);
        uVar6 = ~uVar7 & uVar6 | uVar5 & uVar7;
        uVar11 = ~uVar8 & uVar11 | *puVar1 & uVar8;
        uVar12 = ~uVar9 & uVar12 | *puVar2 & uVar9;
        uVar13 = ~uVar10 & uVar13 | *puVar3 & uVar10;
      } while (puVar4 != param_1 + (ulong)((param_2 >> 2) - 1) * 4 + 4);
      uVar5 = param_2 & 0xfffffffc;
      uVar12 = ~-(uint)((int)uVar6 < (int)uVar12) & uVar6 |
               uVar12 & -(uint)((int)uVar6 < (int)uVar12);
      uVar11 = ~-(uint)((int)uVar11 < (int)uVar13) & uVar11 |
               uVar13 & -(uint)((int)uVar11 < (int)uVar13);
      uVar6 = -(uint)((int)uVar12 < (int)uVar11);
      uVar6 = ~uVar6 & uVar12 | uVar11 & uVar6;
      if ((param_2 & 3) == 0) {
        return uVar6;
      }
    }
    if ((int)uVar6 < (int)param_1[(int)uVar5]) {
      uVar6 = param_1[(int)uVar5];
    }
    if ((int)(uVar5 + 1) < (int)param_2) {
      if ((int)uVar6 < (int)param_1[(long)(int)uVar5 + 1]) {
        uVar6 = param_1[(long)(int)uVar5 + 1];
      }
      if ((int)(uVar5 + 2) < (int)param_2) {
        if ((int)uVar6 < (int)param_1[(long)(int)uVar5 + 2]) {
          uVar6 = param_1[(long)(int)uVar5 + 2];
        }
        return uVar6;
      }
    }
  }
  return uVar6;
}

