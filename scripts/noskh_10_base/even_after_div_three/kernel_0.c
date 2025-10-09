#include <stddef.h>

int even_after_div_three(int *arr, size_t n) {
    int count = 0;
    size_t i = 0;

    for (i = 0; i < n; ++i) {
        int val = arr[i];
        int divided = val / 3;
        int even = (divided % 2 == 0);
        count += even;
    }

    return count;
}