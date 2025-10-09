#include <stdint.h>

int sum_of_squares(int *array, int n) {
    if (n <= 0) return 0;
   
    int total = 0;
    int i;
    for (i = 0; i <= n - 8; i += 8) {
        int64_t sum1 = 0, sum2 = 0, sum3 = 0, sum4 = 0;
        for (int j = 0; j < 8; ++j) {
            int64_t value1 = array[i + j];
            int64_t value2 = array[i + j + 4];
            sum1 += value1 * value1;
            sum2 += value2 * value2;
        }
        total += sum1 + sum2;
    }

    for (; i < n; ++i) {
        total += array[i] * array[i];
    }
    
    return total;
}