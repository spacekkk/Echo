#include <stddef.h>

int even_after_div_three(const int *arr, size_t length) {
    int sum = 0;

    for (size_t i = 0; i < length; ++i) {
        int num = arr[i];
        int div_three_result = num / 3;
        int is_divisible_by_3 = ((num % 3) == 0) ? 1 : 0;
        int remainder = div_three_result % 2;
        if (remainder == 1) {
            sum += is_divisible_by_3 ^ 1;
        }
    }

    return sum;
}