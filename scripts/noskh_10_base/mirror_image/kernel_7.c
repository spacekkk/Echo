#include <stdbool.h>
#include <stdint.h>

bool mirror_image(const int *a, const int *b, int size) {
    if (size <= 0) return true;

    int i = 0;
    int n = size;
    int half = n / 2;

    while (i < half) {
        if (a[i] != b[n - 1 - i]) {
            return false;
        }
        i++;
    }

    if (n % 2 != 0) {
        if (a[half] != b[half]) {
            return false;
        }
    }

    return true;
}