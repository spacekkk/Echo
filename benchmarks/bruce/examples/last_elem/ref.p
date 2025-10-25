// Function: last_elem
undefined4 last_elem(long param_1,int param_2)

{
  if (0 < param_2) {
    return *(undefined4 *)(param_1 + (ulong)(param_2 - 1) * 4);
  }
  return 0;
}

