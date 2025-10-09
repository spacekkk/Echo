#include <stddef.h>
#include <stdint.h>

int sum_of_lists_multiplied_after_dividing_by_three(int *list1, int *list2, int n) {
    if (n <= 0) return 0;

    int i;
    for (i = 0; i < n; i++) {
        list1[i] = (list1[i] / 3) * (list2[i] / 3);
    }

    int sum = 0;
    for (i = 0; i < n; i++) {
        sum += list1[i];
    }

    return sum;
}