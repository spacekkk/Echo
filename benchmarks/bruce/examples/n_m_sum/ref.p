// Function: n_m_sum
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int n_m_sum(int param_1,int param_2)

{
  uint uVar1;
  uint uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  int iVar9;
  int iVar10;
  
  if (param_1 < param_2) {
    uVar2 = param_2 - param_1;
    if (uVar2 - 1 < 10) {
      iVar4 = 0;
    }
    else {
      uVar1 = 0;
      iVar3 = 0;
      iVar5 = 0;
      iVar6 = 0;
      iVar7 = 0;
      iVar4 = param_1 + __LC0;
      iVar8 = param_1 + _UNK_001000f4;
      iVar9 = param_1 + _UNK_001000f8;
      iVar10 = param_1 + _UNK_001000fc;
      do {
        uVar1 = uVar1 + 1;
        iVar3 = iVar3 + iVar4;
        iVar5 = iVar5 + iVar8;
        iVar6 = iVar6 + iVar9;
        iVar7 = iVar7 + iVar10;
        iVar4 = iVar4 + __LC1;
        iVar8 = iVar8 + _UNK_00100104;
        iVar9 = iVar9 + _UNK_00100108;
        iVar10 = iVar10 + _UNK_0010010c;
      } while (uVar1 != uVar2 >> 2);
      param_1 = param_1 + (uVar2 & 0xfffffffc);
      iVar4 = iVar3 + iVar6 + iVar5 + iVar7;
      if (uVar2 == (uVar2 & 0xfffffffc)) {
        return iVar4;
      }
    }
    iVar4 = iVar4 + param_1;
    if (param_1 + 1 < param_2) {
      iVar4 = iVar4 + param_1 + 1;
      if (param_1 + 2 < param_2) {
        iVar4 = iVar4 + param_1 + 2;
        if (param_1 + 3 < param_2) {
          iVar4 = iVar4 + param_1 + 3;
          if (param_1 + 4 < param_2) {
            iVar4 = iVar4 + param_1 + 4;
            if (param_1 + 5 < param_2) {
              iVar4 = iVar4 + param_1 + 5;
              if (param_1 + 6 < param_2) {
                iVar4 = iVar4 + param_1 + 6;
                if (param_1 + 7 < param_2) {
                  iVar4 = iVar4 + param_1 + 7;
                  if (param_1 + 8 < param_2) {
                    iVar4 = iVar4 + param_1 + 8;
                    if (param_1 + 9 < param_2) {
                      iVar4 = iVar4 + param_1 + 9;
                    }
                    return iVar4;
                  }
                }
              }
            }
          }
        }
      }
    }
  }
  else {
    iVar4 = 0;
  }
  return iVar4;
}

