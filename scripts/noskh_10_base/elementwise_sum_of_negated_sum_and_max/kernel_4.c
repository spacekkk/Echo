#include <stddef.h>

void elementwise_sum_of_negated_sum_and_max(int *a, int *b, int *res, size_t len) {
    if (len <= 0) return;

    int sum_temp[len];
    int sum_neg = 1;

    for (size_t i = 0; i < len; i++) {
        sum_neg -= a[i];
        sum_temp[i] = sum_neg;
    }

    for (size_t i = 0; i < len; i++) {
        res[i] = sum_temp[i] + (a[i] > b[i] ? a[i] : b[i]);
    }
}