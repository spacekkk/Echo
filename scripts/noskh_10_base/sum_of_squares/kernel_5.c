#include <stdint.h>

int sum_of_squares(int *array, int n) {
    if (n <= 0) return 0;

    int sum = 0;
    int remaining = n & 7;
    n &= ~7;

    for (int i = 0; i < n; i += 8) {
        sum += array[i] * array[i];
        sum += array[i + 1] * array[i + 1];
        sum += array[i + 2] * array[i + 2];
        sum += array[i + 3] * array[i + 3];
        sum += array[i + 4] * array[i + 4];
        sum += array[i + 5] * array[i + 5];
        sum += array[i + 6] * array[i + 6];
        sum += array[i + 7] * array[i + 7];
    }
    
    for (int i = n; i < n + remaining; i++) {
        sum += array[i] * array[i];
    }

    return sum;
}