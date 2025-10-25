// Function: min_so_far_subtracted
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void min_so_far_subtracted(undefined8 param_1,long param_2,long param_3,uint param_4)

{
  uint *puVar1;
  uint *puVar2;
  uint *puVar3;
  int *piVar4;
  int *piVar5;
  int *piVar6;
  long lVar7;
  uint uVar8;
  uint uVar9;
  uint uVar10;
  uint uVar11;
  uint uVar12;
  int iVar13;
  int iVar14;
  int iVar15;
  int iVar16;
  int iVar17;
  undefined8 uVar18;
  undefined8 uVar19;
  int iVar20;
  uint uVar21;
  undefined8 *puVar22;
  long lVar23;
  undefined1 *puVar24;
  undefined1 *puVar26;
  undefined1 *puVar29;
  undefined1 *puVar30;
  undefined1 *puVar31;
  undefined4 *puVar32;
  ulong uVar33;
  uint uVar34;
  long in_FS_OFFSET;
  uint uVar35;
  uint uVar36;
  uint uVar37;
  uint uVar38;
  undefined1 auStack_38 [8];
  long local_30;
  undefined1 *puVar25;
  undefined1 *puVar27;
  undefined1 *puVar28;
  
  uVar19 = _UNK_001003b8;
  uVar18 = __LC0;
  puVar24 = auStack_38;
  local_30 = *(long *)(in_FS_OFFSET + 0x28);
  uVar33 = (long)(int)param_4 * 4 + 0xf;
  uVar21 = (uint)uVar33;
  puVar25 = auStack_38;
  puVar29 = auStack_38;
  while (puVar25 != auStack_38 + -(uVar33 & 0xfffffffffffff000)) {
    puVar24 = puVar29 + -0x1000;
    *(undefined8 *)(puVar29 + -8) = *(undefined8 *)(puVar29 + -8);
    puVar25 = puVar29 + -0x1000;
    puVar29 = puVar29 + -0x1000;
  }
  lVar7 = -(ulong)(uVar21 & 0xff0);
  puVar22 = (undefined8 *)(puVar24 + lVar7);
  puVar32 = (undefined4 *)(puVar24 + lVar7);
  puVar30 = puVar24 + lVar7;
  puVar29 = puVar24 + lVar7;
  puVar31 = puVar24 + lVar7;
  puVar26 = puVar24 + lVar7;
  puVar27 = puVar24 + lVar7;
  puVar28 = puVar24 + lVar7;
  if ((ulong)(uVar21 & 0xff0) != 0) {
    *(undefined8 *)(puVar24 + -8) = *(undefined8 *)(puVar24 + -8);
  }
  if ((int)param_4 < 1) goto LAB_00100272;
  uVar34 = param_4 - 1;
  if (uVar34 < 3) {
    *(undefined4 *)(puVar24 + lVar7) = 1;
    iVar20 = 1;
    if (param_4 == 1) {
      puVar26 = puVar24 + lVar7;
      while (puVar28 != puVar24 + (lVar7 - (uVar33 & 0xfffffffffffff000))) {
        puVar29 = puVar26 + -0x1000;
        *(undefined8 *)(puVar26 + -8) = *(undefined8 *)(puVar26 + -8);
        puVar28 = puVar26 + -0x1000;
        puVar26 = puVar26 + -0x1000;
      }
      puVar30 = puVar29 + -(ulong)(uVar21 & 0xff0);
      if ((ulong)(uVar21 & 0xff0) != 0) {
        *(undefined8 *)(puVar29 + -8) = *(undefined8 *)(puVar29 + -8);
      }
      uVar21 = 0;
    }
    else {
LAB_001000ea:
      puVar32[1] = 1;
      if (iVar20 + 1 < (int)param_4) {
        puVar32[2] = 1;
      }
      puVar29 = puVar24 + lVar7;
      while (puVar27 != puVar24 + (lVar7 - (uVar33 & 0xfffffffffffff000))) {
        puVar26 = puVar29 + -0x1000;
        *(undefined8 *)(puVar29 + -8) = *(undefined8 *)(puVar29 + -8);
        puVar27 = puVar29 + -0x1000;
        puVar29 = puVar29 + -0x1000;
      }
      lVar23 = -(ulong)(uVar21 & 0xff0);
      puVar30 = puVar26 + lVar23;
      if ((ulong)(uVar21 & 0xff0) != 0) {
        *(undefined8 *)(puVar26 + -8) = *(undefined8 *)(puVar26 + -8);
      }
      puVar29 = puVar26 + lVar23;
      if (2 < uVar34) goto LAB_0010014d;
      uVar21 = 0;
    }
LAB_00100196:
    lVar23 = (long)(int)uVar21 * 4;
    iVar20 = *(int *)(param_2 + (long)(int)uVar21 * 4);
    piVar4 = (int *)(puVar24 + lVar23 + lVar7);
    piVar5 = (int *)(puVar30 + lVar23);
    if (iVar20 < *piVar4) {
      iVar20 = *piVar4;
    }
    *piVar5 = iVar20;
    if ((int)(uVar21 + 1) < (int)param_4) {
      iVar20 = *(int *)(param_2 + 4 + lVar23);
      if (iVar20 < piVar4[1]) {
        iVar20 = piVar4[1];
      }
      piVar5[1] = iVar20;
      if ((int)(uVar21 + 2) < (int)param_4) {
        iVar20 = *(int *)(param_2 + 8 + lVar23);
        if (iVar20 < piVar4[2]) {
          iVar20 = piVar4[2];
        }
        piVar5[2] = iVar20;
      }
    }
    if (2 < uVar34) goto LAB_001001fe;
    uVar33 = 0;
    uVar21 = 0;
  }
  else {
    do {
      *puVar22 = uVar18;
      puVar22[1] = uVar19;
      puVar22 = puVar22 + 2;
    } while ((undefined8 *)(puVar24 + (ulong)(param_4 >> 2) * 0x10 + lVar7) != puVar22);
    if ((param_4 & 3) == 0) {
      for (puVar31 = puVar24 + lVar7; puVar31 != puVar24 + (lVar7 - (uVar33 & 0xfffffffffffff000));
          puVar31 = puVar31 + -0x1000) {
        *(undefined8 *)(puVar31 + -8) = *(undefined8 *)(puVar31 + -8);
      }
    }
    else {
      iVar20 = (param_4 & 0xfffffffc) + 1;
      puVar32 = (undefined4 *)(puVar24 + (long)(int)(param_4 & 0xfffffffc) * 4 + lVar7);
      *puVar32 = 1;
      if (iVar20 < (int)param_4) goto LAB_001000ea;
      for (; puVar31 != puVar24 + (lVar7 - (uVar33 & 0xfffffffffffff000));
          puVar31 = puVar31 + -0x1000) {
        *(undefined8 *)(puVar31 + -8) = *(undefined8 *)(puVar31 + -8);
      }
    }
    lVar23 = -(ulong)(uVar21 & 0xff0);
    puVar29 = puVar31 + lVar23;
    if ((ulong)(uVar21 & 0xff0) != 0) {
      *(undefined8 *)(puVar31 + -8) = *(undefined8 *)(puVar31 + -8);
      puVar29 = puVar31 + lVar23;
    }
LAB_0010014d:
    lVar23 = 0;
    do {
      puVar1 = (uint *)(puVar24 + lVar23 + lVar7);
      uVar21 = puVar1[1];
      uVar8 = puVar1[2];
      uVar9 = puVar1[3];
      puVar2 = (uint *)(param_2 + lVar23);
      uVar10 = puVar2[1];
      uVar11 = puVar2[2];
      uVar12 = puVar2[3];
      uVar35 = -(uint)((int)*puVar2 < (int)*puVar1);
      uVar36 = -(uint)((int)uVar10 < (int)uVar21);
      uVar37 = -(uint)((int)uVar11 < (int)uVar8);
      uVar38 = -(uint)((int)uVar12 < (int)uVar9);
      puVar3 = (uint *)(puVar29 + lVar23);
      *puVar3 = ~uVar35 & *puVar2 | *puVar1 & uVar35;
      puVar3[1] = ~uVar36 & uVar10 | uVar21 & uVar36;
      puVar3[2] = ~uVar37 & uVar11 | uVar8 & uVar37;
      puVar3[3] = ~uVar38 & uVar12 | uVar9 & uVar38;
      lVar23 = lVar23 + 0x10;
    } while ((ulong)(param_4 >> 2) << 4 != lVar23);
    uVar21 = param_4 & 0xfffffffc;
    puVar30 = puVar29;
    if ((param_4 & 3) != 0) goto LAB_00100196;
LAB_001001fe:
    lVar23 = 0;
    do {
      piVar4 = (int *)(puVar24 + lVar23 + lVar7);
      iVar20 = piVar4[1];
      iVar13 = piVar4[2];
      iVar14 = piVar4[3];
      piVar5 = (int *)(puVar30 + lVar23);
      iVar15 = piVar5[1];
      iVar16 = piVar5[2];
      iVar17 = piVar5[3];
      piVar6 = (int *)(param_3 + lVar23);
      *piVar6 = *piVar4 - *piVar5;
      piVar6[1] = iVar20 - iVar15;
      piVar6[2] = iVar13 - iVar16;
      piVar6[3] = iVar14 - iVar17;
      lVar23 = lVar23 + 0x10;
    } while ((ulong)(param_4 >> 2) << 4 != lVar23);
    uVar21 = param_4 & 0xfffffffc;
    uVar33 = (ulong)uVar21;
    if (uVar21 == param_4) goto LAB_00100272;
  }
  param_4 = param_4 - (int)uVar33;
  if (param_4 != 1) {
    *(ulong *)(param_3 + uVar33 * 4) =
         CONCAT44((int)((ulong)*(undefined8 *)(puVar24 + uVar33 * 4 + lVar7) >> 0x20) -
                  (int)((ulong)*(undefined8 *)(puVar30 + uVar33 * 4) >> 0x20),
                  (int)*(undefined8 *)(puVar24 + uVar33 * 4 + lVar7) -
                  (int)*(undefined8 *)(puVar30 + uVar33 * 4));
    uVar21 = uVar21 + (param_4 & 0xfffffffe);
    if (param_4 == (param_4 & 0xfffffffe)) goto LAB_00100272;
  }
  lVar23 = (long)(int)uVar21;
  *(int *)(param_3 + lVar23 * 4) =
       *(int *)(puVar24 + lVar23 * 4 + lVar7) - *(int *)(puVar30 + lVar23 * 4);
LAB_00100272:
  if (local_30 == *(long *)(in_FS_OFFSET + 0x28)) {
    return;
  }
                    /* WARNING: Subroutine does not return */
  *(undefined8 *)(puVar30 + -8) = 0x1003a4;
  __stack_chk_fail();
}

// Function: <EXTERNAL>::__stack_chk_fail
/* WARNING: Control flow encountered bad instruction data */

void __stack_chk_fail(void)

{
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

