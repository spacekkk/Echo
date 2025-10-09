#include <limits.h>

int min_elt(int *array, int size) {
    if (size <= 0) {
        return INT_MAX;
    }

    int min_value = INT_MAX;

    for (int i = 0; i < size; i++) {
        if (array[i] < min_value) {
            min_value = array[i];
        }
    }

    return min_value;
}