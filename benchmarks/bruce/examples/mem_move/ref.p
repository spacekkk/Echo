// Function: mem_move
void mem_move(void *param_1,void *param_2,uint param_3)

{
  undefined8 uVar1;
  int iVar2;
  long lVar3;
  void *__dest;
  ulong uVar4;
  uint uVar5;
  uint uVar6;
  int iVar7;
  size_t __size;
  
  if ((param_2 <= param_1) &&
     (__size = (size_t)(int)param_3, param_1 < (void *)((long)param_2 + __size))) {
    __dest = malloc(__size);
    if (0 < (int)param_3) {
      memcpy(__dest,param_2,__size);
      memcpy(param_1,__dest,__size);
    }
    free(__dest);
    return;
  }
  if ((int)param_3 < 1) {
    return;
  }
  if (((ulong)((long)param_1 - ((long)param_2 + 1)) < 0xf) || (param_3 - 1 < 7)) {
    uVar4 = 0;
    do {
      *(undefined1 *)((long)param_1 + uVar4) = *(undefined1 *)((long)param_2 + uVar4);
      uVar4 = uVar4 + 1;
    } while (uVar4 != param_3);
    return;
  }
  if (param_3 - 1 < 0xf) {
    uVar4 = 0;
    uVar6 = 0;
    uVar5 = param_3;
  }
  else {
    lVar3 = 0;
    do {
      uVar1 = ((undefined8 *)((long)param_2 + lVar3))[1];
      *(undefined8 *)((long)param_1 + lVar3) = *(undefined8 *)((long)param_2 + lVar3);
      ((undefined8 *)((long)param_1 + lVar3))[1] = uVar1;
      lVar3 = lVar3 + 0x10;
    } while (lVar3 != (ulong)(param_3 >> 4) << 4);
    uVar6 = param_3 & 0xfffffff0;
    uVar4 = (ulong)uVar6;
    if (param_3 == uVar6) {
      return;
    }
    uVar5 = param_3 - uVar6;
    if ((param_3 - uVar6) - 1 < 7) goto LAB_001000b3;
  }
  *(undefined8 *)((long)param_1 + uVar4) = *(undefined8 *)((long)param_2 + uVar4);
  uVar6 = uVar6 + (uVar5 & 0xfffffff8);
  if (uVar5 == (uVar5 & 0xfffffff8)) {
    return;
  }
LAB_001000b3:
  *(undefined1 *)((long)param_1 + (long)(int)uVar6) =
       *(undefined1 *)((long)param_2 + (long)(int)uVar6);
  iVar7 = uVar6 + 1;
  if (iVar7 < (int)param_3) {
    *(undefined1 *)((long)param_1 + (long)iVar7) = *(undefined1 *)((long)param_2 + (long)iVar7);
    iVar7 = uVar6 + 2;
    if (iVar7 < (int)param_3) {
      *(undefined1 *)((long)param_1 + (long)iVar7) = *(undefined1 *)((long)param_2 + (long)iVar7);
      iVar7 = uVar6 + 3;
      if (iVar7 < (int)param_3) {
        *(undefined1 *)((long)param_1 + (long)iVar7) = *(undefined1 *)((long)param_2 + (long)iVar7);
        iVar7 = uVar6 + 4;
        if (iVar7 < (int)param_3) {
          *(undefined1 *)((long)param_1 + (long)iVar7) =
               *(undefined1 *)((long)param_2 + (long)iVar7);
          iVar7 = uVar6 + 5;
          if (iVar7 < (int)param_3) {
            iVar2 = uVar6 + 6;
            *(undefined1 *)((long)param_1 + (long)iVar7) =
                 *(undefined1 *)((long)param_2 + (long)iVar7);
            if (iVar2 < (int)param_3) {
              *(undefined1 *)((long)param_1 + (long)iVar2) =
                   *(undefined1 *)((long)param_2 + (long)iVar2);
            }
          }
        }
      }
    }
  }
  return;
}

// Function: <EXTERNAL>::malloc
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Unknown calling convention -- yet parameter storage is locked */

void * malloc(size_t __size)

{
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

// Function: <EXTERNAL>::memcpy
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Unknown calling convention -- yet parameter storage is locked */

void * memcpy(void *__dest,void *__src,size_t __n)

{
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

// Function: <EXTERNAL>::free
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Unknown calling convention -- yet parameter storage is locked */

void free(void *__ptr)

{
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

