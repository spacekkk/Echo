// Function: str_cat
void str_cat(void)

{
  FUN_00100014();
  return;
}

// Function: FUN_00100014
void FUN_00100014(char *param_1,char *param_2)

{
  char *pcVar1;
  
  for (; *param_1 != '\0'; param_1 = param_1 + 1) {
  }
  do {
    pcVar1 = param_2 + 1;
    *param_1 = *param_2;
    param_2 = pcVar1;
    param_1 = param_1 + 1;
  } while (*pcVar1 != '\0');
  return;
}

