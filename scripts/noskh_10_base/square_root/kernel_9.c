#include <math.h>

void square_root(float *arr, int n) {
    if (n <= 0) return;
    
    int i = 0;
    int limit = n - (n % 4);

    while (i < limit) {
        if (arr[i] > 0) arr[i] = sqrtf(arr[i]);
        if (arr[i + 1] > 0) arr[i + 1] = sqrtf(arr[i + 1]);
        if (arr[i + 2] > 0) arr[i + 2] = sqrtf(arr[i + 2]);
        if (arr[i + 3] > 0) arr[i + 3] = sqrtf(arr[i + 3]);
        i += 4;
    }

    while (i < n) {
        if (arr[i] > 0) arr[i] = sqrtf(arr[i]);
        i++;
    }
}