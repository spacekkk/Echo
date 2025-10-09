#include <stddef.h>
#include <stdint.h>

int even_after_div_three(const int *arr, size_t len) {
    int count = 0;

    for (size_t i = 0; i < len; ++i) {
        int value = arr[i];
        int quotient = value / 3;

        if ((quotient & 1) == 0) {
            count++;
        }
    }

    return count;
}