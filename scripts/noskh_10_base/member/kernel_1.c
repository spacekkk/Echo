#include <stdbool.h>

bool member(int *arr, int len, int target) {
    if (len <= 0) {
        return false;
    }

    int limit = len;
    for (int i = 0; i < limit; ++i) {
        if (arr[i] == target) {
            return true;
        }
    }
    return false;
}