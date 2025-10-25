// Function: elementwise_sum_of_negated_sum_and_max
void elementwise_sum_of_negated_sum_and_max(long param_1,long param_2,long param_3,uint param_4)

{
  uint *puVar1;
  uint *puVar2;
  int *piVar3;
  int iVar4;
  long lVar5;
  uint uVar6;
  uint uVar7;
  uint uVar8;
  uint uVar9;
  uint uVar10;
  int iVar11;
  undefined1 *puVar12;
  ulong uVar13;
  long lVar14;
  int *piVar15;
  int iVar16;
  undefined1 *puVar17;
  uint uVar19;
  long in_FS_OFFSET;
  uint uVar20;
  uint uVar21;
  uint uVar22;
  uint uVar23;
  undefined1 auStack_28 [8];
  long local_20;
  undefined1 *puVar18;
  
  puVar17 = auStack_28;
  local_20 = *(long *)(in_FS_OFFSET + 0x28);
  uVar13 = (long)(int)param_4 * 4 + 0xf;
  puVar18 = auStack_28;
  puVar12 = auStack_28;
  while (puVar18 != auStack_28 + -(uVar13 & 0xfffffffffffff000)) {
    puVar17 = puVar12 + -0x1000;
    *(undefined8 *)(puVar12 + -8) = *(undefined8 *)(puVar12 + -8);
    puVar18 = puVar12 + -0x1000;
    puVar12 = puVar12 + -0x1000;
  }
  uVar13 = (ulong)((uint)uVar13 & 0xff0);
  lVar5 = -uVar13;
  if (uVar13 != 0) {
    *(undefined8 *)(puVar17 + -8) = *(undefined8 *)(puVar17 + -8);
  }
  if (0 < (int)param_4) {
    uVar13 = 0;
    iVar16 = 1;
    do {
      iVar16 = iVar16 - *(int *)(param_1 + uVar13 * 4);
      *(int *)(puVar17 + uVar13 * 4 + lVar5) = iVar16;
      uVar13 = uVar13 + 1;
    } while (uVar13 != param_4);
    if (((ulong)(param_3 - (param_1 + 4)) < 9 || param_4 - 1 < 3) ||
       ((ulong)(param_3 - (param_2 + 4)) < 9)) {
      uVar13 = 0;
      do {
        iVar16 = *(int *)(param_2 + uVar13 * 4);
        iVar4 = *(int *)(param_1 + uVar13 * 4);
        if (iVar16 < iVar4) {
          iVar16 = iVar4;
        }
        *(int *)(param_3 + uVar13 * 4) = iVar16 + *(int *)(puVar17 + uVar13 * 4 + lVar5);
        uVar13 = uVar13 + 1;
      } while (uVar13 != param_4);
    }
    else {
      lVar14 = 0;
      do {
        puVar1 = (uint *)(param_1 + lVar14);
        uVar19 = puVar1[1];
        uVar6 = puVar1[2];
        uVar7 = puVar1[3];
        puVar2 = (uint *)(param_2 + lVar14);
        uVar8 = puVar2[1];
        uVar9 = puVar2[2];
        uVar10 = puVar2[3];
        piVar15 = (int *)(puVar17 + lVar14 + lVar5);
        iVar16 = piVar15[1];
        iVar4 = piVar15[2];
        iVar11 = piVar15[3];
        uVar20 = -(uint)((int)*puVar2 < (int)*puVar1);
        uVar21 = -(uint)((int)uVar8 < (int)uVar19);
        uVar22 = -(uint)((int)uVar9 < (int)uVar6);
        uVar23 = -(uint)((int)uVar10 < (int)uVar7);
        piVar3 = (int *)(param_3 + lVar14);
        *piVar3 = (~uVar20 & *puVar2 | *puVar1 & uVar20) + *piVar15;
        piVar3[1] = (~uVar21 & uVar8 | uVar19 & uVar21) + iVar16;
        piVar3[2] = (~uVar22 & uVar9 | uVar6 & uVar22) + iVar4;
        piVar3[3] = (~uVar23 & uVar10 | uVar7 & uVar23) + iVar11;
        lVar14 = lVar14 + 0x10;
      } while (lVar14 != (ulong)(param_4 >> 2) << 4);
      uVar19 = param_4 & 0xfffffffc;
      if ((param_4 & 3) != 0) {
        uVar13 = (ulong)uVar19;
        iVar16 = *(int *)(param_1 + uVar13 * 4);
        iVar4 = *(int *)(param_2 + uVar13 * 4);
        lVar14 = uVar13 * 4;
        piVar15 = (int *)(puVar17 + lVar14 + lVar5);
        if (iVar16 < iVar4) {
          iVar16 = iVar4;
        }
        *(int *)(param_3 + uVar13 * 4) = iVar16 + *piVar15;
        if ((int)(uVar19 + 1) < (int)param_4) {
          iVar16 = *(int *)(param_1 + 4 + lVar14);
          iVar4 = *(int *)(param_2 + 4 + lVar14);
          if (iVar16 < iVar4) {
            iVar16 = iVar4;
          }
          *(int *)(param_3 + 4 + lVar14) = iVar16 + piVar15[1];
          if ((int)(uVar19 + 2) < (int)param_4) {
            iVar16 = *(int *)(param_1 + 8 + lVar14);
            iVar4 = *(int *)(param_2 + 8 + lVar14);
            if (iVar16 < iVar4) {
              iVar16 = iVar4;
            }
            *(int *)(param_3 + 8 + lVar14) = iVar16 + piVar15[2];
          }
        }
      }
    }
  }
  if (local_20 == *(long *)(in_FS_OFFSET + 0x28)) {
    return;
  }
                    /* WARNING: Subroutine does not return */
  *(undefined8 *)(puVar17 + lVar5 + -8) = 0x1001dd;
  __stack_chk_fail();
}

// Function: <EXTERNAL>::__stack_chk_fail
/* WARNING: Control flow encountered bad instruction data */

void __stack_chk_fail(void)

{
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

