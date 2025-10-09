#include <limits.h>

int max_elt(int *arr, int size) {
    if (size <= 0) {
        return INT_MIN;
    }

    int max_val = INT_MIN;

    while (size >= 8) {
        int local_max = INT_MIN;

        for (int i = 0; i < 8; i += 2) {
            int temp1 = arr[i];
            int temp2 = arr[i + 1];

            if (temp1 > local_max) {
                local_max = temp1;
            }
            if (temp2 > local_max) {
                local_max = temp2;
            }
        }

        if (local_max > max_val) {
            max_val = local_max;
        }

        arr += 8;
        size -= 8;
    }

    for (int i = 0; i < size; ++i) {
        if (arr[i] > max_val) {
            max_val = arr[i];
        }
    }

    return max_val;
}