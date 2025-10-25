// Function: sort
void sort(long param_1,int param_2)

{
  long lVar1;
  int iVar2;
  long lVar3;
  int iVar4;
  int iVar5;
  
  lVar1 = param_1 + 4;
  iVar2 = 1;
  lVar3 = lVar1;
  if (param_2 < 2) {
    return;
  }
LAB_00100020:
  do {
    iVar4 = (int)*(undefined8 *)(lVar1 + -4);
    iVar5 = (int)((ulong)*(undefined8 *)(lVar1 + -4) >> 0x20);
    if (iVar5 < iVar4) {
      *(ulong *)(lVar1 + -4) = CONCAT44(iVar4,iVar5);
      lVar1 = lVar1 + -4;
      if (lVar1 != param_1) goto LAB_00100020;
    }
    iVar2 = iVar2 + 1;
    lVar1 = lVar3 + 4;
    lVar3 = lVar1;
    if (param_2 == iVar2) {
      return;
    }
  } while( true );
}

