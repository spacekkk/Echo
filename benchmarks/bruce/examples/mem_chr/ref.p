// Function: mem_chr
char * mem_chr(long param_1,char param_2,int param_3)

{
  int iVar1;
  char *pcVar2;
  
  if (param_3 < 1) {
    return (char *)0x0;
  }
  iVar1 = 0;
  pcVar2 = (char *)0x0;
  do {
    if (pcVar2 != (char *)0x0) {
      return pcVar2;
    }
    pcVar2 = (char *)(iVar1 + param_1);
    while (iVar1 = iVar1 + 1, *pcVar2 != param_2) {
      pcVar2 = pcVar2 + 1;
      if (param_3 <= iVar1) {
        return (char *)0x0;
      }
    }
    if (param_3 <= iVar1) {
      return pcVar2;
    }
  } while( true );
}

