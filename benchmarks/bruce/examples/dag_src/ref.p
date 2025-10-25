// Function: dag_src
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void dag_src(int *param_1,uint *param_2,uint param_3)

{
  uint *puVar1;
  int iVar2;
  int *piVar3;
  int *piVar4;
  int *piVar5;
  uint uVar6;
  int *piVar7;
  uint uVar8;
  int iVar9;
  int *piVar10;
  uint uVar11;
  uint uVar12;
  
  if ((int)param_3 < 1) {
    return;
  }
  puVar1 = param_2 + (ulong)(param_3 - 1) + 1;
  iVar9 = 0;
  piVar10 = param_1;
  do {
    if (param_3 - 1 < 3) {
      uVar8 = 0;
      uVar6 = 1;
LAB_001000d3:
      if (param_1[(int)(iVar9 + uVar8)] != 0) {
        uVar6 = 0;
      }
      if ((int)(uVar8 + 1) < (int)param_3) {
        if (param_1[(int)(uVar8 + 1 + iVar9)] != 0) {
          uVar6 = 0;
        }
        if (((int)(uVar8 + 2) < (int)param_3) && (param_1[(int)(uVar8 + 2 + iVar9)] != 0)) {
          uVar6 = 0;
        }
      }
    }
    else {
      piVar7 = piVar10;
      uVar8 = __LC0;
      uVar6 = _UNK_00100154;
      uVar11 = _UNK_00100158;
      uVar12 = _UNK_0010015c;
      do {
        iVar2 = *piVar7;
        piVar3 = piVar7 + 1;
        piVar4 = piVar7 + 2;
        piVar5 = piVar7 + 3;
        piVar7 = piVar7 + 4;
        uVar8 = uVar8 & -(uint)(iVar2 == 0);
        uVar6 = uVar6 & -(uint)(*piVar3 == 0);
        uVar11 = uVar11 & -(uint)(*piVar4 == 0);
        uVar12 = uVar12 & -(uint)(*piVar5 == 0);
      } while (piVar10 + ((ulong)((param_3 >> 2) - 1) + 1) * 4 != piVar7);
      uVar8 = ~-(uint)((int)uVar8 < (int)uVar11) & uVar11 |
              uVar8 & -(uint)((int)uVar8 < (int)uVar11);
      uVar6 = ~-(uint)((int)uVar6 < (int)uVar12) & uVar12 |
              uVar6 & -(uint)((int)uVar6 < (int)uVar12);
      uVar11 = -(uint)((int)uVar8 < (int)uVar6);
      uVar6 = ~uVar11 & uVar6 | uVar8 & uVar11;
      uVar8 = param_3 & 0xfffffffc;
      if (param_3 != (param_3 & 0xfffffffc)) goto LAB_001000d3;
    }
    *param_2 = uVar6;
    param_2 = param_2 + 1;
    iVar9 = iVar9 + param_3;
    piVar10 = piVar10 + (int)param_3;
    if (puVar1 == param_2) {
      return;
    }
  } while( true );
}

