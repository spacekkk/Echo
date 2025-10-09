#include <stdint.h>

void swap(int32_t *arr1, int32_t *arr2, int len) {
    if (len <= 0) return;

    int i = 0;

    if (len >= 8) {
        intptr_t p1_end = (intptr_t)(arr1 + len);
        intptr_t p2_end = (intptr_t)(arr2 + len);

        if (p1_end > (intptr_t)arr2 && p2_end > (intptr_t)arr1) {
            goto process_ends;
        }

        int64_t *arr1_long = (int64_t *)arr1;
        int64_t *arr2_long = (int64_t *)arr2;
        for (; i <= len - 8; i += 8) {
            int64_t tmp0 = arr1_long[i / 8];
            arr1_long[i / 8] = arr2_long[i / 8];
            arr2_long[i / 8] = tmp0;

            int64_t tmp1 = arr1_long[i / 8 + 1];
            arr1_long[i / 8 + 1] = arr2_long[i / 8 + 1];
            arr2_long[i / 8 + 1] = tmp1;
        }
    }

process_ends:
    for (; i < len; ++i) {
        int32_t tmp = arr1[i];
        arr1[i] = arr2[i];
        arr2[i] = tmp;
    }
}