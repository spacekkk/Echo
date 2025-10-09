#include <stddef.h>

void sum_of_lists_multiplied_after_dividing_by_three(int *array1, int *array2, int n) {
    if (n <= 0) return;

    int i;
    for (i = 0; i < n; ++i) {
        array1[i] = array1[i] / 3;
    }

    for (i = 0; i < n; ++i) {
        array1[i] *= array2[i];
    }

    int sum = 0;
    for (i = 0; i < n; ++i) {
        sum += array1[i];
    }

    return sum;
}