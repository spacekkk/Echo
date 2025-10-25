// Function: sum_n
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int sum_n(uint param_1)

{
  uint uVar1;
  bool bVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  int iVar9;
  int iVar10;
  
  if ((int)param_1 < 1) {
    iVar4 = 0;
  }
  else {
    if ((int)param_1 < 0xb) {
      iVar4 = 0;
    }
    else {
      uVar1 = 0;
      iVar3 = 0;
      iVar5 = 0;
      iVar6 = 0;
      iVar7 = 0;
      iVar4 = param_1 + __LC0;
      iVar8 = param_1 + _UNK_001000e4;
      iVar9 = param_1 + _UNK_001000e8;
      iVar10 = param_1 + _UNK_001000ec;
      do {
        uVar1 = uVar1 + 1;
        iVar3 = iVar3 + iVar4;
        iVar5 = iVar5 + iVar8;
        iVar6 = iVar6 + iVar9;
        iVar7 = iVar7 + iVar10;
        iVar4 = iVar4 + __LC1;
        iVar8 = iVar8 + _UNK_001000f4;
        iVar9 = iVar9 + _UNK_001000f8;
        iVar10 = iVar10 + _UNK_001000fc;
      } while (param_1 >> 2 != uVar1);
      iVar4 = iVar3 + iVar6 + iVar5 + iVar7;
      bVar2 = param_1 == (param_1 & 0xfffffffc);
      param_1 = param_1 - (param_1 & 0xfffffffc);
      if (bVar2) {
        return iVar4;
      }
    }
    iVar4 = iVar4 + param_1;
    if (param_1 - 1 != 0) {
      iVar4 = iVar4 + (param_1 - 1);
      if (param_1 - 2 != 0) {
        iVar4 = iVar4 + (param_1 - 2);
        if (param_1 - 3 != 0) {
          iVar4 = iVar4 + (param_1 - 3);
          if (param_1 - 4 != 0) {
            iVar4 = iVar4 + (param_1 - 4);
            if (param_1 - 5 != 0) {
              iVar4 = iVar4 + (param_1 - 5);
              if (param_1 - 6 != 0) {
                iVar4 = iVar4 + (param_1 - 6);
                if (param_1 - 7 != 0) {
                  iVar4 = iVar4 + (param_1 - 7);
                  if (param_1 - 8 != 0) {
                    return iVar4 + (param_1 - 8) + -9 + param_1;
                  }
                }
              }
            }
          }
        }
      }
    }
  }
  return iVar4;
}

