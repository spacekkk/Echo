// Function: str_spn
int str_spn(char *param_1,char *param_2)

{
  bool bVar1;
  char cVar2;
  char *pcVar3;
  char cVar4;
  int iVar5;
  
  cVar4 = *param_1;
  if (cVar4 == '\0') {
    iVar5 = 0;
  }
  else {
    iVar5 = 0;
    do {
      if (*param_2 == '\0') {
        return iVar5;
      }
      bVar1 = false;
      pcVar3 = param_2;
      cVar2 = *param_2;
      do {
        if (cVar2 == cVar4) {
          bVar1 = true;
        }
        cVar2 = pcVar3[1];
        pcVar3 = pcVar3 + 1;
      } while (cVar2 != '\0');
      if (!bVar1) {
        return iVar5;
      }
      cVar4 = param_1[1];
      param_1 = param_1 + 1;
      iVar5 = iVar5 + 1;
    } while (cVar4 != '\0');
  }
  return iVar5;
}

