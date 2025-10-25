// Function: n_m_prod
int n_m_prod(int param_1,int param_2)

{
  int iVar1;
  
  iVar1 = 1;
  if (param_1 < param_2) {
    do {
      iVar1 = iVar1 * param_1;
      param_1 = param_1 + 1;
    } while (param_2 != param_1);
    return iVar1;
  }
  return iVar1;
}

