#include <stddef.h>
#include <stdbool.h>

bool member(const int *arr, size_t len, int value) {
    if (len == 0) {
        return false;
    }

    size_t i = 0;
    while (i < len) {
        if (arr[i] == value) {
            return true;
        }
        i++;
    }
    return false;
}