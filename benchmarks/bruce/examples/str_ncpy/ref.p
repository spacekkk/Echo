// Function: str_ncpy
void str_ncpy(long param_1,char *param_2,int param_3)

{
  long lVar1;
  char cVar2;
  
  cVar2 = *param_2;
  if ((cVar2 != '\0') && (0 < param_3)) {
    lVar1 = 0;
    do {
      *(char *)(param_1 + lVar1) = cVar2;
      cVar2 = param_2[lVar1 + 1];
      if (cVar2 == '\0') {
        return;
      }
      lVar1 = lVar1 + 1;
    } while (lVar1 != param_3);
  }
  return;
}

