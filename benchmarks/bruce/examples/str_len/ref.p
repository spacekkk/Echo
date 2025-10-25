// Function: str_len
int str_len(char *param_1)

{
  char cVar1;
  int iVar2;
  char *pcVar3;
  
  if (*param_1 != '\0') {
    pcVar3 = param_1 + 1;
    do {
      iVar2 = (int)pcVar3;
      cVar1 = *pcVar3;
      pcVar3 = pcVar3 + 1;
    } while (cVar1 != '\0');
    return (1 - (int)(param_1 + 1)) + iVar2;
  }
  return 0;
}

