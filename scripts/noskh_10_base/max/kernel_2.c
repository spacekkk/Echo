#include <stdint.h>

int max(int *arr, int n) {
    if (n <= 0) return -1;

    int max_val = INT32_MIN;
    int max_index = -1;
    int i = 0;

    for (; i <= n - 4; i += 4) {
        int temp_val = arr[i];
        if (temp_val > max_val) {
            max_val = temp_val;
            max_index = i;
        }

        temp_val = arr[i + 1];
        if (temp_val > max_val) {
            max_val = temp_val;
            max_index = i + 1;
        }

        temp_val = arr[i + 2];
        if (temp_val > max_val) {
            max_val = temp_val;
            max_index = i + 2;
        }

        temp_val = arr[i + 3];
        if (temp_val > max_val) {
            max_val = temp_val;
            max_index = i + 3;
        }
    }

    for (; i < n; ++i) {
        int temp_val = arr[i];
        if (temp_val > max_val) {
            max_val = temp_val;
            max_index = i;
        }
    }

    return max_index;
}