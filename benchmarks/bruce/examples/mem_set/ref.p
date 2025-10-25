// Function: mem_set
void mem_set(void *param_1,char param_2,int param_3)

{
  if (0 < param_3) {
    memset(param_1,(int)param_2,(long)param_3);
    return;
  }
  return;
}

// Function: <EXTERNAL>::memset
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Unknown calling convention -- yet parameter storage is locked */

void * memset(void *__s,int __c,size_t __n)

{
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

