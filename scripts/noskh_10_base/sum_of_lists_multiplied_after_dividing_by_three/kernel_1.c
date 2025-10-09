#include <stddef.h>

void sum_of_lists_multiplied_after_dividing_by_three(int *list1, int *list2, int *result, size_t len) {
    size_t i;
    for (i = 0; i < len; ++i) {
        int num1 = list1[i];
        int num2 = list2[i];
        int quotient1 = num1 / 3;
        int quotient2 = num2 / 3;
        result[i] = quotient1 * quotient2;
    }
}