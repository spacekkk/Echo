// Function: str_cspn
int str_cspn(char *param_1,char *param_2)

{
  char cVar1;
  char *pcVar2;
  char cVar3;
  int iVar4;
  
  cVar3 = *param_1;
  if (cVar3 == '\0') {
    iVar4 = 0;
  }
  else {
    iVar4 = 0;
    cVar1 = *param_2;
    pcVar2 = param_2;
    do {
      while (cVar1 != '\0') {
        if (cVar1 == cVar3) {
          return iVar4;
        }
        cVar1 = pcVar2[1];
        pcVar2 = pcVar2 + 1;
      }
      cVar3 = param_1[1];
      param_1 = param_1 + 1;
      iVar4 = iVar4 + 1;
      cVar1 = *param_2;
      pcVar2 = param_2;
    } while (cVar3 != '\0');
  }
  return iVar4;
}

