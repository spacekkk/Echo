#include <stdint.h>

int max_elt(const int32_t* arr, int count) {
    if (count <= 0) {
        return INT32_MIN;
    }

    int max_val = INT32_MIN;
    int i = 0;

    int vec_size = 4;
    int vec_limit = count & (~(vec_size - 1));

    for (; i < vec_limit; i += vec_size) {
        int32_t temp[vec_size];
        for (int j = 0; j < vec_size; j++) {
            temp[j] = arr[i + j];
        }

        for (int j = 0; j < vec_size; j++) {
            if (temp[j] > max_val) {
                max_val = temp[j];
            }
        }
    }

    for (; i < count; i++) {
        if (arr[i] > max_val) {
            max_val = arr[i];
        }
    }

    return max_val;
}