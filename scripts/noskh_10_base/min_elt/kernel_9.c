#include <limits.h>

int min_elt(int *array, int len) {
    if (len <= 0) return INT_MAX;

    int min_value = INT_MAX;
    int full_blocks = len / 8;
    int remainder = len % 8;

    for (int i = 0; i < full_blocks; i++) {
        for (int j = 0; j < 8; j++) {
            int val = array[i * 8 + j];
            if (val < min_value) {
                min_value = val;
            }
        }
    }

    for (int i = full_blocks * 8; i < full_blocks * 8 + remainder; i++) {
        int val = array[i];
        if (val < min_value) {
            min_value = val;
        }
    }

    return min_value;
}