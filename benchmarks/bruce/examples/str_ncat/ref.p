// Function: str_ncat
void str_ncat(void)

{
  FUN_00100014();
  return;
}

// Function: FUN_00100014
void FUN_00100014(char *param_1,long param_2,int param_3)

{
  long lVar1;
  
  for (; *param_1 != '\0'; param_1 = param_1 + 1) {
  }
  lVar1 = 0;
  do {
    param_1[lVar1] = *(char *)(param_2 + lVar1);
    if (*(char *)(param_2 + 1 + lVar1) == '\0') {
      return;
    }
    lVar1 = lVar1 + 1;
  } while ((int)lVar1 < param_3);
  return;
}

