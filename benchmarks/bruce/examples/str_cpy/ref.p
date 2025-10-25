// Function: str_cpy
void str_cpy(long param_1,char *param_2)

{
  long lVar1;
  char cVar2;
  
  cVar2 = *param_2;
  if (cVar2 != '\0') {
    lVar1 = 0;
    do {
      *(char *)(param_1 + lVar1) = cVar2;
      lVar1 = lVar1 + 1;
      cVar2 = param_2[lVar1];
    } while (cVar2 != '\0');
  }
  return;
}

