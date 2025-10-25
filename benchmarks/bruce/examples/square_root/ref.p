// Function: square_root
void square_root(float *param_1,int param_2)

{
  float *pfVar1;
  float *pfVar2;
  float fVar3;
  
  if (param_2 < 1) {
    return;
  }
  pfVar1 = param_1;
  do {
    while (fVar3 = *pfVar1, fVar3 < 0.0) {
      fVar3 = sqrtf(fVar3);
      *pfVar1 = fVar3;
      pfVar1 = pfVar1 + 1;
      if (pfVar1 == param_1 + (ulong)(param_2 - 1) + 1) {
        return;
      }
    }
    pfVar2 = pfVar1 + 1;
    *pfVar1 = SQRT(fVar3);
    pfVar1 = pfVar2;
  } while (pfVar2 != param_1 + (ulong)(param_2 - 1) + 1);
  return;
}

// Function: <EXTERNAL>::sqrtf
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Unknown calling convention -- yet parameter storage is locked */

float sqrtf(float __x)

{
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

