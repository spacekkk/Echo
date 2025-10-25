// Function: str_chr
void str_chr(void)

{
  FUN_00100019();
  return;
}

// Function: FUN_00100019
char * FUN_00100019(char *param_1,char param_2)

{
  while( true ) {
    if (*param_1 == '\0') {
      return (char *)0x0;
    }
    if (param_2 == *param_1) break;
    param_1 = param_1 + 1;
  }
  return param_1;
}

