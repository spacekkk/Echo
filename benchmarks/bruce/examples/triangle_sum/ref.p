// Function: triangle_sum
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int triangle_sum(int param_1)

{
  uint uVar1;
  int iVar2;
  uint uVar3;
  uint uVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  int iVar9;
  int iVar10;
  int iVar11;
  int iVar12;
  
  if (param_1 < 2) {
    return 0;
  }
  uVar3 = 1;
  iVar5 = 0;
  if (param_1 != 2) {
    do {
      uVar4 = uVar3 + 1;
      if (uVar3 - 1 < 10) {
        iVar2 = 1;
LAB_00100098:
        iVar5 = iVar5 + iVar2;
        if (iVar2 < (int)uVar3) {
          iVar5 = iVar5 + iVar2 + 1;
          if (iVar2 + 1 < (int)uVar3) {
            iVar5 = iVar5 + iVar2 + 2;
            if (iVar2 + 2 < (int)uVar3) {
              iVar5 = iVar5 + iVar2 + 3;
              if (iVar2 + 3 < (int)uVar3) {
                iVar5 = iVar5 + iVar2 + 4;
                if (iVar2 + 4 < (int)uVar3) {
                  iVar5 = iVar5 + iVar2 + 5;
                  if (iVar2 + 5 < (int)uVar3) {
                    iVar5 = iVar5 + iVar2 + 6;
                    if (iVar2 + 6 < (int)uVar3) {
                      iVar5 = iVar5 + iVar2 + 7;
                      if (iVar2 + 7 < (int)uVar3) {
                        iVar5 = iVar5 + iVar2 + 8;
                        if (iVar2 + 8 < (int)uVar3) {
                          iVar5 = iVar2 + 9 + iVar5;
                        }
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
        uVar1 = 0;
        iVar6 = 0;
        iVar7 = 0;
        iVar8 = 0;
        iVar9 = 0;
        iVar2 = __LC0;
        iVar10 = _UNK_00100124;
        iVar11 = _UNK_00100128;
        iVar12 = _UNK_0010012c;
        do {
          uVar1 = uVar1 + 1;
          iVar6 = iVar6 + iVar2;
          iVar7 = iVar7 + iVar10;
          iVar8 = iVar8 + iVar11;
          iVar9 = iVar9 + iVar12;
          iVar2 = iVar2 + __LC1;
          iVar10 = iVar10 + _UNK_00100134;
          iVar11 = iVar11 + _UNK_00100138;
          iVar12 = iVar12 + _UNK_0010013c;
        } while (uVar3 >> 2 != uVar1);
        iVar5 = iVar5 + iVar6 + iVar8 + iVar7 + iVar9;
        iVar2 = (uVar3 & 0xfffffffc) + 1;
        if (uVar3 != (uVar3 & 0xfffffffc)) goto LAB_00100098;
      }
      uVar3 = uVar4;
    } while (uVar4 != param_1 - 1U);
  }
  return iVar5;
}

