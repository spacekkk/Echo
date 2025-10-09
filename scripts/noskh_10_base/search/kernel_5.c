#include <stdint.h>

int search(int *arr, int n, int x) {
    if (n <= 0) {
        return -1;
    }

    if (n == 1) {
        if (arr[0] == x) {
            return 0;
        }
        return -1;
    }

    int i;
    for (i = 0; i < n; i += 2) {
        if (arr[i] == x) {
            return i;
        }
        if (i + 1 < n && arr[i + 1] == x) {
            return i + 1;
        }
    }

    return -1;
}