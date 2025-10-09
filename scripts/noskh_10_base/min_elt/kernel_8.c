#include <limits.h>

int min_elt(int *arr, int n) {
    if (n <= 0) return INT_MAX;

    int min_val = INT_MAX;
    int i = 0;
    
    for (; i + 7 < n; i += 8) {
        min_val = arr[i] < min_val ? arr[i] : min_val;
        min_val = arr[i+1] < min_val ? arr[i+1] : min_val;
        min_val = arr[i+2] < min_val ? arr[i+2] : min_val;
        min_val = arr[i+3] < min_val ? arr[i+3] : min_val;
        min_val = arr[i+4] < min_val ? arr[i+4] : min_val;
        min_val = arr[i+5] < min_val ? arr[i+5] : min_val;
        min_val = arr[i+6] < min_val ? arr[i+6] : min_val;
        min_val = arr[i+7] < min_val ? arr[i+7] : min_val;
    }

    for (; i < n; ++i) {
        min_val = arr[i] < min_val ? arr[i] : min_val;
    }

    return min_val;
}