// Function: reverse
void reverse(undefined4 *param_1,int param_2)

{
  undefined8 uVar1;
  undefined8 uVar2;
  undefined4 uVar3;
  undefined4 uVar4;
  undefined4 uVar5;
  undefined4 uVar6;
  undefined4 uVar7;
  undefined4 uVar8;
  undefined4 uVar9;
  undefined4 *puVar10;
  uint uVar11;
  undefined4 *puVar12;
  undefined4 *puVar13;
  long lVar15;
  uint uVar16;
  ulong uVar14;
  
  uVar16 = param_2 / 2;
  if (1 < param_2) {
    lVar15 = (long)param_2;
    if (((long)((ulong)uVar16 * 4) <= (long)(lVar15 * 4 + (ulong)uVar16 * -4)) && (3 < param_2)) {
      if (param_2 < 8) {
        uVar14 = 0;
        uVar11 = 0;
      }
      else {
        puVar10 = param_1 + lVar15 + -4;
        puVar12 = param_1;
        do {
          uVar3 = *puVar10;
          uVar4 = puVar10[1];
          uVar5 = puVar10[2];
          uVar6 = *puVar12;
          uVar7 = puVar12[1];
          uVar8 = puVar12[2];
          uVar9 = puVar12[3];
          puVar13 = puVar12 + 4;
          *puVar12 = puVar10[3];
          puVar12[1] = uVar5;
          puVar12[2] = uVar4;
          puVar12[3] = uVar3;
          *puVar10 = uVar9;
          puVar10[1] = uVar8;
          puVar10[2] = uVar7;
          puVar10[3] = uVar6;
          puVar10 = puVar10 + -4;
          puVar12 = puVar13;
        } while (puVar13 != param_1 + (ulong)((uVar16 >> 2) - 1) * 4 + 4);
        uVar11 = uVar16 & 0xfffffffc;
        uVar14 = (ulong)uVar11;
        if (uVar16 == uVar11) {
          return;
        }
      }
      uVar16 = uVar16 - (int)uVar14;
      if (uVar16 != 1) {
        uVar1 = *(undefined8 *)(param_1 + uVar14);
        uVar2 = *(undefined8 *)(param_1 + ((lVar15 + -2) - uVar14));
        uVar11 = uVar11 + (uVar16 & 0xfffffffe);
        *(ulong *)(param_1 + uVar14) = CONCAT44((int)uVar2,(int)((ulong)uVar2 >> 0x20));
        *(ulong *)(param_1 + ((lVar15 + -2) - uVar14)) =
             CONCAT44((int)uVar1,(int)((ulong)uVar1 >> 0x20));
        if (uVar16 == (uVar16 & 0xfffffffe)) {
          return;
        }
      }
      uVar3 = param_1[(int)uVar11];
      param_1[(int)uVar11] = param_1[(long)(int)(param_2 - uVar11) + -1];
      param_1[(long)(int)(param_2 - uVar11) + -1] = uVar3;
      return;
    }
    puVar10 = param_1 + lVar15;
    lVar15 = 0;
    do {
      puVar12 = puVar10 + -1;
      uVar3 = param_1[lVar15];
      puVar10 = puVar10 + -1;
      param_1[lVar15] = *puVar12;
      lVar15 = lVar15 + 1;
      *puVar10 = uVar3;
    } while ((int)lVar15 < (int)uVar16);
  }
  return;
}

