#include <stdint.h>
#include <stddef.h>

void sum_of_lists_multiplied_after_dividing_by_three(int32_t *list1, const int32_t *list2, size_t length) {
    if (length <= 0) return;

    size_t aligned_length = length & ~7;
    size_t i = 0;

    for (; i < aligned_length; i += 8) {
        list1[i] = (list1[i] / 3) * list2[i];
        list1[i + 1] = (list1[i + 1] / 3) * list2[i + 1];
        list1[i + 2] = (list1[i + 2] / 3) * list2[i + 2];
        list1[i + 3] = (list1[i + 3] / 3) * list2[i + 3];
        list1[i + 4] = (list1[i + 4] / 3) * list2[i + 4];
        list1[i + 5] = (list1[i + 5] / 3) * list2[i + 5];
        list1[i + 6] = (list1[i + 6] / 3) * list2[i + 6];
        list1[i + 7] = (list1[i + 7] / 3) * list2[i + 7];
    }

    for (; i < length; ++i) {
        list1[i] = (list1[i] / 3) * list2[i];
    }
}