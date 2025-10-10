#include <stdio.h>
int a_pow_n(int a, int n);
int a_pow_n_ref(int a, int n) {
  int ret = 1;
  for (int i = 0; i < n; ++i) {
    ret *= a;
  }
  return ret;
}

int main() {
    int a = 2;
    int n = 10;

    int res = a_pow_n(a, n);
    int ref = a_pow_n_ref(a, n);
    if (res == ref) {
        printf("Pass\n");
    } else {
        printf("Fail\n");
    }
}
