// Function: count_each
void count_each(uint param_1,long param_2)

{
  int *piVar1;
  bool bVar2;
  
  if (0 < (int)param_1) {
    do {
      piVar1 = (int *)(param_2 + (long)(int)(param_1 % 10) * 4);
      *piVar1 = *piVar1 + 1;
      bVar2 = 9 < (int)param_1;
      param_1 = param_1 / 10;
    } while (bVar2);
  }
  return;
}

