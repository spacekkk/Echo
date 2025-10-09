#include <stdbool.h>

bool dag_src(int *arr, unsigned length) {
    if (length <= 0) return false;
    
    unsigned i = 0;
    unsigned processed_length = length & ~7;
    unsigned j;
    for (j = 0; j < processed_length; j += 8) {
        for (i = j; i < j + 8; ++i) {
            if (arr[i] != 0) return true;
        }
    }
    for (; i < length; ++i) {
        if (arr[i] != 0) return true;
    }
    return false;
}