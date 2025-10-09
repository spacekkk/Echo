#include <stdlib.h>

int sum_abs(int *arr, int len) {
    if (len <= 0) return 0;

    int sum = 0;
    int i = 0;

    for (; i <= len - 8; i += 8) {
        sum += abs(arr[i + 0]);
        sum += abs(arr[i + 1]);
        sum += abs(arr[i + 2]);
        sum += abs(arr[i + 3]);
        sum += abs(arr[i + 4]);
        sum += abs(arr[i + 5]);
        sum += abs(arr[i + 6]);
        sum += abs(arr[i + 7]);
    }

    for (; i < len; i++) {
        sum += abs(arr[i]);
    }

    return sum;
}