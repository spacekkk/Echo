#include <stdio.h>

int func0(int a, int b) {
    return a * 3 + b;
}

int main(void) {
    int result = func0(7, 5);
    printf("func0(7, 5) = %d\n", result);
    return result == 26 ? 0 : 1;
}
