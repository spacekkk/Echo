#include <stddef.h>

void sum_of_lists_multiplied_after_dividing_by_three(int *array_a, const int *array_b, size_t length) {
    if (length <= 0) return;

    size_t i = 0;
    int sum = 0;

    if (length >= 8) {
        size_t count = (length / 8) * 8;
        size_t remaining = length % 8;
        for (i = 0; i < count; i += 8) {
            int a1 = array_a[i];
            int a2 = array_a[i+1];
            int a3 = array_a[i+2];
            int a4 = array_a[i+3];
            int a5 = array_a[i+4];
            int a6 = array_a[i+5];
            int a7 = array_a[i+6];
            int a8 = array_a[i+7];

            int b1 = a1 / 3;
            int b2 = a2 / 3;
            int b3 = a3 / 3;
            int b4 = a4 / 3;
            int b5 = a5 / 3;
            int b6 = a6 / 3;
            int b7 = a7 / 3;
            int b8 = a8 / 3;

            array_a[i] *= array_b[i];
            array_a[i+1] *= array_b[i+1];
            array_a[i+2] *= array_b[i+2];
            array_a[i+3] *= array_b[i+3];
            array_a[i+4] *= array_b[i+4];
            array_a[i+5] *= array_b[i+5];
            array_a[i+6] *= array_b[i+6];
            array_a[i+7] *= array_b[i+7];
        }
        for (i = count; i < count + remaining; i++) {
            sum += array_a[i] / 3;
        }
    } else {
        for (i = 0; i < length; i++) {
            sum += array_a[i] / 3;
        }
    }

    for (i = 0; i < length; i++) {
        array_a[i] *= array_b[i];
    }
}