#include <limits.h>

void min_so_far_subtracted(int *a, int *b, int *result, int n) {
    int minArray[n];
    for (int i = 0; i < n; ++i) {
        minArray[i] = INT_MAX;
    }

    if (n > 0) {
        for (int i = 0; i < n; ++i) {
            if (a[i] < minArray[i]) {
                minArray[i] = a[i];
            }

            int min = (b[i] < minArray[i]) ? (b[i]) : (minArray[i]);
            minArray[i] = min;
        }

        for (int i = 0; i < n; ++i) {
            result[i] = minArray[i] - b[i];
        }
    }
}