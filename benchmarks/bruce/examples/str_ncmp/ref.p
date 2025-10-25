// Function: str_ncmp
int str_ncmp(char *param_1,long param_2,int param_3)

{
  char *pcVar1;
  int iVar2;
  long lVar3;
  int iVar4;
  char cVar5;
  
  cVar5 = *param_1;
  lVar3 = 0;
  iVar4 = 0;
  if (cVar5 == '\0') {
    return 0;
  }
  do {
    while( true ) {
      pcVar1 = (char *)(param_2 + lVar3);
      if ((*pcVar1 == '\0') || (param_3 <= (int)lVar3)) goto LAB_0010003e;
      if (iVar4 != 0) break;
      lVar3 = lVar3 + 1;
      iVar4 = (int)cVar5;
      cVar5 = param_1[lVar3];
      iVar4 = iVar4 - *pcVar1;
      if (cVar5 == '\0') goto LAB_0010003e;
    }
    lVar3 = lVar3 + 1;
    cVar5 = param_1[lVar3];
  } while (cVar5 != '\0');
LAB_0010003e:
  iVar2 = -(uint)(iVar4 != 0);
  if (0 < iVar4) {
    iVar2 = 1;
  }
  return iVar2;
}

