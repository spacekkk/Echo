#include <limits.h>

int max_elt(int *arr, int n) {
    if (n <= 0) {
        return INT_MIN;
    }

    int max_val = INT_MIN;
    for (int i = 0; i < n; i++) {
        if (arr[i] > max_val) {
            max_val = arr[i];
        }
    }

    return max_val;
}